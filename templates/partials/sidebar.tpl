<?php
$__currentPath = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH);
$__railActive  = function (string $path) use ($__currentPath): bool {
    if ($path === '/') return $__currentPath === '/';
    return str_starts_with($__currentPath, rtrim($path, '/'));
};

$__railItems = [
    [
        'href'  => '/',
        'label' => 'Home',
        'icon'  => '<path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/>',
    ],
    [
        'href'  => '/whats-new',
        'label' => 'Trending',
        'icon'  => '<polyline points="23 6 13.5 15.5 8.5 10.5 1 18"/><polyline points="17 6 23 6 23 12"/>',
    ],
    [
        'href'  => '/members',
        'label' => 'Members',
        'icon'  => '<path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>',
    ],
    [
        'href'  => '/bookmarks',
        'label' => 'Bookmarks',
        'icon'  => '<path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"/>',
    ],
];
?>

<!-- Left rail navigation -->
<aside class="rbt-rail" aria-label="Main navigation">

    <?php foreach ($__railItems as $__item): ?>
    <a href="<?= htmlspecialchars($__item['href']) ?>"
       class="rbt-rail-item<?= $__railActive($__item['href']) ? ' active' : '' ?>"
       aria-label="<?= htmlspecialchars($__item['label']) ?>">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><?= $__item['icon'] ?></svg>
        <span class="rbt-tip"><?= htmlspecialchars($__item['label']) ?></span>
    </a>
    <?php endforeach; ?>

    <div class="rbt-rail-divider" aria-hidden="true"></div>

    <!-- New thread -->
    <a href="/thread/create" class="rbt-rail-item<?= $__railActive('/thread/create') ? ' active' : '' ?>"
       aria-label="New thread">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
        <span class="rbt-tip">New thread</span>
    </a>

    <!-- Spacer pushes settings to bottom -->
    <div class="rbs7-da5cd676" aria-hidden="true"></div>

    <!-- Settings -->
    <a href="/account/settings" class="rbt-rail-item<?= $__railActive('/account/settings') ? ' active' : '' ?>"
       aria-label="Settings">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 2.83l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/></svg>
        <span class="rbt-tip">Settings</span>
    </a>

</aside>

<!-- Main content area -->
<div class="rbt-content">
    <rax:hook name="widget_zone_content_above" />

    <?php if (isset($renderWidgets) && is_callable($renderWidgets)): ?>
        <?php $__aboveContent = $renderWidgets('above_content'); ?>
        <?php if ($__aboveContent !== ''): ?>
            <div class="rbs7-9590f79e"><?= $__aboveContent ?></div>
        <?php endif; ?>
    <?php endif; ?>

    <?php echo $content ?? ''; ?>

    <?php if (isset($renderWidgets) && is_callable($renderWidgets)): ?>
        <?php $__belowContent = $renderWidgets('below_content'); ?>
        <?php if ($__belowContent !== ''): ?>
            <div class="rbs7-9dae1d00"><?= $__belowContent ?></div>
        <?php endif; ?>
    <?php endif; ?>

    <rax:hook name="widget_zone_content_below" />
</div>
