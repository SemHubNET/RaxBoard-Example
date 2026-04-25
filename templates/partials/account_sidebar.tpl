<?php
/**
 * Account Sidebar — Shared navigation for all account pages.
 * Pass $activePage = 'profile' | 'settings' | 'notifications' | 'security' | 'privacy' | 'blocked' | 'upgrades'
 */
$activePage = $activePage ?? '';
$sidebarItems = [
    ['url' => '/account/profile',     'key' => 'profile',       'icon' => 'fas fa-user',         'label' => $p('settings_profile')],
    ['url' => '/account/settings',    'key' => 'settings',      'icon' => 'fas fa-sliders-h',    'label' => $p('settings_preferences')],
    ['url' => '/account/notification-preferences', 'key' => 'notifications', 'icon' => 'fas fa-bell', 'label' => $p('settings_notifications')],
    ['url' => '/account/security',    'key' => 'security',      'icon' => 'fas fa-shield-alt',   'label' => $p('settings_security')],
    ['url' => '/account/privacy',     'key' => 'privacy',       'icon' => 'fas fa-lock',         'label' => $p('settings_privacy')],
    ['url' => '/account/blocked-users','key' => 'blocked',      'icon' => 'fas fa-ban',          'label' => $p('settings_blocked_users')],
    ['url' => '/account/upgrades',    'key' => 'upgrades',      'icon' => 'fas fa-gem',          'label' => $p('settings_upgrades')],
];
?>
<aside class="shrink-0 hidden lg:block rbs7-058cdc4e">
    <div class="rounded-xl overflow-hidden sticky rbs7-ea0713c0">
        <div class="px-5 py-4 rbs7-14fd1348">
            <h2 class="font-semibold text-sm flex items-center gap-2 rbs7-7bb0102d">
                <i class="fas fa-cog rbs7-287993c1"></i>
                <?= $p('settings_title') ?>
            </h2>
        </div>
        <nav class="p-2">
            <?php foreach ($sidebarItems as $item): ?>
                <a href="<?= $item['url'] ?>"
                    class="flex items-center gap-3 px-4 py-3 rounded-lg text-sm no-underline transition-all"
                    style="<?= $activePage === $item['key']
                        ? 'background: linear-gradient(135deg, color-mix(in srgb, var(--primary) 12%, transparent), color-mix(in srgb, var(--primary) 6%, transparent)); color: var(--primary); font-weight: 600;'
                        : 'color: var(--muted-foreground);' ?>"
                    <?php if ($activePage !== $item['key']): ?>
                        onmouseover="this.style.background='var(--muted)';this.style.color='var(--foreground)'"
                        onmouseout="this.style.background='transparent';this.style.color='var(--muted-foreground)'"
                    <?php endif; ?>>
                    <i class="<?= $item['icon'] ?> rbs7-fa301abc"></i>
                    <span><?= $item['label'] ?></span>
                    <?php if ($activePage === $item['key']): ?>
                        <span class="ml-auto w-1.5 h-1.5 rounded-full rbs7-a40d2afc"></span>
                    <?php endif; ?>
                </a>
            <?php endforeach; ?>
            <rax:hook name="account_sidebar_end" />
        </nav>
    </div>
</aside>