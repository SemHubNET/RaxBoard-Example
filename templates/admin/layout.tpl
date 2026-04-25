<!DOCTYPE html>
<html lang="en" data-theme="dark" data-admin>
<script>
    !function () { var t = localStorage.getItem('admin-theme'); if (t) document.documentElement.setAttribute('data-theme', t) }();
    // Eager inline definitions so onclick handlers in markup always resolve,
    // even before the body-end script block runs.
    window.toggleAdminTheme = window.toggleAdminTheme || function () {
        var html = document.documentElement;
        var next = html.getAttribute('data-theme') === 'light' ? 'dark' : 'light';
        html.setAttribute('data-theme', next);
        try { localStorage.setItem('admin-theme', next); } catch (e) {}
    };
    window.switchOptGroup = window.switchOptGroup || function () { /* stub — real impl registered after options script runs */ };
</script>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= $e($pageTitle ?? 'Admin') ?> — RaxBoard Admin</title>
    <link rel="icon" type="image/svg+xml" href="/assets/brand/favicon.svg">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&family=Space+Grotesk:wght@500;600;700&family=JetBrains+Mono:wght@400;500;600&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="/css/banner.css">
    <rax:vite entries="'resources/js/app.js'" />
    <link rel="stylesheet" href="/assets/admin/admin-brand.css">
    <style>
        /* Layout structure — theming handled by admin.css */
        .admin-content {
            margin-left: 260px;
            min-height: 100vh;
        }

        .admin-header {
            position: sticky;
            top: 0;
            z-index: 50;
            padding: 0.85rem 1.5rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            transition: background 300ms ease, border-color 300ms ease;
        }

        @media (max-width: 768px) {
            .admin-content {
                margin-left: 0;
            }
        }

        /* Theme toggle */
        .theme-toggle-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 34px;
            height: 34px;
            border-radius: var(--radius-sm);
            border: none;
            background: transparent;
            cursor: pointer;
            transition: all 200ms ease;
            font-size: 0.875rem;
        }

        .theme-toggle-btn .fa-sun {
            display: none;
        }

        .theme-toggle-btn .fa-moon {
            display: inline;
        }

        [data-theme="light"] .theme-toggle-btn .fa-sun {
            display: inline;
        }

        [data-theme="light"] .theme-toggle-btn .fa-moon {
            display: none;
        }

        /* ─── Premium Toggle Switch ─── */
        .toggle-switch {
            position: relative;
            display: inline-flex;
            align-items: center;
            gap: 0.625rem;
            cursor: pointer;
            user-select: none;
        }

        .toggle-switch input {
            position: absolute;
            opacity: 0;
            width: 0;
            height: 0;
        }

        .toggle-track {
            position: relative;
            width: 44px;
            height: 24px;
            border-radius: 12px;
            background: var(--color-dark-elevated, #2a2d3a);
            border: 1.5px solid var(--color-border-dark, rgba(255, 255, 255, 0.08));
            transition: background .25s ease, border-color .25s ease, box-shadow .25s ease;
            flex-shrink: 0;
        }

        .toggle-track::after {
            content: '';
            position: absolute;
            top: 2px;
            left: 2px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            background: #9ca3af;
            box-shadow: 0 1px 3px rgba(0, 0, 0, .3);
            transition: transform .25s cubic-bezier(.4, .0, .2, 1), background .25s ease, box-shadow .25s ease;
        }

        .toggle-switch input:checked+.toggle-track {
            background: var(--color-primary-500);
            border-color: var(--color-primary-400);
            box-shadow: 0 0 12px rgba(255, 87, 34, .35);
        }

        .toggle-switch input:checked+.toggle-track::after {
            transform: translateX(20px);
            background: #fff;
            box-shadow: 0 1px 4px rgba(0, 0, 0, .25);
        }

        .toggle-switch input:focus-visible+.toggle-track {
            outline: 2px solid var(--color-primary-400);
            outline-offset: 2px;
        }

        .toggle-switch:hover .toggle-track {
            border-color: var(--color-primary-400);
        }

        .toggle-label {
            font-size: 0.8125rem;
            color: var(--color-text-dim, #8b92a5);
            transition: color .2s ease;
        }

        .toggle-switch input:checked~.toggle-label {
            color: var(--color-text, #e2e4ea);
        }

        [data-theme="light"] .toggle-track {
            background: #e5e7eb;
            border-color: #d1d5db;
        }

        [data-theme="light"] .toggle-track::after {
            background: #fff;
            box-shadow: 0 1px 3px rgba(0, 0, 0, .15);
        }

        [data-theme="light"] .toggle-switch input:checked+.toggle-track {
            box-shadow: 0 0 10px rgba(255, 87, 34, .25);
        }

        /* ── Sidebar Logo Theme Toggle ── */
        .sidebar-logo {
            transition: opacity 200ms ease;
        }

        .sidebar-logo-dark {
            display: block !important;
        }

        .sidebar-logo-light {
            display: none !important;
        }

        [data-theme="light"] .sidebar-logo-dark {
            display: none !important;
        }

        [data-theme="light"] .sidebar-logo-light {
            display: block !important;
        }

        .sidebar-brand a {
            text-decoration: none;
        }
    </style>
</head>

<body class="min-h-screen" x-data="{ sidebarOpen: false }">
    <?php
    $adminUserName = 'Admin';
    $adminAvatarUrl = null;
    $adminUserId = 0;
    // First try $adminUser (passed by controller), then fall back to $currentUser (global)
    $__au = $adminUser ?? $currentUser ?? null;
    if (isset($__au)) {
        if (is_array($__au)) {
            $adminUserName = (string) ($__au['username'] ?? $adminUserName);
            $adminAvatarUrl = $__au['avatar_url'] ?? null;
            $adminUserId = (int) ($__au['id'] ?? 0);
        } elseif (is_object($__au)) {
            $adminUserName = (string) ($__au->username ?? $adminUserName);
            $adminAvatarUrl = $__au->avatarUrl ?? null;
            $adminUserId = (int) ($__au->id ?? 0);
        }
    }
    $p = function (string $key) use ($__phraseService) {
        return isset($__phraseService) ? $__phraseService->phrase($key) : $key;
    };
    ?>

    <!-- Sidebar -->
    <aside class="admin-sidebar" :class="sidebarOpen && 'open'">
        <!-- Brand -->
        <div class="sidebar-brand">
            <a class="rbs7-2ecb987b" href="/admin">
                <svg class="rb-mark" width="28" height="28" viewBox="0 0 88 88" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="RaxBoard">
                    <rect class="rbs7-34cc8f70" x="2" y="2" width="84" height="84" rx="18" ry="18" fill="none" stroke="currentColor" stroke-width="3"/>
                    <path d="M 44 62 C 34 58, 30 50, 34 40 C 36 36, 40 34, 44 30 C 48 34, 52 36, 54 40 C 58 50, 54 58, 44 62 Z" fill="#ff5722"/>
                    <path d="M 44 56 C 40 54, 38 50, 40 44 C 42 42, 43 40, 44 38 C 45 40, 46 42, 48 44 C 50 50, 48 54, 44 56 Z" fill="#ffd4b0" opacity="0.7"/>
                    <rect class="rbs7-34cc8f70" x="22" y="20" width="7" height="48" rx="2" fill="currentColor"/>
                    <rect class="rbs7-34cc8f70" x="22" y="20" width="32" height="7" rx="2" fill="currentColor"/>
                    <path class="rbs7-34cc8f70" d="M 40 47 L 58 68 L 52 68 L 34 47 Z" fill="currentColor"/>
                </svg>
                <span class="rb-brand-text">
                    <span class="rb-wordmark">RaxBoard</span>
                    <span class="rb-brand-meta">// admin</span>
                </span>
            </a>
        </div>

        <!-- Nav -->
        <nav class="sidebar-nav">
            <!-- GENERAL -->
            <div class="sidebar-section"><?= $p('admin.sidebar_general') ?></div>
            <a href="/admin" class="sidebar-link <?= ($adminPage ?? '') === 'dashboard' ? 'active' : '' ?>">
                <i class="fas fa-chart-pie"></i> <?= $p('admin.sidebar_dashboard') ?>
            </a>

            <!-- USERS & COMMUNITY -->
            <div class="sidebar-section mt-2"><?= $p('admin.sidebar_community') ?></div>
            <a href="/admin/users" class="sidebar-link <?= ($adminPage ?? '') === 'users' ? 'active' : '' ?>">
                <i class="fas fa-users"></i> <?= $p('admin.sidebar_users') ?>
            </a>
            <a href="/admin/user-groups"
                class="sidebar-link <?= ($adminPage ?? '') === 'user-groups' ? 'active' : '' ?>">
                <i class="fas fa-layer-group"></i> <?= $p('admin.sidebar_user_groups') ?? 'User Groups' ?>
            </a>
            <a href="/admin/user-group-promotions"
                class="sidebar-link <?= ($adminPage ?? '') === 'user-group-promotions' ? 'active' : '' ?>">
                <i class="fas fa-arrow-up-right-dots"></i> <?= $p('admin.sidebar_promotions') ?? 'Promotions' ?>
            </a>
            <a href="/admin/bans" class="sidebar-link <?= ($adminPage ?? '') === 'bans' ? 'active' : '' ?>">
                <i class="fas fa-ban"></i> <?= $p('admin.sidebar_bans') ?>
            </a>
            <a href="/admin/warnings" class="sidebar-link <?= ($adminPage ?? '') === 'warnings' ? 'active' : '' ?>">
                <i class="fas fa-triangle-exclamation"></i> <?= $p('admin.sidebar_warnings') ?>
            </a>
            <a href="/admin/spam" class="sidebar-link <?= ($adminPage ?? '') === 'spam' ? 'active' : '' ?>">
                <i class="fas fa-shield-virus"></i> <?= $p('admin.sidebar_spam') ?>
            </a>
            <a href="/admin/trophies" class="sidebar-link <?= ($adminPage ?? '') === 'trophies' ? 'active' : '' ?>">
                <i class="fas fa-trophy"></i> <?= $p('admin.sidebar_trophies') ?>
            </a>

            <!-- CONTENT STRUCTURE -->
            <div class="sidebar-section mt-2"><?= $p('admin.sidebar_content') ?></div>
            <a href="/admin/nodes" class="sidebar-link <?= ($adminPage ?? '') === 'nodes' ? 'active' : '' ?>">
                <i class="fas fa-sitemap"></i> <?= $p('admin.sidebar_nodes') ?? 'Nodes' ?>
            </a>
            <a href="/admin/thread-prefixes"
                class="sidebar-link <?= ($adminPage ?? '') === 'thread-prefixes' ? 'active' : '' ?>">
                <i class="fas fa-tags"></i> <?= $p('admin.sidebar_thread_prefixes') ?>
            </a>
            <a href="/admin/custom-fields"
                class="sidebar-link <?= ($adminPage ?? '') === 'custom_fields' ? 'active' : '' ?>">
                <i class="fas fa-rectangle-list"></i> <?= $p('admin.sidebar_custom_fields') ?>
            </a>
            <a href="/admin/bb-codes" class="sidebar-link <?= ($adminPage ?? '') === 'bbcodes' ? 'active' : '' ?>">
                <i class="fas fa-code"></i> <?= $p('admin.sidebar_bbcodes') ?>
            </a>
            <a href="/admin/media-sites"
                class="sidebar-link <?= ($adminPage ?? '') === 'media-sites' ? 'active' : '' ?>">
                <i class="fas fa-film"></i> <?= $p('admin.sidebar_media_sites') ?>
            </a>
            <a href="/admin/smilies" class="sidebar-link <?= ($adminPage ?? '') === 'smilies' ? 'active' : '' ?>">
                <i class="fas fa-face-smile"></i> <?= $p('admin.sidebar_smilies') ?>
            </a>
            <a href="/admin/reactions" class="sidebar-link <?= ($adminPage ?? '') === 'reactions' ? 'active' : '' ?>">
                <i class="fas fa-smile-beam"></i> <?= $p('admin.sidebar_reactions') ?>
            </a>
            <a href="/admin/help-pages" class="sidebar-link <?= ($adminPage ?? '') === 'help-pages' ? 'active' : '' ?>">
                <i class="fas fa-circle-question"></i> <?= $p('admin.sidebar_help_pages') ?>
            </a>
            <a href="/admin/tags" class="sidebar-link <?= ($adminPage ?? '') === 'tags' ? 'active' : '' ?>">
                <i class="fas fa-hashtag"></i> <?= $p('admin.sidebar_tags') ?>
            </a>

            <!-- MODERATION -->
            <div class="sidebar-section mt-2"><?= $p('admin.sidebar_moderation') ?></div>
            <a href="/admin/approval-queue"
                class="sidebar-link <?= ($adminPage ?? '') === 'approval-queue' ? 'active' : '' ?>">
                <i class="fas fa-clipboard-check"></i> <?= $p('admin.sidebar_approval_queue') ?? 'Approval Queue' ?>
            </a>
            <a href="/admin/reports" class="sidebar-link <?= ($adminPage ?? '') === 'reports' ? 'active' : '' ?>">
                <i class="fas fa-flag"></i> <?= $p('admin.sidebar_reports') ?>
            </a>

            <!-- COMMUNICATION -->
            <div class="sidebar-section mt-2"><?= $p('admin.sidebar_communication') ?></div>
            <a href="/admin/notices" class="sidebar-link <?= ($adminPage ?? '') === 'notices' ? 'active' : '' ?>">
                <i class="fas fa-bullhorn"></i> <?= $p('admin.sidebar_notices') ?>
            </a>
            <a href="/admin/contact-users"
                class="sidebar-link <?= ($adminPage ?? '') === 'contact-users' ? 'active' : '' ?>">
                <i class="fas fa-envelope-open-text"></i> <?= $p('admin.sidebar_contact_users') ?>
            </a>

            <!-- APPEARANCE -->
            <div class="sidebar-section mt-2"><?= $p('admin.sidebar_appearance') ?></div>
            <a href="/admin/styles" class="sidebar-link <?= ($adminPage ?? '') === 'styles' ? 'active' : '' ?>">
                <i class="fas fa-palette"></i> <?= $p('admin.style_title') ?>
            </a>
            <a href="/admin/customizer" class="sidebar-link <?= ($adminPage ?? '') === 'customizer' ? 'active' : '' ?>">
                <i class="fas fa-wand-magic-sparkles"></i> <?= $p('admin.sidebar_customizer') ?>
            </a>
            <a href="/admin/template-modifications"
                class="sidebar-link <?= ($adminPage ?? '') === 'template-modifications' ? 'active' : '' ?>">
                <i class="fas fa-puzzle-piece"></i> <?= $p('admin.sidebar_template_mods') ?>
            </a>
            <a href="/admin/widgets" class="sidebar-link <?= ($adminPage ?? '') === 'widgets' ? 'active' : '' ?>">
                <i class="fas fa-th-large"></i> <?= $p('admin.sidebar_widgets') ?>
            </a>
            <a href="/admin/advertisements"
                class="sidebar-link <?= ($adminPage ?? '') === 'advertisements' ? 'active' : '' ?>">
                <i class="fas fa-ad"></i> <?= $p('admin.sidebar_advertising') ?>
            </a>

            <!-- SYSTEM -->
            <div class="sidebar-section mt-2"><?= $p('admin.sidebar_system') ?></div>
            <a href="/admin/options" class="sidebar-link <?= ($adminPage ?? '') === 'options' ? 'active' : '' ?>">
                <i class="fas fa-gear"></i> <?= $p('admin.sidebar_options') ?>
            </a>
            <a href="/admin/languages" class="sidebar-link <?= ($adminPage ?? '') === 'languages' ? 'active' : '' ?>">
                <i class="fas fa-language"></i> <?= $p('admin.sidebar_languages') ?>
            </a>
            <a href="/admin/navigation" class="sidebar-link <?= ($adminPage ?? '') === 'navigation' ? 'active' : '' ?>">
                <i class="fas fa-bars"></i> <?= $p('admin.sidebar_navigation') ?>
            </a>
            <a href="/admin/route-filters"
                class="sidebar-link <?= ($adminPage ?? '') === 'route-filters' ? 'active' : '' ?>">
                <i class="fas fa-route"></i> <?= $p('admin.sidebar_route_filters') ?>
            </a>
            <a href="/admin/cron" class="sidebar-link <?= ($adminPage ?? '') === 'cron' ? 'active' : '' ?>">
                <i class="fas fa-clock"></i> <?= $p('admin.sidebar_cron') ?>
            </a>
            <a href="/admin/logs" class="sidebar-link <?= ($adminPage ?? '') === 'logs' ? 'active' : '' ?>">
                <i class="fas fa-list-check"></i> <?= $p('admin.sidebar_logs') ?>
            </a>
            <a href="/admin/tools/file-check"
                class="sidebar-link <?= ($adminPage ?? '') === 'file-check' ? 'active' : '' ?>">
                <i class="fas fa-shield-halved"></i> <?= $p('admin.sidebar_file_integrity') ?>
            </a>
            <a href="/admin/developer-tools/hooks"
                class="sidebar-link <?= ($adminPage ?? '') === 'developer-tools' ? 'active' : '' ?>">
                <i class="fas fa-wrench"></i> <?= $p('admin.sidebar_developer_tools') ?>
            </a>

            <!-- Commercial Hub Section -->
            <div class="sidebar-section mt-2"><?= $p('admin.sidebar_commercial') ?></div>
            <a href="/admin/license" class="sidebar-link <?= ($adminPage ?? '') === 'license' ? 'active' : '' ?>">
                <i class="fas fa-key"></i> <?= $p('admin.sidebar_license') ?>
            </a>
            <a href="/admin/marketplace"
                class="sidebar-link <?= ($adminPage ?? '') === 'marketplace' ? 'active' : '' ?>">
                <i class="fas fa-store"></i> <?= $p('admin.sidebar_marketplace') ?>
            </a>
            <a href="/admin/update" class="sidebar-link <?= ($adminPage ?? '') === 'updates' ? 'active' : '' ?>">
                <i class="fas fa-arrow-up-from-bracket"></i> <?= $p('admin.sidebar_updates') ?>
            </a>
            <a href="/admin/downloads" class="sidebar-link <?= ($adminPage ?? '') === 'downloads' ? 'active' : '' ?>">
                <i class="fas fa-clock-rotate-left"></i> <?= $p('admin.sidebar_downloads') ?>
            </a>
            <a href="/admin/compatibility"
                class="sidebar-link <?= ($adminPage ?? '') === 'compatibility' ? 'active' : '' ?>">
                <i class="fas fa-puzzle-piece"></i> <?= $p('admin.sidebar_compatibility') ?>
            </a>
            <a href="https://raxboard.com/support" target="_blank" class="sidebar-link">
                <i class="fas fa-headset"></i> <?= $p('admin.sidebar_support') ?>
            </a>
            <a href="/admin/addons" class="sidebar-link <?= ($adminPage ?? '') === 'addons' ? 'active' : '' ?>">
                <i class="fas fa-cube"></i> <?= $p('admin.sidebar_addons') ?>
            </a>
            <a href="/admin/import" class="sidebar-link <?= ($adminPage ?? '') === 'import' ? 'active' : '' ?>">
                <i class="fas fa-file-import"></i> <?= $p('admin.sidebar_import') ?>
            </a>

            <!-- ADDON NAVIGATION (from addon_admin_nav table + runtime hooks) -->
            <?php if (!empty($addonNavItems ?? [])): ?>
                <div class="sidebar-section mt-2"><?= $p('admin.sidebar_addons_section') ?></div>
                <?php foreach ($addonNavItems as $nav): ?>
                    <a href="<?= $e($nav['link'] ?? '#') ?>"
                        class="sidebar-link <?= ($adminPage ?? '') === ($nav['navigation_id'] ?? '') ? 'active' : '' ?>">
                        <i class="<?= $e($nav['icon'] ?? 'fas fa-puzzle-piece') ?>"></i>
                        <?= $e($nav['title_phrase'] ?? $nav['title'] ?? '') ?>
                    </a>
                <?php endforeach; ?>
            <?php endif; ?>

            <!-- Hook: addon-injected sidebar items -->
            <rax:hook name="admin_sidebar_end" />
        </nav>

        <!-- User Footer -->
        <div class="p-3 border-t rbs7-2b63d5bd">
            <div class="flex items-center gap-2">
                <?= $__callMacro('partials/user_identity::user_avatar', [
                    'username' => $adminUserName,
                    'userId' => (string) ($adminUserId ?? 0),
                    'avatarUrl' => $adminAvatarUrl ?? '',
                    'size' => 'sm',
                ], '') ?>
                <div class="flex-1 min-w-0">
                    <p class="text-xs font-semibold truncate"><?= $e($adminUserName) ?></p>
                    <p class="text-[0.6rem] text-dim"><?= $p('admin.sidebar_admin_role') ?></p>
                </div>
                <a href="/logout" class="btn btn-icon btn-ghost btn-sm" title="<?= $p('admin.sidebar_logout') ?>"><i
                        class="fas fa-right-from-bracket text-xs"></i></a>
            </div>
        </div>
    </aside>

    <!-- Main Content -->
    <div class="admin-content">
        <!-- Header -->
        <header class="admin-header">
            <div class="flex items-center gap-3">
                <button @click="sidebarOpen = !sidebarOpen" class="btn btn-icon btn-ghost md:hidden"><i
                        class="fas fa-bars"></i></button>
                <?php if (!empty($pageTitle)): ?>
                    <h1 class="text-sm font-bold"><?= $e($pageTitle) ?></h1>
                <?php endif; ?>
            </div>
            <div class="flex items-center gap-2">
                <button onclick="toggleAdminTheme()" class="theme-toggle-btn" title="<?= $p('admin_toggle_theme') ?>">
                    <i class="fas fa-sun"></i><i class="fas fa-moon"></i>
                </button>
                <a href="/" class="btn btn-sm btn-ghost" target="_blank"><i class="fas fa-up-right-from-square"></i>
                    <?= $p('admin.header_view_site') ?></a>
            </div>
        </header>

        <!-- Body -->
        <main class="p-6 animate-fade-in">
            {!! $content ?? '' !!}
        </main>

        <!-- Copyright Footer -->
        <footer class="px-6 py-4 text-center rbs7-363c6667"
           >
            <div class="flex items-center justify-between text-[0.7rem] rbs7-ea05fff7">
                <span>&copy; <?= date('Y') ?> <?= $e($options['board_title'] ?? 'RaxBoard') ?>.
                    <?= $p('copyright_all_rights_reserved') ?></span>
                <?php if (empty($options['copyright_removal']) || $options['copyright_removal'] !== '1'): ?>
                    <a href="<?= $e($options['branding_url'] ?? 'https://raxboard.com') ?>" target="_blank" rel="noopener"
                        class="no-underline transition-colors rbs7-ea05fff7"
                        onmouseover="this.style.color='var(--color-primary-400, #60a5fa)'"
                        onmouseout="this.style.color='var(--color-text-dim, #5a6178)'">
                        <?= $p('copyright_branding') ?>
                    </a>
                <?php endif; ?>
            </div>
        </footer>
    </div>

    <!-- Mobile overlay -->
    <div x-show="sidebarOpen" @click="sidebarOpen = false" class="fixed inset-0 bg-black/50 z-[99] md:hidden"
        x-transition.opacity x-cloak></div>

    <!-- raxConfirm / raxPrompt Modal -->
    <div class="rbs7-9b3b2ef3" id="raxConfirmOverlay"
       
        onclick="if(event.target===this)_raxConfirmNo()">
        <div class="rbs7-e0a1bac6"
           >
            <p class="rbs7-42b5de03" id="raxConfirmMsg"
               ></p>
            <div class="rbs7-c1c2739f">
                <button type="button" class="btn btn-sm btn-ghost"
                    onclick="_raxConfirmNo()"><?= $p('system_cancel') ?? 'Cancel' ?></button>
                <button type="button" class="btn btn-sm rbs7-3f85b4e0"
                   
                    onclick="_raxConfirmYes()"><?= $p('system_confirm') ?? 'Confirm' ?></button>
            </div>
        </div>
    </div>

    <div class="rbs7-9b3b2ef3" id="raxPromptOverlay"
       
        onclick="if(event.target===this)_raxPromptCancel()">
        <div class="rbs7-e0a1bac6"
           >
            <p class="rbs7-06a33cd8" id="raxPromptMsg"
               ></p>
            <input id="raxPromptInput" type="text" class="form-input rbs7-0f5a8252"
               >
            <div class="rbs7-c1c2739f">
                <button type="button" class="btn btn-sm btn-ghost"
                    onclick="_raxPromptCancel()"><?= $p('system_cancel') ?? 'Cancel' ?></button>
                <button type="button" class="btn btn-sm rbs7-2434b902"
                   
                    onclick="_raxPromptOk()"><?= $p('system_save') ?? 'OK' ?></button>
            </div>
        </div>
    </div>

    <script>
        window.toggleAdminTheme = function toggleAdminTheme() {
            var html = document.documentElement;
            var current = html.getAttribute('data-theme');
            var next = current === 'light' ? 'dark' : 'light';
            html.setAttribute('data-theme', next);
            localStorage.setItem('admin-theme', next);
        };

        /* ── raxConfirm ── */
        window.raxConfirm = function (message) {
            return new Promise(function (resolve) {
                var ov = document.getElementById('raxConfirmOverlay');
                document.getElementById('raxConfirmMsg').textContent = message;
                ov.style.display = 'flex';
                window._raxConfirmResolve = resolve;
            });
        };
        window._raxConfirmYes = function () {
            document.getElementById('raxConfirmOverlay').style.display = 'none';
            if (window._raxConfirmResolve) window._raxConfirmResolve(true);
        };
        window._raxConfirmNo = function () {
            document.getElementById('raxConfirmOverlay').style.display = 'none';
            if (window._raxConfirmResolve) window._raxConfirmResolve(false);
        };

        /* ── raxPrompt ── */
        window.raxPrompt = function (message, defaultVal) {
            return new Promise(function (resolve) {
                var ov = document.getElementById('raxPromptOverlay');
                document.getElementById('raxPromptMsg').textContent = message;
                var inp = document.getElementById('raxPromptInput');
                inp.value = defaultVal || '';
                ov.style.display = 'flex';
                setTimeout(function () { inp.focus(); }, 50);
                window._raxPromptResolve = resolve;
            });
        };
        window._raxPromptOk = function () {
            document.getElementById('raxPromptOverlay').style.display = 'none';
            if (window._raxPromptResolve) window._raxPromptResolve(document.getElementById('raxPromptInput').value);
        };
        window._raxPromptCancel = function () {
            document.getElementById('raxPromptOverlay').style.display = 'none';
            if (window._raxPromptResolve) window._raxPromptResolve(null);
        };
    </script>
</body>

</html>