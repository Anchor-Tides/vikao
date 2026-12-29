# Vikao Self-Service Portal

The tenant, owner and landlord app for Vikao Properties. It is an installable PWA that works on Android, iPhone and desktop.

Stack: vanilla PHP 8.1+ and MySQL, with CDN front-end assets (Tailwind, jQuery, Font Awesome, SweetAlert2, Chart.js). There is no build step.

The portal has **no database of its own**. It runs on the Vikao PMS database (`vikao_pms`) and shares the PMS's `/core` folder (copied in here verbatim) and its uploads folder.

---

## 1. Install

1. Install the PMS first (`vikao-pms`, see its README). The PMS installer creates every table the portal uses (`prt_*`).
2. Put this folder on your web server, e.g. `/var/www/vikao-portal`, ideally on its own (sub)domain such as `my.vikao.co.ke`.
3. Copy `config/config.sample.php` to `config/config.php` and set:
   - **`db`**: the same database as the PMS.
   - **`app.key`**: exactly the same value as the PMS.
   - **`uploads.dir`**: the PMS `uploads/` folder (absolute path if the apps sit on different paths). Leases, ticket photos and meter photos live there.
   - **`app.portal_url` / `app.pms_url`**: the same values as in the PMS config.
4. Serve over **HTTPS**. The service worker and the install prompt only work on HTTPS (or localhost).

Apache `.htaccess` files deny access to `config/`, `core/`, `lib/`, `layout/`, `pages/` and `uploads/`. On Nginx, add the equivalent rules.

**`/core` must stay identical to the PMS's `/core`.** When you update the PMS core, copy it here too.

## 2. How people get in

1. Staff open an account in the PMS (Billing → lease wizard, with "Email portal activation links" on) or press **Send activation link** on the person's Portal tab.
2. The person gets an email with an **activation link** (`activate.php?token=…`), valid for 7 days.
3. On that page they choose their **own unique username** (3–30 characters: lowercase letters, digits, `.` and `_`) and a password (at least 8 characters, including a digit), then accept the terms.
4. They land on Home with a welcome message. After that they log in at `login.php` with their username or email. "Forgot password" sends a 1-hour reset link.

## 3. Install as an app (PWA)

| Platform | Behaviour |
|---|---|
| Android / Chrome / Edge | The browser's install prompt is captured and shown as an **Install** banner and button. One tap installs it. |
| iPhone / iPad (Safari) | iOS has no install prompt, so the portal shows **guided steps**: Share → Add to Home Screen → Add. |
| Both | Dismissing the banner snoozes it for 7 days. The Home page keeps an install card until the app is installed. |

- Installs are recorded on the account (`prt_accounts.app_installed_at`) and feed the **portal adoption** report in the PMS.
- `sw.js` caches the app shell. `offline.html` is shown when there is no connection.
- Icons are in `assets/img/`. Replace them with your final artwork, keeping the sizes.

## 4. What's inside

| Page (`?p=`) | Purpose |
|---|---|
| `home` | Amount due, Pay now, notices, units, open bills, requests, latest updates |
| `units`, `unit` | Each unit: overview, bills, meters and readings (submit your own reading with a photo), lease agreement, parking, amenities and rules, and the tenancy **journey** |
| `invoices`, `invoice` | Bills to pay, all bills, receipts. Pay by **M-Pesa STK push**, card (Stripe) or paybill instructions. Printable invoice |
| `statements` | Account statement. Owners also get a landlord statement. Both are printable |
| `tickets`, `new-ticket`, `ticket` | Maintenance and enquiry requests with photos, a chat thread with the office, rating and reopen |
| `inbox` | Notifications |
| `documents`, `document` | Lease agreement and other documents |
| `revenue`, `remittance` | **Landlords:** earnings, where the money went (fees, expenses), remitted vs not yet remitted, property status, remittances |
| `profile` | Contact details, password, theme |

Payments use the PMS integrations. While they are in **simulate** mode (the default), "Pay with M-Pesa" completes instantly with a fake receipt, so you can demo without real money.

## 5. Demo logins (password `Portal@2026`)

These work after the PMS demo install.

| User | Who |
|---|---|
| jane | Tenant, Kilimani Heights A-G01 |
| tom | Tenant, A-G02 (has overdue bills) |
| esther | Tenant, A-101 |
| acme | Company tenant (Acme Logistics Ltd) |
| peter | Landlord, owns a block (Revenue page) |
| sarah | Co-owner |
| ruth | Owner |
| ahmed | Owner |

**Remove or reset these before going live.**
