<?php
$id = (int)($_GET['id'] ?? 0);
$title = $id ? 'Edit official listing' : 'New official listing';
$subtitle = 'Any property, land or service. Goes live on vikao.io without review';
if (!(require __DIR__ . '/_guard.php')) return;
require_once VK_ROOT . '/core/integrations/ecommerce_official.php';
$l = $id ? eo_find($id) : [];
if ($l === null) { echo '<div class="vk-panel">' . ui_empty('fa-crown', 'Official listing not found') . '</div>'; return; }
$v = fn($k, $d = '') => $l[$k] ?? $d;
$cats = eall("SELECT id, family, deal_type, CONCAT(name, ' (', family, ' · ', deal_type, ')') AS name FROM categories WHERE is_postable = 1 AND is_active = 1 ORDER BY family, sort_order, name");
$detail = $id ? (eone("SELECT * FROM " . EO_DETAIL[$l['family']] . " WHERE listing_id = ?", [$id]) ?? []) : [];
$loc = $id ? eval_("SELECT full_name FROM locations WHERE id = ?", [$l['location_id']]) : '';
$media = $id ? eall("SELECT id, thumb_path FROM listing_media WHERE listing_id = ? ORDER BY sort_order, id", [$id]) : [];
$packages = $id ? eall("SELECT * FROM listing_packages WHERE listing_id = ? ORDER BY sort_order", [$id]) : [];
$featSel = $id ? array_column(eall("SELECT feature_id FROM listing_features WHERE listing_id = ?", [$id]), 'feature_id') : [];
$areaSel = $id ? array_column(eall("SELECT location_id FROM listing_service_areas WHERE listing_id = ?", [$id]), 'location_id') : [];
$label = fn($s) => ucfirst(str_replace('_', ' ', $s));
$field = function (string $col, array $def) use ($detail, $label) {
    $val = $detail[$col] ?? '';
    return ui_field($label($col), $def['type'] === 'select' ? ui_select("d[$col]", ui_kv_options($def['options'], $val, '—')) : ui_input("d[$col]", $val, $def['type'], $def['type'] === 'number' ? 'step="any" min="0"' : ''));
};
$grid = 'grid grid-cols-1 sm:grid-cols-3 gap-4';
?>
<form data-ajax="<?= e(url('api.php', ['r' => 'ecommerce/official-save'])) ?>" enctype="multipart/form-data" class="space-y-5 max-w-4xl" data-stay>
  <input type="hidden" name="id" value="<?= $id ?>">
  <section class="vk-panel p-5 <?= $grid ?>">
    <?= ui_field('Title *', ui_input('title', $v('title'), 'text', 'required maxlength="140"'), 'sm:col-span-3') ?>
    <div class="sm:col-span-2"><span class="vk-label">Category *</span><select name="category_id" id="cat" class="vk-select" required><option value="">Choose…</option>
      <?php foreach ($cats as $c): ?><option value="<?= $c['id'] ?>" data-family="<?= e($c['family']) ?>" data-deal="<?= e($c['deal_type']) ?>" <?= $v('category_id') == $c['id'] ? 'selected' : '' ?>><?= e($c['name']) ?></option><?php endforeach; ?></select></div>
    <?= ui_field('Listed by', ui_select('listed_by', ui_kv_options(array_combine($x = ['company', 'owner', 'agent', 'developer', 'individual'], array_map('ucfirst', $x)), $v('listed_by', 'company')))) ?>
    <div class="sm:col-span-2"><span class="vk-label">Location *</span><input type="hidden" name="location_id" id="loc-id" value="<?= (int)$v('location_id', 0) ?: '' ?>"><input class="vk-input" id="loc-q" autocomplete="off" placeholder="Search town or estate…" value="<?= e($loc) ?>"><div class="select-search-results hidden" id="loc-res"></div></div>
    <?= ui_field('Estate / building', ui_input('estate', $v('estate'))) ?>
    <?= ui_field('Address', ui_input('address', $v('address')), 'sm:col-span-3') ?>
    <?= ui_field('Price (KSh)', ui_input('price', $v('price'), 'number', 'step="any" min="0"')) ?>
    <?= ui_field('Reservation fee', ui_input('reservation_fee', $v('reservation_fee'), 'number', 'step="any" min="0"')) ?>
    <div data-deal="rent short_stay"><?= ui_field('Billing period', ui_select('billing_period', ui_kv_options(['month' => 'per month', 'year' => 'per year', 'night' => 'per night', 'week' => 'per week', 'day' => 'per day', 'hour' => 'per hour', 'quarter' => 'per quarter', 'half_year' => 'per 6 months'], $v('billing_period', 'month')))) ?></div>
    <div data-fam="residential short_stay commercial"><?= ui_field('Service charge (optional)', ui_input('service_charge_amount', $v('service_charge_amount'), 'number', 'step="any" min="0"')) ?></div>
    <div data-fam="residential short_stay commercial"><?= ui_field('Charged', ui_select('service_charge_period', ui_kv_options(['month' => 'per month', 'quarter' => 'per quarter', 'year' => 'per year'], $v('service_charge_period', 'month')))) ?></div>
    <label class="vk-switch"><input type="checkbox" name="is_negotiable" value="1" <?= $v('is_negotiable') ? 'checked' : '' ?>>Negotiable</label>
  </section>
  <?php foreach (['residential' => 'residential short_stay', 'commercial' => 'commercial', 'land' => 'land', 'service' => 'service'] as $fam => $show): $cols = eo_columns(EO_DETAIL[$fam]); ?>
    <fieldset class="vk-panel p-5" data-fam="<?= $show ?>"><div class="<?= $grid ?>">
      <?php if ($fam !== 'service') echo ui_field('Property type *', ui_select("property_type_$fam", ui_options(eall("SELECT id, name FROM property_types WHERE family = ? ORDER BY name", [$fam]), 'id', 'name', $detail['property_type_id'] ?? null, 'Choose…')));
      if ($fam === 'commercial' || $fam === 'land') echo ui_field('Price applies to', ui_select("price_unit_$fam", ui_kv_options($fam === 'land' ? ['entire' => 'Entire land', 'acre' => 'Per acre', 'hectare' => 'Per hectare', 'plot' => 'Per plot'] : ['entire' => 'Entire space', 'sqft' => 'Per ft²', 'sqm' => 'Per m²'], $v('price_unit', 'entire'))));
      foreach ($cols as $col => $def) if (!in_array($col, EO_SHORT_ONLY, true)) echo $field($col, $def); ?>
    </div>
    <?php if ($fam === 'residential'): ?><fieldset data-fam="short_stay" class="<?= $grid ?> mt-4"><?php foreach (EO_SHORT_ONLY as $col) echo $field($col, $cols[$col]); ?></fieldset><?php endif; ?></fieldset>
  <?php endforeach; ?>
  <?php foreach (['residential', 'short_stay', 'commercial', 'land', 'service'] as $fam): $fs = eall("SELECT id, name FROM features WHERE FIND_IN_SET(?, families) ORDER BY name", [$fam]); if (!$fs) continue; ?>
    <fieldset class="vk-panel p-5" data-fam="<?= $fam ?>"><span class="vk-label">Features</span><div class="grid grid-cols-2 sm:grid-cols-4 gap-2 text-sm"><?php foreach ($fs as $f): ?><label><input type="checkbox" name="features[]" value="<?= $f['id'] ?>" <?= in_array($f['id'], $featSel) ? 'checked' : '' ?>> <?= e($f['name']) ?></label><?php endforeach; ?></div></fieldset>
  <?php endforeach; ?>
  <fieldset class="vk-panel p-5" data-fam="service"><span class="vk-label">Areas served</span><div class="grid grid-cols-2 sm:grid-cols-4 gap-2 text-sm max-h-48 overflow-y-auto"><?php foreach (eall("SELECT id, name FROM locations WHERE level = 'county' ORDER BY name") as $a): ?><label><input type="checkbox" name="service_areas[]" value="<?= $a['id'] ?>" <?= in_array($a['id'], $areaSel) ? 'checked' : '' ?>> <?= e($a['name']) ?></label><?php endforeach; ?></div></fieldset>
  <section class="vk-panel p-5 space-y-4">
    <div><span class="vk-label">Description * (30+ characters)</span><textarea name="description" rows="8" class="vk-textarea" required><?= e($v('description_html')) ?></textarea></div>
    <?= ui_field('YouTube link', ui_input('youtube_url', $v('youtube_url'))) ?>
    <div><span class="vk-label">Photos * (6 to 20, up to 5 MB each)</span>
      <?php if ($media): ?><div class="grid grid-cols-3 sm:grid-cols-6 gap-2 mb-3"><?php foreach ($media as $m): ?><label class="text-xs"><img src="<?= e(ecom_media_url($m['thumb_path'])) ?>" class="aspect-square w-full object-cover rounded-lg" alt=""><input type="checkbox" name="remove_media[]" value="<?= $m['id'] ?>"> Remove</label><?php endforeach; ?></div><?php endif; ?>
      <input type="file" name="photos[]" multiple accept="image/jpeg,image/png,image/webp" class="vk-input"></div>
    <div><span class="vk-label">Payment packages (optional)</span><div id="pks" class="space-y-2"></div><button type="button" class="vk-btn-ghost !py-1.5 text-xs mt-2" id="add-pk">Add package</button></div>
  </section>
  <button class="vk-btn-accent"><i class="fa-solid fa-rocket"></i><?= $id ? 'Save changes' : 'Publish to vikao.io' ?></button>
