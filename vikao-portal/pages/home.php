<?php
$title = 'Home';
$units = my_units($pid);
$b = portal_balance_summary($pid);
$landlord = is_landlord($pid);
$open = all("SELECT i.*, u.unit_no FROM bln_invoices i LEFT JOIN prpt_units u ON u.id = i.unit_id WHERE i.party_id = ? AND i.status IN ('issued','partially_paid','overdue') AND i.balance > 0 ORDER BY i.due_date LIMIT 4", [$pid]);
$tickets = all("SELECT t.*, c.icon FROM crm_tickets t JOIN crm_categories c ON c.id = t.category_id WHERE t.party_id = ? AND t.status NOT IN ('closed','cancelled') ORDER BY t.updated_at DESC LIMIT 3", [$pid]);
$notif = all("SELECT * FROM prt_notifications WHERE party_id = ? ORDER BY id DESC LIMIT 5", [$pid]);
$props = array_unique(array_map(fn($u) => (int)$u['pid'], $units));
$notices = $props ? all("SELECT n.*, p.name AS property FROM prpt_notices n JOIN prpt_properties p ON p.id = n.property_id WHERE n.property_id IN (" . in_ints($props) . ") AND n.kind IN ('notice','emergency') AND (n.ends_at IS NULL OR n.ends_at > NOW()) AND (n.starts_at IS NULL OR n.starts_at <= NOW()) ORDER BY n.kind = 'emergency' DESC, n.created_at DESC LIMIT 3") : [];
$lastPay = one("SELECT * FROM fin_payments WHERE party_id = ? AND status <> 'reversed' ORDER BY paid_at DESC LIMIT 1", [$pid]);
$hour = (int)date('G'); $greet = $hour < 12 ? 'Good morning' : ($hour < 17 ? 'Good afternoon' : 'Good evening');
?>
<section class="p-hero p-6 lg:p-8 mb-5 relative overflow-hidden">
  <p class="text-sm text-slate-300"><?= $greet ?>,</p>
  <h2 class="font-display text-2xl lg:text-3xl font-bold"><?= e($me['first_name'] ?: $me['display_name']) ?></h2>
  <div class="mt-5 grid grid-cols-1 sm:grid-cols-[1fr_auto] gap-4 items-end">
    <div>
      <?php if ((float)$b['due'] > 0): ?>
        <p class="text-xs uppercase tracking-widest text-slate-400">Amount due</p><p class="text-4xl font-extrabold tracking-tight"><?= money($b['due']) ?></p>
        <p class="text-sm mt-1 <?= (float)$b['overdue'] > 0 ? 'text-rose-300' : 'text-slate-300' ?>"><?= (float)$b['overdue'] > 0 ? money($b['overdue']) . ' overdue · ' : '' ?><?= $b['next_due'] ? 'next due ' . fdate($b['next_due']) : '' ?></p>
      <?php else: ?>
        <p class="text-xs uppercase tracking-widest text-slate-400">Your account</p><p class="text-3xl font-extrabold"><i class="fa-solid fa-circle-check text-emerald-400"></i> All paid up</p>
        <p class="text-sm text-slate-300 mt-1"><?= (float)$b['credit'] > 0 ? money($b['credit']) . ' credit will be applied to your next bill.' : ($lastPay ? 'Last payment ' . money($lastPay['amount']) . ' on ' . fdate($lastPay['paid_at']) : 'Nothing to pay right now.') ?></p>
      <?php endif; ?>
    </div>
    <?php if ((float)$b['due'] > 0 && $open): ?><a href="<?= e(portal_page('invoice', ['id' => $open[0]['uuid']])) ?>#pay" class="vk-btn-accent !py-3.5"><i class="fa-solid fa-wallet"></i>Pay now</a><?php endif; ?>
  </div>
