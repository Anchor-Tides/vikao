<?php
/** Portal app shell — mobile-first: top bar, bottom tabs on phones, side nav on desktop. Vars: $me, $title, $back, $actions, $content, $p */
$landlord = is_landlord($pid);
$unread = portal_unread($pid);
$openTickets = (int)val("SELECT COUNT(*) FROM crm_tickets WHERE party_id = ? AND status IN ('awaiting_customer')", [$pid]);
$nav = ['home' => ['Home', 'fa-house'], 'units' => [$landlord ? 'My properties' : 'My home', 'fa-building'], 'invoices' => ['Bills & payments', 'fa-file-invoice-dollar'], 'tickets' => ['Requests', 'fa-headset'],
        'inbox' => ['Inbox', 'fa-bell'], 'documents' => ['Documents', 'fa-folder-open']];
if ($landlord) $nav = array_slice($nav, 0, 2, true) + ['revenue' => ['Revenue', 'fa-chart-line']] + array_slice($nav, 2, null, true);
$nav['profile'] = ['Profile', 'fa-user'];
$tabs = ['home' => ['Home', 'fa-house'], 'invoices' => ['Bills', 'fa-file-invoice-dollar'], 'tickets' => ['Requests', 'fa-headset'], 'inbox' => ['Inbox', 'fa-bell'], 'more' => ['More', 'fa-bars']];
$active = fn($k) => $p === $k || ($k === 'invoices' && in_array($p, ['invoice', 'payments', 'statements'], true)) || ($k === 'tickets' && in_array($p, ['ticket', 'new-ticket'], true)) || ($k === 'units' && $p === 'unit') || ($k === 'documents' && $p === 'document');
?><!doctype html>
<html lang="en" class="h-full">
<head>
  <meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
  <title><?= e($title) ?> · Vikao</title>
  <meta name="csrf-token" content="<?= e(csrf_token()) ?>"><meta name="base-url" content="<?= e(root_path()) ?>">
  <link rel="manifest" href="<?= e(url('manifest.webmanifest')) ?>"><meta name="theme-color" content="#1E293B">
  <meta name="apple-mobile-web-app-capable" content="yes"><meta name="mobile-web-app-capable" content="yes"><meta name="apple-mobile-web-app-status-bar-style" content="black-translucent"><meta name="apple-mobile-web-app-title" content="Vikao">
  <link rel="apple-touch-icon" href="<?= asset('img/apple-touch-icon.png') ?>"><link rel="icon" href="<?= asset('img/favicon.png') ?>">
  <script>(function(){var p=<?= json_encode($me['portal_theme'] ?? 'system') ?>;try{p=p!=='system'?p:(localStorage.getItem('vk-theme')||'system')}catch(e){}document.documentElement.classList.toggle('dark',p==='dark'||(p==='system'&&matchMedia('(prefers-color-scheme: dark)').matches))})();</script>
  <link rel="preconnect" href="https://fonts.googleapis.com"><link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
  <script src="https://cdn.tailwindcss.com/3.4.16"></script>
  <script>tailwind.config={darkMode:'class',theme:{extend:{fontFamily:{sans:['"Plus Jakarta Sans"','system-ui','sans-serif'],display:['Poppins','"Plus Jakarta Sans"','sans-serif']},colors:['canvas','surface','surface2','ink','inksoft','muted','line','accent','accentink','nav','navink'].reduce(function(o,k){o[k]='rgb(var(--vk-'+k+') / <alpha-value>)';return o},{})}}};</script>
  <link rel="stylesheet" href="<?= asset('css/vk.css') ?>"><link rel="stylesheet" href="<?= asset('css/portal.css') ?>">
