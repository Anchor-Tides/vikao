<?php
/** Official listings written straight from the PMS (no managed unit needed). Mirrors the marketplace's save rules. */
const EO_DETAIL = ['residential' => 'listing_residential_details', 'short_stay' => 'listing_residential_details', 'commercial' => 'listing_commercial_details',
    'land' => 'listing_land_details', 'service' => 'listing_service_details'];
const EO_SHORT_ONLY = ['max_guests', 'beds', 'min_nights', 'check_in_time', 'check_out_time', 'cleaning_fee', 'security_deposit'];
const EO_ACRES = ['acre' => 1, 'hectare' => 2.4710538, 'sqm' => 1 / 4046.8564, 'sqft' => 1 / 43560, 'plot_50x100' => 5000 / 43560, 'plot_40x80' => 3200 / 43560, 'plot_100x100' => 10000 / 43560];

/** Editable columns of a table, read from the schema: [name => ['type','options','required']] */
function eo_columns(string $table): array {
    $out = [];
    foreach (eall("SHOW COLUMNS FROM `$table`") as $c) {
        if (in_array($c['Field'], ['listing_id', 'property_type_id', 'size_sqm', 'size_acres'], true)) continue;
        $t = $c['Type']; $opts = [];
        if (str_starts_with($t, 'enum(')) { preg_match_all("/'([^']*)'/", $t, $m); foreach ($m[1] as $v) $opts[$v] = ucfirst(str_replace('_', ' ', $v)); $type = 'select'; }
        elseif (str_starts_with($t, 'tinyint(1)')) { $type = 'select'; $opts = ['1' => 'Yes', '0' => 'No']; }
        elseif (preg_match('/int|decimal/', $t)) $type = 'number';
        else $type = $t === 'time' ? 'time' : 'text';
        $out[$c['Field']] = ['type' => $type, 'options' => $opts, 'required' => $c['Null'] === 'NO' && $c['Default'] === null];
    }
    return $out;
}

function eo_find(int $id): ?array { return eone("SELECT * FROM listings WHERE id = ? AND is_official = 1 AND deleted_at IS NULL", [$id]); }

/** Validate and move uploaded photos into the marketplace uploads folder, with a thumbnail. */
function eo_uploads(): array {
    $out = [];
    foreach ((array)($_FILES['photos']['name'] ?? []) as $i => $name) {
        $err = $_FILES['photos']['error'][$i]; if ($err === UPLOAD_ERR_NO_FILE) continue;
        $tmp = $_FILES['photos']['tmp_name'][$i];
        $mime = $err === UPLOAD_ERR_OK ? (string)mime_content_type($tmp) : '';
        $ext = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp'][$mime] ?? null;
        if (!$ext || filesize($tmp) > 5 * 1024 * 1024 || !getimagesize($tmp)) throw new ValidationError(['photos' => "$name: use a JPG, PNG or WebP under 5 MB."]);
        $out[] = compact('tmp', 'mime', 'ext');
    }
    return $out;
}
function eo_store_photo(int $listingId, array $f, int $sort, array &$written): void {
    $sub = date('Y/m'); $dir = rtrim((string)config('ecom_db.uploads_dir'), '/') . "/$sub";
    if (!is_dir($dir)) @mkdir($dir, 0775, true);
    $base = $listingId . '-' . bin2hex(random_bytes(8)); $dest = "$dir/$base.{$f['ext']}";
    if (!@move_uploaded_file($f['tmp'], $dest)) throw new RuntimeException('Could not write to the marketplace uploads folder (check ecom_db.uploads_dir and permissions).');
    $written[] = $dest; [$w, $h] = getimagesize($dest);
    $path = $thumb = "uploads/listings/$sub/$base.{$f['ext']}";
    if (function_exists('imagecreatefromstring') && ($img = @imagecreatefromstring(file_get_contents($dest)))) {
        $tw = min(640, $w); $th = max(1, (int)round($h * $tw / $w)); $t = imagecreatetruecolor($tw, $th);
        imagefill($t, 0, 0, imagecolorallocate($t, 255, 255, 255)); imagecopyresampled($t, $img, 0, 0, 0, 0, $tw, $th, $w, $h);
        if (imagejpeg($t, "$dir/$base-thumb.jpg", 80)) { $thumb = "uploads/listings/$sub/$base-thumb.jpg"; $written[] = "$dir/$base-thumb.jpg"; }
    }
    insert('listing_media', ['listing_id' => $listingId, 'path' => $path, 'thumb_path' => $thumb, 'mime_type' => $f['mime'], 'size_bytes' => filesize($dest),
        'width' => $w, 'height' => $h, 'sort_order' => $sort], ecom_db());
}