</section>
<?php if (!$me['app_installed_at']): ?><button type="button" data-install class="hidden w-full mb-5 vk-panel p-4 flex items-center gap-3 text-left"><img src="<?= asset('img/icon-192.png') ?>" class="h-10 w-10 rounded-xl" alt=""><span class="flex-1"><b class="block text-sm">Install the Vikao app</b><span class="text-xs text-muted">One tap to your home, bills and requests</span></span><i class="fa-solid fa-download text-accent"></i></button>
<button type="button" data-install data-install-ios class="hidden w-full mb-5 vk-panel p-4 flex items-center gap-3 text-left"><img src="<?= asset('img/icon-192.png') ?>" class="h-10 w-10 rounded-xl" alt=""><span class="flex-1"><b class="block text-sm">Add Vikao to your Home Screen</b><span class="text-xs text-muted">Tap to see how (takes 10 seconds)</span></span><i class="fa-solid fa-arrow-up-from-bracket text-accent"></i></button><?php endif; ?>
<?php foreach ($notices as $n): ?><div class="mb-4 rounded-2xl p-4 flex gap-3 <?= $n['kind'] === 'emergency' ? 'bg-rose-500/10 text-rose-800 dark:text-rose-200' : 'bg-amber-500/10 text-amber-900 dark:text-amber-200' ?>"><i class="fa-solid <?= $n['kind'] === 'emergency' ? 'fa-triangle-exclamation' : 'fa-bullhorn' ?> mt-1"></i><div><b><?= e($n['title']) ?></b><p class="text-sm opacity-90"><?= e(excerpt($n['body'], 160)) ?></p><p class="text-xs opacity-70 mt-1"><?= e($n['property']) ?></p></div></div><?php endforeach; ?>
<div class="grid grid-cols-4 gap-2 mb-6">
  <?php foreach ([['invoices', 'fa-file-invoice-dollar', 'Bills'], ['new-ticket', 'fa-screwdriver-wrench', 'Request'], ['statements', 'fa-file-lines', 'Statement'], [$landlord ? 'revenue' : 'documents', $landlord ? 'fa-chart-line' : 'fa-folder-open', $landlord ? 'Revenue' : 'Documents']] as [$k, $ic, $l]): ?>
    <a href="<?= e(portal_page($k)) ?>" class="vk-panel p-3 flex flex-col items-center gap-2 text-center p-card-link"><span class="grid h-11 w-11 place-items-center rounded-2xl bg-accent/10 text-accent"><i class="fa-solid <?= $ic ?>"></i></span><span class="text-xs font-bold"><?= $l ?></span></a>
  <?php endforeach; ?>
