<?php
$title = 'Official listings';
$subtitle = 'The Official Vikao Store: standalone listings and units managed in the PMS';
if (!(require __DIR__ . '/_guard.php')) return;
$rows = eall("SELECT l.id, l.uuid, l.ref_code, l.title, l.price, l.status, l.views_count, l.pms_unit_id, m.thumb_path,
    (SELECT COUNT(*) FROM orders o WHERE o.listing_id = l.id AND o.status IN ('paid','processing','completed')) AS paid
    FROM listings l LEFT JOIN listing_media m ON m.id = l.cover_media_id WHERE l.is_official = 1 AND l.deleted_at IS NULL ORDER BY l.id DESC LIMIT 200");
$actions = '<a class="vk-btn-ghost" href="' . e(page('ecommerce/push')) . '"><i class="fa-solid fa-building"></i>From a managed unit</a><a class="vk-btn-accent" href="' . e(page('ecommerce/official-form')) . '"><i class="fa-solid fa-plus"></i>New listing</a>';
?>
<div class="vk-panel overflow-x-auto"><table class="vk-table">
  <thead><tr><th>Listing</th><th class="num">Price</th><th>Source</th><th class="num">Views</th><th class="num">Paid orders</th><th>Status</th><th></th></tr></thead><tbody>
  <?php foreach ($rows as $l): $on = $l['status'] === 'active'; ?><tr>
    <td><div class="flex items-center gap-3"><?php if ($l['thumb_path']): ?><img src="<?= e(ecom_media_url($l['thumb_path'])) ?>" class="h-12 w-16 rounded-lg object-cover" alt=""><?php endif; ?><div><a class="font-bold" target="_blank" href="<?= e(ecom_url('ad.php?id=' . $l['uuid'])) ?>"><?= e($l['title']) ?></a><span class="block text-xs text-muted"><?= e($l['ref_code']) ?></span></div></div></td>
    <td class="num"><?= money($l['price']) ?></td><td class="text-xs"><?= $l['pms_unit_id'] ? 'Unit ' . e($l['pms_unit_id']) : 'Standalone' ?></td>
    <td class="num"><?= num($l['views_count']) ?></td><td class="num"><?= num($l['paid']) ?></td><td><?= pill($l['status']) ?></td>
    <td class="text-right whitespace-nowrap"><a class="vk-btn-ghost !py-1 text-xs" href="<?= e(page('ecommerce/official-form', ['id' => $l['id']])) ?>">Edit</a>
      <button class="vk-btn-ghost !py-1 text-xs" data-action="<?= e(url('api.php', ['r' => 'ecommerce/official-toggle', 'id' => $l['id']])) ?>" data-confirm="<?= $on ? 'Unpublish this listing?' : 'Publish this listing?' ?>"><?= $on ? 'Unpublish' : 'Publish' ?></button></td></tr>
  <?php endforeach; ?></tbody></table><?= $rows ? '' : ui_empty('fa-crown', 'No official listings yet') ?></div>
