<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin.dash_title'); $adminPage = 'dashboard'; </rax:php>

<!-- License Status Banner -->
<rax:if is="isset($licenseInfo)">
    <rax:if is="!($licenseInfo['has_license'] ?? false)">
        <div
            class="mb-4 p-3 rounded-xl border border-[var(--color-warning)]/30 bg-[var(--color-warning)]/5 flex items-center gap-3">
            <div class="w-8 h-8 rounded-lg bg-[var(--color-warning)]/15 flex items-center justify-center shrink-0">
                <i class="fas fa-exclamation-triangle text-sm text-[var(--color-warning)]"></i>
            </div>
            <div class="flex-1 min-w-0">
                <p class="text-sm font-medium"><?= $p('admin_license_no_license') ?></p>
                <p class="text-xs text-dim mt-0.5"><?= $p('admin_license_no_license_desc') ?></p>
            </div>
            <a href="/admin/license"
                class="px-3 py-1.5 text-xs font-medium rounded-lg bg-[var(--color-warning)] text-black hover:opacity-90 transition-opacity shrink-0"><?= $p('admin_license_activate') ?></a>
        </div>
    </rax:if>
    <rax:if is="($licenseInfo['status'] ?? '') === 'degraded'">
        <div
            class="mb-4 p-3 rounded-xl border border-[var(--color-danger)]/30 bg-[var(--color-danger)]/5 flex items-center gap-3">
            <div class="w-8 h-8 rounded-lg bg-[var(--color-danger)]/15 flex items-center justify-center shrink-0">
                <i class="fas fa-shield-halved text-sm text-[var(--color-danger)]"></i>
            </div>
            <div class="flex-1 min-w-0">
                <p class="text-sm font-medium text-[var(--color-danger)]"><?= $p('admin_license_degraded') ?></p>
                <p class="text-xs text-dim mt-0.5"><?= $p('admin_license_degraded_desc') ?></p>
            </div>
            <a href="/admin/license"
                class="px-3 py-1.5 text-xs font-medium rounded-lg bg-[var(--color-danger)] text-white hover:opacity-90 transition-opacity shrink-0"><?= $p('admin_license_revalidate') ?></a>
        </div>
    </rax:if>
</rax:if>

<!-- Update Available Banner -->
<rax:if is="isset($updateInfo) && ($updateInfo['available'] ?? false)">
    <div
        class="mb-4 p-3 rounded-xl border border-[var(--color-primary-500)]/30 bg-[var(--color-primary-500)]/5 flex items-center gap-3">
        <div class="w-8 h-8 rounded-lg bg-[var(--color-primary-500)]/15 flex items-center justify-center shrink-0">
            <i class="fas fa-arrow-up-from-bracket text-sm text-[var(--color-primary-400)]"></i>
        </div>
        <div class="flex-1 min-w-0">
            <p class="text-sm font-medium"><?= $p('admin_update_available') ?> <span
                    class="text-[var(--color-primary-400)] font-bold"><?= $e($updateInfo['latest_version'] ?? '') ?></span>
            </p>
            <p class="text-xs text-dim mt-0.5"><?= $p('admin_update_current_version') ?>:
                <?= $e($updateInfo['current_version'] ?? '') ?>
            </p>
        </div>
        <a href="/admin/changelog"
            class="px-3 py-1.5 text-xs font-medium rounded-lg bg-[var(--color-primary-500)] text-white hover:opacity-90 transition-opacity shrink-0"><?= $p('admin_update_view_details') ?></a>
    </div>
</rax:if>