</head>
<body class="min-h-full bg-canvas text-ink font-sans antialiased">
<div class="lg:flex min-h-screen">
  <aside class="hidden lg:flex lg:flex-col w-64 shrink-0 bg-nav text-navink sticky top-0 h-screen">
    <a href="<?= e(portal_page('home')) ?>" class="flex items-center gap-3 h-16 px-5 border-b border-white/10"><img src="<?= asset('img/logo-mark.svg') ?>" class="h-9 w-9 rounded-xl" alt=""><span class="font-display font-bold text-xl text-white">vikao<span class="text-amber-400">.</span></span></a>
    <nav class="flex-1 p-3 space-y-1">
      <?php foreach ($nav as $k => [$l, $ic]): ?><a href="<?= e(portal_page($k)) ?>" class="p-nav <?= $active($k) ? 'is-active' : '' ?>"><i class="fa-solid <?= $ic ?> w-5 text-center"></i><span class="flex-1"><?= e($l) ?></span><?= $k === 'inbox' && $unread ? '<span class="p-badge">' . $unread . '</span>' : '' ?></a><?php endforeach; ?>
    </nav>
    <div class="p-4 border-t border-white/10 text-xs text-slate-400"><p class="font-semibold text-slate-200"><?= e(setting('company_name')) ?></p><p><?= e(setting('company_phone')) ?></p></div>
  </aside>
  <div class="flex-1 min-w-0 pb-24 lg:pb-10">
    <header class="sticky top-0 z-30 bg-canvas/85 backdrop-blur border-b border-line" style="padding-top:env(safe-area-inset-top)">
      <div class="flex items-center gap-3 h-14 px-4 lg:px-8 max-w-6xl mx-auto">
        <?php if ($back): ?><a href="<?= e($back) ?>" class="vk-icon-btn -ml-1" aria-label="Back"><i class="fa-solid fa-arrow-left"></i></a><?php else: ?><img src="<?= asset('img/logo-mark.svg') ?>" class="h-8 w-8 rounded-lg lg:hidden" alt=""><?php endif; ?>
        <h1 class="font-display font-bold text-lg truncate flex-1"><?= e($title) ?></h1>
        <?= $actions ?>
        <a href="<?= e(portal_page('inbox')) ?>" class="vk-icon-btn relative" aria-label="Notifications"><i class="fa-regular fa-bell"></i><?= $unread ? '<span class="absolute -top-0.5 -right-0.5 grid h-4 min-w-4 px-1 place-items-center rounded-full bg-rose-500 text-[10px] font-bold text-white">' . min(99, $unread) . '</span>' : '' ?></a>
        <a href="<?= e(portal_page('profile')) ?>" class="hidden sm:block"><?= ui_avatar($me['display_name'], 'h-9 w-9') ?></a>
      </div>
    </header>
    <main class="px-4 lg:px-8 py-5 max-w-6xl mx-auto">
      <?php foreach (take_flashes() as $f): ?><div class="vk-flash" hidden data-type="<?= e($f['type']) ?>" data-msg="<?= e($f['msg']) ?>"></div><?php endforeach; ?>
      <?= $content ?>
    </main>
  </div>
</div>
<!-- bottom tabs (phones) -->
<nav class="lg:hidden fixed bottom-0 inset-x-0 z-40 bg-surface/95 backdrop-blur border-t border-line grid grid-cols-5" style="padding-bottom:env(safe-area-inset-bottom)">
  <?php foreach ($tabs as $k => [$l, $ic]): ?>
    <?php if ($k === 'more'): ?><button type="button" class="p-tab" data-modal-open="#m-more"><i class="fa-solid <?= $ic ?>"></i><span><?= $l ?></span></button>
    <?php else: ?><a href="<?= e(portal_page($k)) ?>" class="p-tab <?= $active($k) ? 'is-active' : '' ?>"><span class="relative"><i class="fa-solid <?= $ic ?>"></i><?= $k === 'inbox' && $unread ? '<span class="absolute -top-1 -right-2 h-2 w-2 rounded-full bg-rose-500"></span>' : ($k === 'tickets' && $openTickets ? '<span class="absolute -top-1 -right-2 h-2 w-2 rounded-full bg-amber-500"></span>' : '') ?></span><span><?= $l ?></span></a><?php endif; ?>
  <?php endforeach; ?>
