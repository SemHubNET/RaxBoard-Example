<?php
// Read default theme mode from style property cache
$__defaultTheme = 'dark';
$__projectRoot = defined('APP_ROOT') ? APP_ROOT : (realpath($_SERVER['DOCUMENT_ROOT'] . '/..') ?: dirname(__DIR__, 2));
$__activeStyleId = $activeStyleId ?? 1;
$__propCache = $__projectRoot . '/data/cache/style_properties/style_' . $__activeStyleId . '.php';
if (file_exists($__propCache)) {
    $__props = require $__propCache;
    $__raw = $__props['defaultThemeMode'] ?? 'dark';
    if (is_string($__raw)) {
        $__decoded = json_decode($__raw, true);
        $__defaultTheme = (is_array($__decoded) && isset($__decoded['value'])) ? $__decoded['value'] : trim($__raw, '"');
    }
    // Read dark mode toggle setting
    $__dmRaw = $__props['enableDarkModeToggle'] ?? '1';
    if (is_string($__dmRaw)) {
        $__dmDec = json_decode($__dmRaw, true);
        $__showDarkToggle = (is_array($__dmDec) && isset($__dmDec['value'])) ? (bool) $__dmDec['value'] : (bool) trim($__dmRaw, '"');
    } else {
        $__showDarkToggle = (bool) $__dmRaw;
    }
    // Read enableAnimations setting
    $__animRaw = $__props['enableAnimations'] ?? '1';
    if (is_string($__animRaw)) {
        $__animDec = json_decode($__animRaw, true);
        $__enableAnimations = (is_array($__animDec) && isset($__animDec['value'])) ? (bool) $__animDec['value'] : (bool) trim($__animRaw, '"');
    } else {
        $__enableAnimations = (bool) $__animRaw;
    }
} else {
    $__showDarkToggle = true;
    $__enableAnimations = true;
}
?>
<!DOCTYPE html>
<html lang="tr" data-theme="<?= htmlspecialchars($__defaultTheme) ?>" x-data="themeSwitcher" hx-ext="head-support">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <?php
    // Dynamic title with configurable separator and format
    $__sep = $options['seo_title_separator'] ?? ' | ';
    $__siteTitle = $options['board_title'] ?? 'RaxBoard';
    $__pgTitle = $pageTitle ?? '';
    if ($__pgTitle && ($options['seo_title_format'] ?? 'page_first') === 'site_first') {
        $__fullTitle = $__siteTitle . $__sep . $__pgTitle;
    } elseif ($__pgTitle) {
        $__fullTitle = $__pgTitle . $__sep . $__siteTitle;
    } else {
        $__fullTitle = $__siteTitle;
    }
    ?>
    <title>
        <?= $e($__fullTitle) ?>
    </title>
    <meta name="description" content="<?= $e($options['board_description'] ?? 'Premium PHP Forum Platform') ?>">

    <?php if (!empty($options['seo_meta_keywords'])): ?>
        <meta name="keywords" content="<?= $e($options['seo_meta_keywords']) ?>">
    <?php endif; ?>

    <?php if (!empty($options['seo_meta_robots'])): ?>
        <meta name="robots" content="<?= $e($options['seo_meta_robots']) ?>">
    <?php endif; ?>

    <?php if (!empty($options['seo_canonical_enabled']) && $options['seo_canonical_enabled'] === '1' && !empty($options['board_url'])): ?>
        <link rel="canonical" href="<?= $e($options['board_url']) ?>">
    <?php endif; ?>

    <!-- OpenGraph -->
    <meta property="og:site_name" content="<?= $e($__siteTitle) ?>">
    <meta property="og:title" content="<?= $e($__fullTitle) ?>">
    <meta property="og:description" content="<?= $e($options['board_description'] ?? '') ?>">
    <meta property="og:type" content="<?= $e($options['seo_og_type'] ?? 'website') ?>">
    <?php if (!empty($options['seo_og_image'])): ?>
        <meta property="og:image" content="<?= $e($options['seo_og_image']) ?>">
    <?php endif; ?>
    <?php if (!empty($options['board_url'])): ?>
        <meta property="og:url" content="<?= $e($options['board_url']) ?>">
    <?php endif; ?>

    <!-- Twitter Card -->
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="<?= $e($__fullTitle) ?>">
    <meta name="twitter:description" content="<?= $e($options['board_description'] ?? '') ?>">
    <?php if (!empty($options['seo_twitter_site'])): ?>
        <meta name="twitter:site" content="<?= $e($options['seo_twitter_site']) ?>">
    <?php endif; ?>
    <?php if (!empty($options['seo_og_image'])): ?>
        <meta name="twitter:image" content="<?= $e($options['seo_og_image']) ?>">
    <?php endif; ?>

    <!-- Google Search Console Verification -->
    <?php if (!empty($options['seo_google_verification'])): ?>
        <meta name="google-site-verification" content="<?= $e($options['seo_google_verification']) ?>">
    <?php endif; ?>

    <meta name="csrf-token" content="<?= htmlspecialchars($csrf_token ?? '') ?>">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="/vendor/fontawesome/css/all.min.css">
    <?php
    $__cssRoot = $__projectRoot . '/public/css/';
    $__vRoot = $__projectRoot . '/public/vendor/';
    ?>
    <link rel="stylesheet" href="/css/banner.css?v=<?= @filemtime($__cssRoot . 'banner.css') ?: 1 ?>">
    <link rel="stylesheet" href="/css/bbcode.css?v=<?= @filemtime($__cssRoot . 'bbcode.css') ?: 1 ?>">
    <link rel="stylesheet" href="/css/banned.css?v=<?= @filemtime($__cssRoot . 'banned.css') ?: 1 ?>">
    <link rel="stylesheet" href="/css/skeleton.css?v=<?= @filemtime($__cssRoot . 'skeleton.css') ?: 1 ?>">

    <!-- htmx — SPA-like navigation (self-hosted) -->
    <script src="/vendor/htmx/htmx.min.js" defer></script>
    <script src="/vendor/htmx/head-support.js" defer></script>

    <!-- Core styles (view transitions, component bridge, accessibility, flash/toast) -->
        <!-- RaxBoard Design System (RDS) component primitives -->
    <link rel="stylesheet" href="/css/rds.css?v=<?= @filemtime($__projectRoot . '/public/css/rds.css') ?: 1 ?>">
    <link rel="stylesheet" href="/css/core.css?v=<?= @filemtime($__cssRoot . 'core.css') ?: 1 ?>">

    <rax:vite entries="'resources/js/app.js'" />
    <?php
    // Inject style properties as CSS variables
    $__styleCssFile = $__projectRoot . '/data/cache/style_properties/style_' . $__activeStyleId . '.css';
    if (file_exists($__styleCssFile)) {
        $__cssVersion = filemtime($__styleCssFile);
        echo '<style id="rb-style-properties" data-v="' . $__cssVersion . '">' . file_get_contents($__styleCssFile) . '</style>';
    }
    // Inject custom CSS from style properties
    if (!empty($__props['customCss'])) {
        $__ccRaw = $__props['customCss'];
        $__ccDec = is_string($__ccRaw) ? json_decode($__ccRaw, true) : null;
        $__customCss = (is_array($__ccDec) && isset($__ccDec['value'])) ? $__ccDec['value'] : (is_string($__ccRaw) ? trim($__ccRaw, '"') : '');
        if ($__customCss !== '' && $__customCss !== '0') {
            echo '<style id="rb-custom-css">' . $__customCss . '</style>';
        }
    }
    ?>
    <script>
        // Flash auto-dismiss after 5s
        document.addEventListener('DOMContentLoaded', function () {
            document.querySelectorAll('.flash-banner').forEach(function (el) {
                setTimeout(function () { el.classList.add('fade-out'); setTimeout(function () { el.remove() }, 300) }, 5000);
            });
            // Double-submit protection: disable submit buttons on form submit
            document.querySelectorAll('form').forEach(function (form) {
                if (form.dataset.noDoubleSubmit) return;
                form.addEventListener('submit', function (e) {
                    var btns = form.querySelectorAll('[type="submit"],button:not([type="button"]):not([type="reset"])');
                    btns.forEach(function (b) {
                        if (b.disabled) return;
                        b.disabled = true;
                        b.dataset.originalText = b.innerHTML;
                        b.innerHTML = '<i class="fas fa-spinner fa-spin"></i> ' + b.textContent.trim();
                        // Re-enable after 3s failsafe (e.g. validation error without redirect)
                        setTimeout(function () { b.disabled = false; b.innerHTML = b.dataset.originalText || b.textContent; }, 3000);
                    });
                });
            });
        });
        // ─── Global Toast Notification ───────────────────────────
        window.showToast = function (message, type) {
            type = type || 'error';
            var colors = {
                error: { bg: 'linear-gradient(135deg, #dc2626, #b91c1c)', icon: 'fa-circle-exclamation' },
                success: { bg: 'linear-gradient(135deg, #16a34a, #15803d)', icon: 'fa-check-circle' },
                info: { bg: 'linear-gradient(135deg, #2563eb, #1d4ed8)', icon: 'fa-info-circle' },
                warning: { bg: 'linear-gradient(135deg, #d97706, #b45309)', icon: 'fa-triangle-exclamation' }
            };
            var cfg = colors[type] || colors.error;
            var el = document.createElement('div');
            el.className = 'htmx-error-toast';
            el.style.background = cfg.bg;
            el.innerHTML = '<i class="fas ' + cfg.icon + '"></i> ' + message;
            el.onclick = function () { el.classList.remove('show'); setTimeout(function () { el.remove(); }, 350); };
            document.body.appendChild(el);
            requestAnimationFrame(function () { requestAnimationFrame(function () { el.classList.add('show'); }); });
            setTimeout(function () { el.classList.remove('show'); setTimeout(function () { el.remove(); }, 350); }, 4000);
        };
        // ─── Global Prompt Modal (replaces window.prompt) ────────
        window.raxPrompt = function (label, defaultVal) {
            return new Promise(function (resolve) {
                var overlay = document.getElementById('rax-prompt-overlay');
                var input = document.getElementById('rax-prompt-input');
                var labelEl = document.getElementById('rax-prompt-label');
                labelEl.textContent = label || 'Enter value:';
                input.value = defaultVal || '';
                overlay.style.display = '';
                input.focus();
                overlay._resolve = resolve;
            });
        };
        window._raxPromptSubmit = function () {
            var overlay = document.getElementById('rax-prompt-overlay');
            var input = document.getElementById('rax-prompt-input');
            overlay.style.display = 'none';
            if (overlay._resolve) overlay._resolve(input.value);
        };
        window._raxPromptCancel = function () {
            var overlay = document.getElementById('rax-prompt-overlay');
            overlay.style.display = 'none';
            if (overlay._resolve) overlay._resolve(null);
        };

        // ─── Global Confirm Modal (replaces window.confirm) ──────
        window.raxConfirm = function (message) {
            return new Promise(function (resolve) {
                var overlay = document.getElementById('rax-confirm-overlay');
                var msgEl = document.getElementById('rax-confirm-message');
                msgEl.textContent = message || 'Are you sure?';
                overlay.style.display = '';
                overlay._resolve = resolve;
            });
        };
        window._raxConfirmYes = function () {
            var overlay = document.getElementById('rax-confirm-overlay');
            overlay.style.display = 'none';
            if (overlay._resolve) overlay._resolve(true);
        };
        window._raxConfirmNo = function () {
            var overlay = document.getElementById('rax-confirm-overlay');
            overlay.style.display = 'none';
            if (overlay._resolve) overlay._resolve(false);
        };
    </script>
    <!-- Customizer Live Preview Listener -->
    <script>
        window.addEventListener('message', function (e) {
            if (!e.data || !e.data.type) return;
            if (e.data.type === 'rb-customizer-css' && e.data.variables) {
                e.data.variables.forEach(function (v) {
                    document.documentElement.style.setProperty(v.name, v.value);
                });
            }
            if (e.data.type === 'rb-customizer-custom-css') {
                var el = document.getElementById('rb-customizer-preview-css');
                if (!el) { el = document.createElement('style'); el.id = 'rb-customizer-preview-css'; document.head.appendChild(el); }
                el.textContent = e.data.css || '';
            }
            if (e.data.type === 'rb-customizer-theme') {
                document.documentElement.setAttribute('data-theme', e.data.theme);
            }
        });
    </script>
    <rax:hook name="html_head_end" />