<!-- Onboarding Checklist -->
<?php
$onboardingItems = [
    ['key' => 'license', 'icon' => 'fa-key', 'phrase' => 'admin_onboarding_activate_license', 'done' => ($licenseInfo['has_license'] ?? false), 'link' => '/admin/license'],
    ['key' => 'categories', 'icon' => 'fa-folder', 'phrase' => 'admin_onboarding_create_category', 'done' => (($stats['total_forums'] ?? 0) > 0), 'link' => '/admin/nodes'],
    ['key' => 'threads', 'icon' => 'fa-comment', 'phrase' => 'admin_onboarding_first_thread', 'done' => (($stats['total_threads'] ?? 0) > 0), 'link' => '/'],
    ['key' => 'addon', 'icon' => 'fa-cube', 'phrase' => 'admin_onboarding_first_addon', 'done' => (($stats['total_addons'] ?? 0) > 0), 'link' => '/admin/marketplace'],
    ['key' => 'branding', 'icon' => 'fa-palette', 'phrase' => 'admin_onboarding_customize_brand', 'done' => (($stats['has_custom_style'] ?? false)), 'link' => '/admin/styles'],
];
$onboardingDone = count(array_filter($onboardingItems, fn($i) => $i['done']));
$onboardingTotal = count($onboardingItems);
$onboardingPct = $onboardingTotal > 0 ? (int) (($onboardingDone / $onboardingTotal) * 100) : 0;
?>
<rax:if is="$onboardingPct < 100">
    <div class="mb-6 p-4 rounded-xl border border-[var(--color-border-dark)] bg-[var(--color-dark-surface)]">
        <div class="flex items-center justify-between mb-3">
            <h3 class="text-sm font-bold"><i class="fas fa-rocket mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_onboarding_title') ?></h3>
            <span class="text-xs text-dim"><?= $onboardingDone ?>/<?= $onboardingTotal ?></span>
        </div>
        <!-- Progress bar -->
        <div class="w-full h-1.5 rounded-full bg-[var(--color-dark-hover)] mb-3">
            <div class="h-full rounded-full bg-[var(--color-primary-500)] transition-all"
                style="width: <?= $onboardingPct ?>%"></div>
        </div>
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-2">
            <?php foreach ($onboardingItems as $oi): ?>
                <a href="<?= $oi['link'] ?>"
                    class="flex items-center gap-2 px-3 py-2 rounded-lg text-xs <?= $oi['done'] ? 'text-dim line-through' : 'hover:bg-[var(--color-dark-hover)]' ?> transition-colors">
                    <i
                        class="fas <?= $oi['done'] ? 'fa-check-circle text-[var(--color-success)]' : $oi['icon'] . ' text-dim' ?>"></i>
                    <?= $p($oi['phrase']) ?>
                </a>
            <?php endforeach; ?>
        </div>
    </div>
</rax:if>

<!-- Stats Grid -->
<div class="grid grid-cols-2 lg:grid-cols-3 xl:grid-cols-6 gap-3 mb-6">
    <div
        class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 hover:border-[var(--color-primary-500)] transition-all hover:-translate-y-0.5 hover:shadow-lg">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-[var(--color-primary-500)]/15 flex items-center justify-center">
                <i class="fas fa-users text-sm text-[var(--color-primary-400)]"></i>
            </div>
            <div>
                <div class="text-lg font-bold"><?= number_format($stats['total_users'] ?? 0) ?></div>
                <div class="text-[0.65rem] text-dim"><?= $p('admin.dash_total_users') ?></div>
            </div>
        </div>
    </div>
    <div
        class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 hover:border-[var(--color-accent-400)] transition-all hover:-translate-y-0.5 hover:shadow-lg">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-[var(--color-accent-500)]/15 flex items-center justify-center">
                <i class="fas fa-comment-dots text-sm text-[var(--color-accent-400)]"></i>
            </div>
            <div>
                <div class="text-lg font-bold"><?= number_format($stats['total_threads'] ?? 0) ?></div>
                <div class="text-[0.65rem] text-dim"><?= $p('admin.dash_total_threads') ?></div>
            </div>
        </div>
    </div>
    <div
        class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 hover:border-[var(--color-info)] transition-all hover:-translate-y-0.5 hover:shadow-lg">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-[var(--color-info)]/15 flex items-center justify-center">
                <i class="fas fa-message text-sm text-[var(--color-info)]"></i>
            </div>
            <div>
                <div class="text-lg font-bold"><?= number_format($stats['total_posts'] ?? 0) ?></div>
                <div class="text-[0.65rem] text-dim"><?= $p('admin.dash_total_posts') ?></div>
            </div>
        </div>
    </div>
    <div
        class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 hover:border-[var(--color-success)] transition-all hover:-translate-y-0.5 hover:shadow-lg">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-[var(--color-success)]/15 flex items-center justify-center">
                <i class="fas fa-circle text-[0.4rem] text-[var(--color-success)]"></i>
            </div>
            <div>
                <div class="text-lg font-bold"><?= $stats['online'] ?? 0 ?></div>
                <div class="text-[0.65rem] text-dim"><?= $p('admin.dash_online') ?></div>
            </div>
        </div>
    </div>
    <div
        class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 hover:border-[var(--color-warning)] transition-all hover:-translate-y-0.5 hover:shadow-lg">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-[var(--color-warning)]/15 flex items-center justify-center">
                <i class="fas fa-flag text-sm text-[var(--color-warning)]"></i>
            </div>
            <div>
                <div class="text-lg font-bold"><?= $stats['reports'] ?? 0 ?></div>
                <div class="text-[0.65rem] text-dim"><?= $p('admin.dash_reports') ?></div>
            </div>
        </div>
    </div>
    <div
        class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 hover:border-[var(--color-danger)] transition-all hover:-translate-y-0.5 hover:shadow-lg">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-[var(--color-danger)]/15 flex items-center justify-center">
                <i class="fas fa-ban text-sm text-[var(--color-danger)]"></i>
            </div>
            <div>
                <div class="text-lg font-bold"><?= $stats['banned'] ?? 0 ?></div>
                <div class="text-[0.65rem] text-dim"><?= $p('admin.dash_banned') ?></div>
            </div>
        </div>
    </div>
