<?php /** Minimal layout for sign-in / activation / reset. Vars: $title, $body */ ?><!doctype html><html lang="en" class="h-full"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover"><title><?= e($title) ?> · Vikao</title>
<link rel="manifest" href="<?= e(url('manifest.webmanifest')) ?>"><meta name="theme-color" content="#1E293B"><link rel="apple-touch-icon" href="<?= asset('img/apple-touch-icon.png') ?>"><meta name="apple-mobile-web-app-capable" content="yes"><meta name="apple-mobile-web-app-title" content="Vikao">
<link rel="icon" href="<?= asset('img/favicon.png') ?>"><link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Poppins:wght@700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"><script src="https://cdn.tailwindcss.com/3.4.16"></script>
<script>tailwind.config={darkMode:'class',theme:{extend:{fontFamily:{sans:['"Plus Jakarta Sans"','sans-serif'],display:['Poppins','sans-serif']},colors:['canvas','surface','surface2','ink','inksoft','muted','line','accent','accentink','nav','navink'].reduce(function(o,k){o[k]='rgb(var(--vk-'+k+') / <alpha-value>)';return o},{})}}};if(matchMedia('(prefers-color-scheme: dark)').matches)document.documentElement.classList.add('dark');</script>
<link rel="stylesheet" href="<?= asset('css/vk.css') ?>"><link rel="stylesheet" href="<?= asset('css/portal.css') ?>"></head>
<body class="min-h-full bg-canvas text-ink font-sans antialiased">
<div class="min-h-screen flex flex-col">
  <div class="p-hero !rounded-none !rounded-b-[2rem] px-6 pt-12 pb-16 text-center" style="padding-top:max(3rem,env(safe-area-inset-top))">
    <img src="<?= asset('img/logo-mark.svg') ?>" class="h-14 w-14 rounded-2xl mx-auto" alt="">
    <p class="font-display text-2xl font-bold mt-3">vikao<span class="text-amber-400">.</span></p>
    <p class="text-sm text-slate-300 mt-1"><?= e(setting('portal_welcome', 'Everything about your home, in one place.')) ?></p>
  </div>
  <div class="flex-1 px-5 -mt-10"><div class="mx-auto w-full max-w-md vk-panel p-6 shadow-xl"><?= $body ?></div>
    <p class="text-center text-xs text-muted mt-6 mb-8"><?= e(setting('company_name')) ?> · <?= e(setting('company_phone')) ?></p></div>
</div>
<script>if('serviceWorker' in navigator)navigator.serviceWorker.register('<?= e(url('sw.js')) ?>').catch(()=>{});</script>
</body></html>