</head>

<body class="min-h-screen flex flex-col<?= empty($__enableAnimations) ? ' no-animations' : '' ?>" hx-boost="true"
    hx-indicator="#rb-progress" hx-swap="innerHTML show:window:top" hx-target="body" <?php if (isset($currentUser) && $currentUser): ?> data-notifications-endpoint="/api/v1/notifications"
        data-conversations-endpoint="/api/v1/conversations" <?php endif; ?>>
    <?php if (empty($__enableAnimations)): ?>
        <style>
            .no-animations *,
            .no-animations *::before,
            .no-animations *::after {
                animation-duration: 0s !important;
                animation-delay: 0s !important;
                transition-duration: 0s !important;
                transition-delay: 0s !important;
            }
        </style>
    <?php endif; ?>
    <!-- Skip to Content (Accessibility) -->
    <a href="#main-content" class="skip-to-content"><?= $p('skip_to_content') ?></a>
    <!-- Top Loading Bar -->
    <div id="rb-progress"></div>
    <?php
    $currentUserId = null;
    $currentUsername = null;
    if (isset($currentUser) && $currentUser) {
        if (is_array($currentUser)) {
            $currentUserId = $currentUser['id'] ?? null;
            $currentUsername = $currentUser['username'] ?? null;
        } elseif (is_object($currentUser)) {
            $currentUserId = $currentUser->id ?? null;
            $currentUsername = $currentUser->username ?? null;
        }
    }
    ?>

    <!-- ═══ Hook: before_header ═══ -->
    <rax:hook name="page_container_top" />
    <rax:yield name="before_header" />

    <!-- ═══ Header (partials/header.php) ═══ -->
    <rax:include template="partials/header" />

    <!-- ═══ Hook: after_header ═══ -->
    <rax:yield name="after_header" />

    <!-- ═══ Hook: before_notices ═══ -->
    <rax:yield name="before_notices" />

    <!-- ═══ Notices (partials/notices.php) ═══ -->
    <rax:include template="partials/notices" />

    <!-- ═══ Hook: after_notices ═══ -->
    <rax:yield name="after_notices" />

    <!-- ═══ Ad: Header ═══ -->
    <?php if (isset($renderAd) && is_callable($renderAd)): ?>
        <?php $__adHeader = $renderAd('ad_header'); ?>
        <?php if ($__adHeader !== ''): ?>
            <div class="w-full max-w-screen-2xl mx-auto px-6 pt-4">
                <?= $__adHeader ?>
            </div>
        <?php endif; ?>
    <?php endif; ?>

    <!-- ═══ Hook: before_content ═══ -->
    <rax:hook name="content_wrapper_top" />
    <rax:yield name="before_content" />

    <!-- ═══ Main Content ═══ -->
    <main id="main-content" role="main"
        class="flex-1 w-full max-w-screen-2xl mx-auto px-3 md:px-6 py-4 md:py-6 animate-fade-in">
        <?php if (!empty($flash_success)): ?>
            <div class="flash-banner flash-success" role="alert" onclick="this.remove()">
                <i class="fas fa-check-circle"></i>
                <span>
                    <?= htmlspecialchars((string) $flash_success, ENT_QUOTES, 'UTF-8') ?>
                </span>
                <button class="rbs7-366e69a0" type="button" onclick="this.parentElement.remove()"
                   ><i
                        class="fas fa-times"></i></button>
            </div>
        <?php endif; ?>
        <?php if (!empty($flash_error)): ?>
            <div class="flash-banner flash-error" role="alert" onclick="this.remove()">
                <i class="fas fa-exclamation-circle"></i>
                <span>
                    <?= htmlspecialchars((string) $flash_error, ENT_QUOTES, 'UTF-8') ?>
                </span>
                <button class="rbs7-366e69a0" type="button" onclick="this.parentElement.remove()"
                   ><i
                        class="fas fa-times"></i></button>
            </div>
        <?php endif; ?>

        <!-- ═══ Sidebar + Content (partials/sidebar.php) ═══ -->
        <rax:include template="partials/sidebar" />

        <!-- Ad: Below Content -->
        <?php if (isset($renderAd) && is_callable($renderAd)): ?>
            <?php $__adBelow = $renderAd('ad_below_content'); ?>
            <?php if ($__adBelow !== ''): ?>
                <div class="mt-4">
                    <?= $__adBelow ?>
                </div>
            <?php endif; ?>
        <?php endif; ?>
    </main>

    <!-- ═══ Hook: after_content ═══ -->
    <rax:yield name="after_content" />
    <rax:hook name="content_wrapper_bottom" />

    <!-- ═══ Ad: Footer ═══ -->
    <?php if (isset($renderAd) && is_callable($renderAd)): ?>
        <?php $__adFooter = $renderAd('ad_footer'); ?>
        <?php if ($__adFooter !== ''): ?>
            <div class="w-full max-w-screen-2xl mx-auto px-6 pb-4">
                <?= $__adFooter ?>
            </div>
        <?php endif; ?>
    <?php endif; ?>

    <!-- ═══ Hook: before_footer ═══ -->
    <rax:yield name="before_footer" />

    <!-- ═══ Footer (partials/footer.php) ═══ -->
    <rax:include template="partials/footer" />

    <!-- ═══ Hook: after_footer ═══ -->
    <rax:yield name="after_footer" />

    <!-- ═══ Scripts & Modals (partials/scripts.php) ═══ -->
    <rax:include template="partials/scripts" />

    <rax:hook name="page_container_bottom" />
</body>

</html>