</nav>
<div id="m-more" class="vk-modal hidden"><div class="vk-modal-backdrop" data-modal-close></div><div class="vk-modal-card max-w-md !mt-auto !mb-0 sm:!my-auto rounded-b-none sm:rounded-b-3xl"><div class="p-4 grid grid-cols-3 gap-2">
  <?php foreach ($nav as $k => [$l, $ic]): ?><a href="<?= e(portal_page($k)) ?>" class="flex flex-col items-center gap-1.5 rounded-2xl p-3 hover:bg-surface2 text-center"><span class="grid h-11 w-11 place-items-center rounded-2xl bg-accent/10 text-accent"><i class="fa-solid <?= $ic ?>"></i></span><span class="text-xs font-semibold"><?= e($l) ?></span></a><?php endforeach; ?>
  <a href="<?= e(portal_page('statements')) ?>" class="flex flex-col items-center gap-1.5 rounded-2xl p-3 hover:bg-surface2 text-center"><span class="grid h-11 w-11 place-items-center rounded-2xl bg-accent/10 text-accent"><i class="fa-solid fa-file-lines"></i></span><span class="text-xs font-semibold">Statements</span></a>
  <a href="<?= e(url('logout.php')) ?>" class="flex flex-col items-center gap-1.5 rounded-2xl p-3 hover:bg-surface2 text-center"><span class="grid h-11 w-11 place-items-center rounded-2xl bg-rose-500/10 text-rose-600"><i class="fa-solid fa-right-from-bracket"></i></span><span class="text-xs font-semibold">Sign out</span></a>
</div></div></div>
<!-- install prompt -->
<div id="install-banner" class="hidden fixed inset-x-3 bottom-20 lg:bottom-6 lg:left-auto lg:right-6 lg:w-96 z-50 vk-panel p-4 shadow-2xl">
  <div class="flex gap-3"><img src="<?= asset('img/icon-192.png') ?>" class="h-12 w-12 rounded-2xl" alt=""><div class="flex-1"><p class="font-bold">Install Vikao on your phone</p><p class="text-xs text-muted">Open your home, bills and requests in one tap — works like an app.</p></div><button class="vk-icon-btn !h-8 !w-8" id="install-x" aria-label="Dismiss"><i class="fa-solid fa-xmark"></i></button></div>
  <div id="install-android" class="hidden mt-3"><button class="vk-btn-accent w-full justify-center" id="install-go"><i class="fa-solid fa-download"></i>Install app</button></div>
  <div id="install-ios" class="hidden mt-3 text-sm space-y-2">
    <p class="flex items-center gap-3"><span class="grid h-7 w-7 place-items-center rounded-lg bg-accent/10 text-accent font-bold">1</span>Tap <b>Share</b> <i class="fa-solid fa-arrow-up-from-bracket text-sky-500"></i> at the bottom of Safari</p>
    <p class="flex items-center gap-3"><span class="grid h-7 w-7 place-items-center rounded-lg bg-accent/10 text-accent font-bold">2</span>Scroll and tap <b>Add to Home Screen</b> <i class="fa-regular fa-square-plus"></i></p>
    <p class="flex items-center gap-3"><span class="grid h-7 w-7 place-items-center rounded-lg bg-accent/10 text-accent font-bold">3</span>Tap <b>Add</b> — Vikao appears on your home screen</p>
  </div>
</div>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert2/11.10.8/sweetalert2.all.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js"></script>
<script src="<?= asset('js/vk.js') ?>"></script>
<script src="<?= asset('js/portal.js') ?>"></script>
<?= $GLOBALS['page_scripts'] ?? '' ?>
</body></html>