</div>
<div class="grid grid-cols-1 lg:grid-cols-2 gap-5">
  <section>
    <div class="flex items-center mb-2"><h3 class="font-bold"><?= $landlord && count($units) > 1 ? 'My properties' : 'My home' ?></h3><a href="<?= e(portal_page('units')) ?>" class="ml-auto text-sm font-semibold text-accent">All</a></div>
    <div class="space-y-3">
    <?php foreach (array_slice($units, 0, 4) as $u): ?>
      <a href="<?= e(portal_page('unit', ['id' => $u['uuid']])) ?>" class="vk-panel p-4 flex items-center gap-3 p-card-link">
        <span class="grid h-12 w-12 place-items-center rounded-2xl bg-surface2 text-accent text-lg"><i class="fa-solid <?= $u['usage_class'] === 'commercial' ? 'fa-briefcase' : 'fa-house' ?>"></i></span>
        <span class="flex-1 min-w-0"><b class="block truncate"><?= e($u['unit_no']) ?> · <?= e($u['property']) ?></b><span class="text-xs text-muted"><?= e(implode(' · ', array_map(fn($r) => ['owner' => 'You own' . ($u['share'] && $u['share'] < 100 ? ' ' . num($u['share'], 0) . '%' : ''), 'tenant' => 'You rent', 'resident' => 'You live here'][$r], $u['rel']))) ?></span></span>
        <?= pill($u['status']) ?></a>
    <?php endforeach; if (!$units) echo '<div class="vk-panel">' . ui_empty('fa-house', 'No homes linked yet', 'The office will link your units to this account.') . '</div>'; ?>
    </div>
  </section>
  <section>
    <div class="flex items-center mb-2"><h3 class="font-bold">Open bills</h3><a href="<?= e(portal_page('invoices')) ?>" class="ml-auto text-sm font-semibold text-accent">All</a></div>
    <div class="vk-panel divide-y divide-line">
    <?php foreach ($open as $i): $late = $i['due_date'] < date('Y-m-d'); ?>
      <a href="<?= e(portal_page('invoice', ['id' => $i['uuid']])) ?>" class="flex items-center gap-3 p-4"><span class="grid h-10 w-10 place-items-center rounded-xl <?= $late ? 'bg-rose-500/10 text-rose-600' : 'bg-accent/10 text-accent' ?>"><i class="fa-solid fa-file-invoice"></i></span>
        <span class="flex-1 min-w-0"><b class="block text-sm"><?= $i['period_month'] ? month_label($i['period_month']) : e($i['invoice_no']) ?><?= $i['unit_no'] ? ' · ' . e($i['unit_no']) : '' ?></b><span class="text-xs <?= $late ? 'text-rose-600 font-semibold' : 'text-muted' ?>"><?= $late ? 'Overdue since ' : 'Due ' ?><?= fdate($i['due_date']) ?></span></span><b class="tabular-nums"><?= money($i['balance']) ?></b></a>
    <?php endforeach; if (!$open) echo '<p class="p-5 text-sm text-muted"><i class="fa-solid fa-circle-check text-emerald-500 mr-1"></i>No unpaid bills.</p>'; ?>
    </div>
  </section>
  <section>
    <div class="flex items-center mb-2"><h3 class="font-bold">Requests</h3><a href="<?= e(portal_page('new-ticket')) ?>" class="ml-auto text-sm font-semibold text-accent"><i class="fa-solid fa-plus"></i> New</a></div>
    <div class="vk-panel divide-y divide-line">
    <?php foreach ($tickets as $t): ?><a href="<?= e(portal_page('ticket', ['id' => $t['uuid']])) ?>" class="flex items-center gap-3 p-4"><i class="fa-solid <?= e($t['icon'] ?: 'fa-ticket') ?> text-accent w-6 text-center"></i><span class="flex-1 min-w-0"><b class="block text-sm truncate"><?= e($t['subject']) ?></b><span class="text-xs text-muted"><?= e($t['ticket_no']) ?> · updated <?= time_ago($t['updated_at']) ?></span></span><?= pill($t['status'], TICKET_STATUSES[$t['status']]) ?></a><?php endforeach; ?>
    <?php if (!$tickets) echo '<p class="p-5 text-sm text-muted">Something broken or a question? Raise a request and follow it here — no calls needed.</p>'; ?>
    </div>
  </section>
  <section>
    <div class="flex items-center mb-2"><h3 class="font-bold">Latest updates</h3><a href="<?= e(portal_page('inbox')) ?>" class="ml-auto text-sm font-semibold text-accent">Inbox</a></div>
    <div class="vk-panel divide-y divide-line">
    <?php foreach ($notif as $n): ?><a href="<?= e($n['link_url'] ?: portal_page('inbox')) ?>" class="flex gap-3 p-4 <?= $n['read_at'] ? '' : 'bg-accent/5' ?>"><i class="fa-solid <?= e($n['icon'] ?: 'fa-bell') ?> text-accent mt-1 w-5 text-center"></i><span class="flex-1 min-w-0"><b class="block text-sm"><?= e($n['title']) ?></b><span class="text-xs text-muted line-clamp-2"><?= e((string)$n['body']) ?></span></span><span class="text-[11px] text-muted whitespace-nowrap"><?= time_ago($n['created_at']) ?></span></a><?php endforeach; ?>
    <?php if (!$notif) echo '<p class="p-5 text-sm text-muted">You\'re all caught up.</p>'; ?>
    </div>
  </section>
</div>
