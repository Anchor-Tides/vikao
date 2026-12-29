<?php
$title = 'New request'; $back = portal_page('tickets');
$units = my_units($pid); $sel = (string)($_GET['unit'] ?? '');
$cats = all("SELECT id, name, icon, kind FROM crm_categories WHERE is_active = 1 ORDER BY sort_order");
?>
<form data-ajax="<?= e(url('api.php', ['r' => 'ticket-create'])) ?>" enctype="multipart/form-data" class="max-w-2xl space-y-5">
  <section class="vk-panel p-5"><span class="vk-label">What is it about?</span>
    <div class="grid grid-cols-2 sm:grid-cols-3 gap-2" data-field="category_id">
      <?php foreach ($cats as $i => $c): ?><label class="cursor-pointer"><input type="radio" name="category_id" value="<?= $c['id'] ?>" class="peer sr-only" <?= $i === 0 ? 'checked' : '' ?>><span class="flex items-center gap-2 h-full rounded-xl border-2 border-line p-3 text-sm font-semibold peer-checked:border-accent peer-checked:bg-accent/5"><i class="fa-solid <?= e($c['icon'] ?: 'fa-ticket') ?> text-accent w-5 text-center"></i><?= e($c['name']) ?></span></label><?php endforeach; ?>
    </div></section>
  <section class="vk-panel p-5 space-y-4">
    <?php if (count($units) > 1): ?><label class="block" data-field-wrap><span class="vk-label">Which home?</span><select name="unit_id" class="vk-select"><?php foreach ($units as $u) echo '<option value="' . $u['id'] . '"' . ($u['uuid'] === $sel ? ' selected' : '') . '>' . e($u['unit_no'] . ' · ' . $u['property']) . '</option>'; ?></select></label>
    <?php elseif ($units): ?><input type="hidden" name="unit_id" value="<?= (int)array_key_first($units) ?>"><?php endif; ?>
    <label class="block" data-field-wrap><span class="vk-label">Short title</span><input name="subject" value="<?= e((string)($_GET['subject'] ?? '')) ?>" class="vk-input" placeholder="e.g. Kitchen tap leaking" required></label>
    <label class="block" data-field-wrap><span class="vk-label">Details</span><textarea name="description" rows="4" class="vk-textarea" placeholder="What happened, where, since when…" required></textarea></label>
    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
      <label class="block"><span class="vk-label">How urgent?</span><select name="priority" class="vk-select"><?= ui_kv_options(['medium' => 'Normal', 'low' => 'Whenever possible', 'high' => 'Soon — it\'s getting worse', 'urgent' => 'Emergency (flooding, no power, security)']) ?></select></label>
      <label class="block"><span class="vk-label">Can we enter if you're out?</span><select name="access_permission" class="vk-select"><?= ui_kv_options(['with_notice' => 'Yes, call me first', 'anytime' => 'Yes, anytime', 'accompanied' => 'Only when I\'m home']) ?></select></label>
    </div>
    <label class="block"><span class="vk-label">Best time to visit</span><input name="preferred_time" class="vk-input" placeholder="e.g. Weekdays after 5pm"></label>
    <label class="block" data-field-wrap><span class="vk-label">Photo (optional)</span><input type="file" name="photo" accept="image/*,application/pdf" capture="environment" class="vk-input"></label>
  </section>
  <button class="vk-btn-accent w-full sm:w-auto !py-3.5"><i class="fa-solid fa-paper-plane"></i>Send request</button>
</form>
