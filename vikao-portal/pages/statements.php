<?php
$title = 'Statements'; $back = portal_page('invoices');
$units = my_units($pid); $landlord = is_landlord($pid);
$type = in_array($_GET['type'] ?? '', ['account', 'landlord'], true) ? $_GET['type'] : 'account';
$unitSel = (string)($_GET['unit'] ?? '');
$unitId = null; foreach ($units as $u) if ($u['uuid'] === $unitSel) $unitId = (int)$u['id'];
$f = ['from' => input_date('from', date('Y-01-01')), 'to' => input_date('to', date('Y-m-d')), 'bill_type_id' => (int)($_GET['bill_type_id'] ?? 0) ?: null, 'unit_id' => $unitId];
$st = $type === 'landlord' && $landlord ? statement_render('landlord', $pid, $f) : statement_render('party', $pid, $f);
if (!empty($_GET['print'])) { $layout = 'print'; $title = $st['title']; echo $st['html']; return; }
$bts = all("SELECT DISTINCT bt.id, bt.name FROM bln_invoice_lines l JOIN bln_invoices i ON i.id = l.invoice_id JOIN cfg_bill_types bt ON bt.id = l.bill_type_id WHERE i.party_id = ? ORDER BY bt.name", [$pid]);
?>
<form method="get" class="vk-panel p-4 mb-4 grid grid-cols-2 sm:flex sm:flex-wrap items-end gap-3">
  <input type="hidden" name="p" value="statements">
  <?php if ($landlord): ?><label class="block col-span-2 sm:w-52"><span class="vk-label">Statement</span><select name="type" class="vk-select" onchange="this.form.submit()"><?= ui_kv_options(['account' => 'My account (bills & payments)', 'landlord' => 'Landlord (earnings & remittances)'], $type) ?></select></label><?php endif; ?>
  <?php if ($type === 'account'): ?>
    <label class="block col-span-2 sm:w-48"><span class="vk-label">Home</span><select name="unit" class="vk-select"><option value="">All my units</option><?php foreach ($units as $u) echo '<option value="' . e($u['uuid']) . '"' . ($u['uuid'] === $unitSel ? ' selected' : '') . '>' . e($u['unit_no'] . ' · ' . $u['property']) . '</option>'; ?></select></label>
    <label class="block col-span-2 sm:w-44"><span class="vk-label">Bill type</span><select name="bill_type_id" class="vk-select"><?= ui_options($bts, 'id', 'name', $f['bill_type_id'], 'All bills') ?></select></label>
  <?php endif; ?>
  <label class="block sm:w-40"><span class="vk-label">From</span><input type="date" name="from" value="<?= e($f['from']) ?>" class="vk-input"></label>
  <label class="block sm:w-40"><span class="vk-label">To</span><input type="date" name="to" value="<?= e($f['to']) ?>" class="vk-input"></label>
  <button class="vk-btn-dark col-span-2 sm:col-span-1 justify-center"><i class="fa-solid fa-rotate"></i>Generate</button>
  <a target="_blank" class="vk-btn-accent col-span-2 sm:col-span-1 justify-center" href="<?= e('?' . http_build_query($_GET + ['p' => 'statements', 'print' => 1])) ?>"><i class="fa-solid fa-file-pdf"></i>Print / PDF</a>
</form>
<div class="vk-doc border border-line overflow-x-auto"><?= $st['html'] ?></div>
