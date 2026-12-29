/* Vikao portal — PWA install, service worker, payments */
(function ($) {
  'use strict';
  /* ---------- service worker ---------- */
  if ('serviceWorker' in navigator) window.addEventListener('load', () => navigator.serviceWorker.register(VK.url('sw.js')).catch(() => {}));

  /* ---------- install prompt: Android/Chrome auto, iOS guided ---------- */
  const standalone = window.matchMedia('(display-mode: standalone)').matches || window.navigator.standalone === true;
  const dismissed = () => { try { return +localStorage.getItem('vk-install-x') > Date.now(); } catch (e) { return false; } };
  const snooze = (days) => { try { localStorage.setItem('vk-install-x', Date.now() + days * 864e5); } catch (e) {} };
  let deferred = null;
  if (standalone) VK.api('install-mark', { mode: 'standalone' }, { silent: true });
  window.addEventListener('beforeinstallprompt', (e) => { e.preventDefault(); deferred = e; if (!standalone && !dismissed()) { $('#install-android').removeClass('hidden'); $('#install-banner').removeClass('hidden'); } $('[data-install]').removeClass('hidden'); });
  window.addEventListener('appinstalled', () => { $('#install-banner').addClass('hidden'); VK.api('install-mark', { mode: 'installed' }, { silent: true }); VK.toast('Vikao is installed 🎉'); });
  const isIOS = /iphone|ipad|ipod/i.test(navigator.userAgent) || (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1);
  $(function () {
    if (isIOS && !standalone) { $('[data-install-ios]').removeClass('hidden'); if (!dismissed()) setTimeout(() => { $('#install-ios').removeClass('hidden'); $('#install-banner').removeClass('hidden'); }, 1500); }
  });
  async function install() {
    if (deferred) { deferred.prompt(); const c = await deferred.userChoice; deferred = null; if (c.outcome !== 'accepted') snooze(3); $('#install-banner').addClass('hidden'); return; }
    if (isIOS) { $('#install-ios').removeClass('hidden'); $('#install-banner').removeClass('hidden'); return; }
    Swal.fire({ title: 'Install Vikao', html: 'Open your browser menu <b>⋮</b> and choose <b>Install app</b> / <b>Add to Home screen</b>.', icon: 'info' });
  }
  $(document).on('click', '#install-go, [data-install]', install);
  $(document).on('click', '#install-x', () => { snooze(7); $('#install-banner').addClass('hidden'); });

  /* ---------- payments ---------- */
  $(document).on('submit', '.pay-stk', function (e) {
    e.preventDefault(); const $f = $(this), $b = $f.find('button');
    VK.btnLoading($b, true, 'Sending prompt');
    VK.api('pay-stk', $f.serialize()).then(r => {
      VK.btnLoading($b, false);
      if (r.simulated) { Swal.fire({ icon: 'success', title: 'Payment received', text: r.message }).then(() => location.reload()); return; }
      Swal.fire({ icon: 'info', title: 'Check your phone', html: 'Enter your M-Pesa PIN on the prompt sent to <b>' + VK.esc(r.phone) + '</b>.<br><span class="text-sm">This page refreshes once the payment arrives.</span>', showConfirmButton: false, allowOutsideClick: false, didOpen: () => {
        let n = 0; const t = setInterval(() => { n++; VK.api('invoice-status', { invoice: $f.find('[name=invoice]').val() }, { silent: true }).then(s => { if (s.paid_more || n > 30) { clearInterval(t); Swal.close(); location.reload(); } }); }, 4000); } });
    }).catch(() => VK.btnLoading($b, false));
  });
  $(document).on('click', '.pay-card', function () { const $b = $(this); VK.btnLoading($b, true); VK.api('pay-card', { invoice: $b.data('invoice') }).then(r => { if (r.url) location.href = r.url; else { VK.toast(r.message); setTimeout(() => location.reload(), 800); } }).catch(() => VK.btnLoading($b, false)); });
})(jQuery);