</form>
<?php ob_start(); ?>
<script>
(function () {
  function sync() {
    const o = $('#cat option:selected'), fam = o.data('family') || '', deal = o.data('deal') || '';
    $('[data-fam]').each(function () { const on = $(this).data('fam').split(' ').includes(fam); $(this).toggle(on).find(':input').prop('disabled', !on); });
    $('#cat').closest('form').find('[data-deal]:not(option)').toggle(['rent', 'short_stay'].includes(deal));
  }
  $('#cat').on('change', sync); sync();
  let n = 0;
  function pk(d) {
    const i = n++, row = $(`<div class="grid grid-cols-1 sm:grid-cols-6 gap-2"><input class="vk-input" name="packages[${i}][name]" placeholder="Name"><select class="vk-select" name="packages[${i}][package_type]"><option>outright</option><option>installment</option><option>lease</option><option>short_stay</option><option>custom</option></select><input class="vk-input" type="number" name="packages[${i}][total_price]" placeholder="Total"><input class="vk-input" type="number" name="packages[${i}][deposit_amount]" placeholder="Deposit"><label class="text-xs"><input type="checkbox" name="packages[${i}][is_recommended]" value="1"> Recommended</label><button type="button" class="vk-btn-ghost text-xs">Remove</button><input class="vk-input sm:col-span-6" name="packages[${i}][description]" placeholder="What’s included"></div>`);
    ['name', 'package_type', 'total_price', 'deposit_amount', 'description'].forEach(k => { if (d[k]) row.find(`[name$="[${k}]"]`).val(d[k]); });
    row.find('[type=checkbox]').prop('checked', +d.is_recommended === 1); row.find('button').on('click', () => row.remove()); $('#pks').append(row);
  }
  <?= json_encode($packages, JSON_HEX_TAG) ?>.forEach(pk);
  $('#add-pk').on('click', () => pk({}));
  let t;
  $('#loc-q').on('input', function () { $('#loc-id').val(''); clearTimeout(t); const q = this.value; t = setTimeout(() => $.get(VK.url('api.php', { r: 'ecommerce/locations', q })).then(r => $('#loc-res').html((r.items || []).map(x => `<button type="button" data-id="${x.id}">${VK.esc(x.label)}</button>`).join('')).removeClass('hidden')), 250); });
  $('#loc-res').on('mousedown', 'button', function () { $('#loc-id').val($(this).data('id')); $('#loc-q').val($(this).text()); $('#loc-res').addClass('hidden'); });
})();
</script>
<?php page_script(ob_get_clean());
