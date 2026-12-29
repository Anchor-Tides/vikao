<?php
/** Password reset: request a link (?) or set a new password (?token=). */
define('VK_APP', 'portal');
require __DIR__ . '/core/bootstrap.php';
$token = (string)($_GET['token'] ?? $_POST['token'] ?? '');
$sent = false; $error = null;
$acc = $token !== '' ? one("SELECT a.*, p.first_name FROM prt_accounts a JOIN prpt_parties p ON p.id = a.party_id WHERE a.reset_token_hash = ? AND a.reset_expires_at > NOW() AND a.status = 'active'", [hash('sha256', $token)]) : null;
if (is_post()) {
    verify_csrf();
    if ($token === '') {
        if (rate_limit('portal_reset:' . client_ip(), 5, 900)) {
            $login = strtolower(trim((string)input('login')));
            $a = one("SELECT a.*, p.* , a.id AS acc_id FROM prt_accounts a JOIN prpt_parties p ON p.id = a.party_id WHERE (a.username = ? OR p.email = ?) AND a.status = 'active'", [$login, $login]);
            if ($a && $a['email']) {
                $t = bin2hex(random_bytes(24));
                update('prt_accounts', ['reset_token_hash' => hash('sha256', $t), 'reset_expires_at' => date('Y-m-d H:i:s', strtotime('+1 hour'))], 'id = :id', ['id' => $a['acc_id']]);
                $link = rtrim((string)config('app.portal_url'), '/') . '/forgot.php?token=' . $t;
                send_message('email', $a['email'], 'Reset your Vikao password', email_wrap('Reset your password', '<p>Hi ' . e($a['first_name'] ?: $a['display_name']) . ',</p><p>Tap the button below to set a new password. The link works for 1 hour.</p><p><a href="' . e($link) . '" style="background:#D97706;color:#fff;padding:12px 18px;border-radius:10px;text-decoration:none;font-weight:700">Set a new password</a></p><p>If you didn\'t ask for this, ignore this email.</p>'), ['party_id' => (int)$a['party_id'], 'related_type' => 'portal_reset']);
            }
        }
        $sent = true; // same response whether or not the account exists
    } elseif ($acc) {
        $pw = (string)($_POST['password'] ?? '');
        if (strlen($pw) < 8 || !preg_match('/\d/', $pw)) $error = 'At least 8 characters including a number.';
        elseif ($pw !== ($_POST['password2'] ?? '')) $error = 'Passwords do not match.';
        else { update('prt_accounts', ['password_hash' => password_hash($pw, PASSWORD_DEFAULT), 'reset_token_hash' => null, 'reset_expires_at' => null], 'id = :id', ['id' => $acc['id']]); audit('portal', 'password_reset', 'party', $acc['party_id'], 'Reset portal password'); redirect(url('login.php', ['reset' => 1])); }
    }
}
$title = 'Reset password';
ob_start();
if ($token !== '' && !$acc): ?><p class="text-sm">This reset link has expired. <a class="text-accent font-semibold" href="<?= e(url('forgot.php')) ?>">Request a new one</a>.</p>
<?php elseif ($acc): ?>
<form method="post" class="space-y-4"><?= csrf_field() ?><input type="hidden" name="token" value="<?= e($token) ?>">
  <h1 class="font-display text-2xl font-bold">New password</h1><?php if ($error): ?><div class="vk-alert-error"><?= e($error) ?></div><?php endif; ?>
  <label class="block"><span class="vk-label">New password</span><input type="password" name="password" class="vk-input" autocomplete="new-password" required></label>
  <label class="block"><span class="vk-label">Confirm</span><input type="password" name="password2" class="vk-input" autocomplete="new-password" required></label>
  <button class="vk-btn-accent w-full !py-3.5">Save password</button></form>
<?php elseif ($sent): ?><div class="text-center py-3"><i class="fa-solid fa-envelope-circle-check text-4xl text-emerald-500"></i><h1 class="font-display text-xl font-bold mt-3">Check your email</h1><p class="text-sm text-muted">If an account matches, we've sent a reset link. It works for 1 hour.</p><a class="vk-btn-ghost mt-5" href="<?= e(url('login.php')) ?>">Back to sign in</a></div>
<?php else: ?>
<form method="post" class="space-y-4"><?= csrf_field() ?>
  <div><h1 class="font-display text-2xl font-bold">Forgot your password?</h1><p class="text-sm text-muted">Enter your username or email and we'll send you a reset link.</p></div>
  <label class="block"><span class="vk-label">Username or email</span><input name="login" class="vk-input" autocapitalize="none" required></label>
  <button class="vk-btn-accent w-full !py-3.5">Send reset link</button><p class="text-center text-sm"><a class="text-accent font-semibold" href="<?= e(url('login.php')) ?>">Back to sign in</a></p></form>
<?php endif; $body = ob_get_clean(); include __DIR__ . '/layout/auth.php';