/** Create or update an official listing from the PMS form. Returns its uuid. */
function eo_save(): string {
    $id = (int)input_int('id', 0); $old = $id ? eo_find($id) : null;
    if ($id && !$old) throw new ValidationError(['title' => 'Official listing not found.']);
    $err = [];
    $cat = eone("SELECT * FROM categories WHERE id = ? AND is_postable = 1", [(int)input_int('category_id', 0)]);
    if (!$cat) throw new ValidationError(['category_id' => 'Choose a category.']);
    $family = $cat['family']; $service = $family === 'service'; $deal = $cat['deal_type'];
    $title = (string)input('title');
    if (mb_strlen($title) < 8 || mb_strlen($title) > 140) $err['title'] = 'Title must be 8 to 140 characters.';
    // keep basic tags only, with every attribute stripped
    $html = preg_replace('/<([a-z0-9]+)\b[^>]*>/i', '<$1>', strip_tags((string)input('description'), '<p><br><strong><b><em><i><u><ul><ol><li><h2><h3><h4>'));
    if ($html === strip_tags($html)) $html = nl2br($html);
    $text = trim(html_entity_decode(strip_tags(str_replace('<', ' <', $html))));
    if (mb_strlen($text) < 30) $err['description'] = 'Describe the listing in at least 30 characters.';
    $chain = []; $loc = (int)input_int('location_id', 0);
    while ($loc && count($chain) < 5 && ($r = eone("SELECT id, parent_id, country_id FROM locations WHERE id = ?", [$loc]))) { array_unshift($chain, $r); $loc = (int)$r['parent_id']; }
    if (!$chain || (!$service && count($chain) < 2)) $err['location_id'] = 'Pick a location from the list (sub-county or estate).';
    $price = input_num('price'); $fee = input_num('reservation_fee');
    if (!$service && !($price > 0)) $err['price'] = 'Enter a price.';
    if (!$service && !($fee > 0)) $err['reservation_fee'] = 'Official listings need a reservation fee.';

    $table = EO_DETAIL[$family]; $in = (array)($_POST['d'] ?? []); $detail = [];
    foreach (eo_columns($table) as $col => $def) {
        if ($family !== 'short_stay' && in_array($col, EO_SHORT_ONLY, true)) continue;
        $v = trim((string)($in[$col] ?? ''));
        if ($v !== '') $detail[$col] = $v; elseif ($def['required']) $err["d[$col]"] = ucfirst(str_replace('_', ' ', $col)) . ' is required.';
    }
    $need = ['residential' => ['bedrooms', 'bathrooms', 'condition', 'furnishing'], 'short_stay' => ['bedrooms', 'bathrooms', 'max_guests'],
             'commercial' => ['size_value', 'condition'], 'land' => ['size_value', 'tenure', 'title_status'], 'service' => []][$family];
    foreach ($need as $col) if (!isset($detail[$col])) $err["d[$col]"] = ucfirst(str_replace('_', ' ', $col)) . ' is required.';
    if (!$service) {
        $pt = (int)input_int('property_type_' . ($family === 'short_stay' ? 'residential' : $family), 0);
        if (!eval_("SELECT 1 FROM property_types WHERE id = ? AND family = ?", [$pt, $family === 'short_stay' ? 'residential' : $family])) $err['property_type_' . $family] = 'Choose the property type.';
        $detail['property_type_id'] = $pt;
    }
    if (isset($detail['size_value'])) {
        $unit = $detail['size_unit'] ?? ($family === 'land' ? 'acre' : 'sqm');
        if ($family === 'land') $detail['size_acres'] = round($detail['size_value'] * (EO_ACRES[$unit] ?? 1), 4);
        else $detail['size_sqm'] = round($detail['size_value'] * ($unit === 'sqft' ? 0.09290304 : 1), 2);
    }

    $remove = $old ? array_map('intval', input_array('remove_media')) : [];
    $media = $old ? eall("SELECT * FROM listing_media WHERE listing_id = ? ORDER BY sort_order, id", [$id]) : [];
    $gone = array_filter($media, fn($m) => in_array((int)$m['id'], $remove, true));
    $files = eo_uploads(); $total = count($media) - count($gone) + count($files);
    if ($total < 6 || $total > 20) $err['photos'] = "A listing needs 6 to 20 photos (you have $total).";

    $packages = [];
    foreach ((array)($_POST['packages'] ?? []) as $p) {
        if (empty($p['name']) && empty($p['total_price'])) continue;
        if (empty($p['name']) || !((float)($p['total_price'] ?? 0) > 0)) { $err['packages'] = 'Each package needs a name and total price.'; continue; }
        $packages[] = ['name' => mb_substr($p['name'], 0, 100), 'description' => mb_substr((string)($p['description'] ?? ''), 0, 500) ?: null,
            'package_type' => in_array($p['package_type'] ?? '', ['outright', 'installment', 'lease', 'short_stay', 'custom'], true) ? $p['package_type'] : 'outright',
            'total_price' => (float)$p['total_price'], 'deposit_amount' => is_numeric($p['deposit_amount'] ?? null) ? (float)$p['deposit_amount'] : null,
            'is_recommended' => (int)!empty($p['is_recommended']), 'sort_order' => count($packages)];
    }
    $official = eone("SELECT id FROM users WHERE account_type = 'official' ORDER BY id LIMIT 1");
    if (!$official) $err['title'] = 'No official account exists in the marketplace.';
    if ($err) throw new ValidationError($err);

    $priceUnit = 'entire';
    if (in_array($family, ['commercial', 'land'], true)) $priceUnit = input("price_unit_$family") ?: 'entire';
    if ($service) $priceUnit = ['hourly' => 'hour', 'daily' => 'day', 'per_sqm' => 'sqm_service', 'per_unit' => 'unit', 'per_visit' => 'visit'][$detail['pricing_model'] ?? 'quote'] ?? 'job';
    $sc = !$service && $family !== 'land' ? (float)input_num('service_charge_amount', 0) : 0;
    preg_match('#(?:youtu\.be/|[?&]v=|/embed/|/shorts/)([A-Za-z0-9_-]{11})#', (string)input('youtube_url'), $yt);
    $row = ['category_id' => $cat['id'], 'family' => $family, 'deal_type' => $deal, 'title' => $title, 'slug' => slugify($title),
        'description_html' => $html, 'description_text' => $text, 'country_id' => end($chain)['country_id'], 'location_id' => end($chain)['id'], 'region_id' => $chain[0]['id'],
        'address' => input('address') ?: null, 'estate' => input('estate') ?: null, 'price' => $price, 'price_unit' => $priceUnit,
        'billing_period' => in_array($deal, ['rent', 'short_stay'], true) ? (input('billing_period') ?: 'month') : 'once',
        'is_negotiable' => (int)!!input('is_negotiable'), 'reservation_fee' => $fee, 'has_service_charge' => (int)($sc > 0),
        'service_charge_amount' => $sc > 0 ? $sc : null, 'service_charge_period' => $sc > 0 ? (input('service_charge_period') ?: 'month') : null,
        'listed_by' => input('listed_by') ?: 'company', 'youtube_url' => $yt ? input('youtube_url') : null, 'youtube_video_id' => $yt[1] ?? null];

    $written = [];
    try {
        $uuid = tx(function () use ($old, $row, $official, $table, $detail, $family, $files, $gone, $packages, &$written) {
            $db = ecom_db();
            if ($old) {
                $id = (int)$old['id']; $uuid = $old['uuid'];
                eq("UPDATE listings SET " . implode(', ', array_map(fn($k) => "`$k` = :$k", array_keys($row))) . " WHERE id = :id", $row + ['id' => $id]);
                foreach (array_unique(EO_DETAIL) as $t) eq("DELETE FROM $t WHERE listing_id = ?", [$id]);
                foreach (['listing_features', 'listing_service_areas', 'listing_packages'] as $t) eq("DELETE FROM $t WHERE listing_id = ?", [$id]);
                foreach ($gone as $m) eq("DELETE FROM listing_media WHERE id = ?", [$m['id']]);
            } else {
                $uuid = uuid4();
                $id = insert('listings', $row + ['uuid' => $uuid, 'ref_code' => 'VK-' . random_code(6), 'user_id' => $official['id'], 'is_official' => 1,
                    'is_premium' => 1, 'status' => 'active', 'submitted_at' => date('Y-m-d H:i:s'), 'published_at' => date('Y-m-d H:i:s')], $db);
            }
            insert($table, ['listing_id' => $id] + $detail, $db);
            foreach (input_array('features') as $f) eq("INSERT IGNORE INTO listing_features (listing_id, feature_id) SELECT ?, id FROM features WHERE id = ? AND FIND_IN_SET(?, families)", [$id, (int)$f, $family]);
            if ($family === 'service') foreach (input_array('service_areas') as $a) eq("INSERT IGNORE INTO listing_service_areas (listing_id, location_id) VALUES (?, ?)", [$id, (int)$a]);
            foreach ($packages as $p) insert('listing_packages', ['listing_id' => $id] + $p, $db);
            $sort = (int)eval_("SELECT COALESCE(MAX(sort_order), -1) + 1 FROM listing_media WHERE listing_id = ?", [$id]);
            foreach ($files as $f) eo_store_photo($id, $f, $sort++, $written);
            eq("UPDATE listings SET cover_media_id = (SELECT id FROM listing_media WHERE listing_id = ? ORDER BY sort_order, id LIMIT 1) WHERE id = ?", [$id, $id]);
            eq("INSERT INTO listing_reviews (listing_id, submission_type, decision, reviewer_source, decided_at) VALUES (?, ?, 'approved', 'pms', NOW())", [$id, $old ? 'edit' : 'new']);
            return $uuid;
        }, ecom_db());
    } catch (Throwable $e) { array_map('unlink', $written); throw $e; }
    $root = dirname(rtrim((string)config('ecom_db.uploads_dir'), '/'), 2);
    foreach ($gone as $m) foreach (array_unique([$m['path'], $m['thumb_path']]) as $p) if ($p && is_file("$root/$p")) @unlink("$root/$p");
    insert('ecm_sync_log', ['action' => $old ? 'listing.official_update' : 'listing.official_create', 'ecom_ref' => $uuid, 'details' => json_encode(['title' => $title]), 'user_id' => staff_id()]);
    audit('ecommerce', $old ? 'update' : 'create', 'ecom_listing', $old['id'] ?? null, 'Official listing: ' . $title);
    return $uuid;
}