</div>

<!-- Marketplace Summary -->
<rax:if is="isset($marketplaceSummary) && $marketplaceSummary">
    <div class="mb-6 bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center justify-between mb-3">
            <h3 class="font-bold text-sm"><?= $p('admin_marketplace_dashboard_title') ?></h3>
            <a href="/admin/marketplace"
                class="text-xs text-[var(--color-primary-400)] hover:underline"><?= $p('admin_marketplace_view_all') ?></a>
        </div>
        <div class="grid grid-cols-3 gap-4">
            <div class="text-center">
                <div class="text-lg font-bold"><?= (int) ($marketplaceSummary['installed_addons'] ?? 0) ?></div>
                <div class="text-[0.65rem] text-dim"><?= $p('admin_marketplace_addons') ?></div>
            </div>
            <div class="text-center">
                <div class="text-lg font-bold"><?= (int) ($marketplaceSummary['entitlements'] ?? 0) ?></div>
                <div class="text-[0.65rem] text-dim"><?= $p('admin_license_entitlements') ?></div>
            </div>
            <div class="text-center">
                <div
                    class="text-lg font-bold <?= ($marketplaceSummary['updates_available'] ?? 0) > 0 ? 'text-[var(--color-primary-400)]' : '' ?>">
                    <?= (int) ($marketplaceSummary['updates_available'] ?? 0) ?>
                </div>
                <div class="text-[0.65rem] text-dim"><?= $p('admin_marketplace_update_available') ?></div>
            </div>
        </div>
    </div>
</rax:if>

<!-- Two-Column Tables -->
<div class="grid grid-cols-1 xl:grid-cols-2 gap-4">
    <!-- Recent Users -->
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <div class="flex items-center justify-between px-4 py-3 border-b border-[var(--color-border-dark)]">
            <h3 class="font-bold text-sm"><?= $p('admin.dash_recent_users') ?></h3>
            <a href="/admin/users"
                class="text-xs text-[var(--color-primary-400)] hover:underline"><?= $p('admin.dash_all') ?></a>
        </div>
        <div class="divide-y divide-[var(--color-border-dark)]">
            <rax:if is="isset($recentUsers) && count($recentUsers) > 0">
                <rax:foreach loop="$recentUsers as $u">
                    <div class="flex items-center gap-3 px-4 py-2.5 hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                        <?= $__callMacro('partials/user_identity::user_avatar', [
                            'username' => $u['username'] ?? '?',
                            'userId' => (string) ($u['id'] ?? 0),
                            'avatarUrl' => $u['avatar_url'] ?? '',
                            'size' => 'sm',
                        ], '') ?>
                        <div class="flex-1 min-w-0">
                            <p class="text-sm font-medium truncate"><?= $e($u['username'] ?? '') ?></p>
                            <p class="text-[0.6rem] text-dim"><?= $e($u['email'] ?? '') ?></p>
                        </div>
                        <span class="text-[0.6rem] text-dim"><?= $e($u['register_date'] ?? '') ?></span>
                    </div>
                </rax:foreach>
                <rax:else />
                <div class="py-4 text-center text-xs text-dim"><?= $p('admin.dash_no_users') ?></div>
            </rax:if>
        </div>
    </div>

    <!-- Recent Activity -->
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <div class="flex items-center justify-between px-4 py-3 border-b border-[var(--color-border-dark)]">
            <h3 class="font-bold text-sm"><?= $p('admin.dash_recent_activity') ?></h3>
            <a href="/admin/logs"
                class="text-xs text-[var(--color-primary-400)] hover:underline"><?= $p('admin.dash_logs') ?></a>
        </div>
        <div class="divide-y divide-[var(--color-border-dark)]">
            <rax:if is="isset($recentLogs) && count($recentLogs) > 0">
                <rax:foreach loop="$recentLogs as $log">
                    <div class="flex items-center gap-3 px-4 py-2.5">
                        <div
                            class="w-2 h-2 rounded-full shrink-0 <?= str_contains((string) ($log['action'] ?? ''), 'ban') ? 'bg-[var(--color-danger)]' : 'bg-[var(--color-success)]' ?>">
                        </div>
                        <p class="text-xs truncate flex-1">
                            <?= $e(($log['username'] ?? 'System') . ' • ' . ($log['action'] ?? 'action')) ?>
                        </p>
                        <span class="text-[0.6rem] text-dim shrink-0"><?= $e($log['created_at'] ?? '') ?></span>
                    </div>
                </rax:foreach>
                <rax:else />
                <div class="py-4 text-center text-xs text-dim"><?= $p('admin.dash_no_activity') ?></div>
            </rax:if>
        </div>
    </div>
</div>