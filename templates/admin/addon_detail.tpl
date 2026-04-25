<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin_addon_detail') ?? 'Add-on Detail';
    $adminPage = 'addons';

    $title = htmlspecialchars($addon->title ?? 'Addon', ENT_QUOTES, 'UTF-8');
    $addonId = htmlspecialchars($addon->addonId ?? '', ENT_QUOTES, 'UTF-8');
    $state = $addon->state ?? 'unknown';
    $version = htmlspecialchars($addon->versionString ?? '?', ENT_QUOTES, 'UTF-8');
    $description = htmlspecialchars($addon->description ?? '', ENT_QUOTES, 'UTF-8');
    $dev = htmlspecialchars($addon->dev ?? '', ENT_QUOTES, 'UTF-8');
    $devUrl = htmlspecialchars($addon->devUrl ?? '', ENT_QUOTES, 'UTF-8');
    $icon = htmlspecialchars($addon->icon ?? 'fas fa-puzzle-piece', ENT_QUOTES, 'UTF-8');
    $stateClass = match ($state) {
    'enabled' => 'bg-emerald-500/15 text-emerald-400',
    'disabled' => 'bg-amber-500/15 text-amber-400',
    default => 'bg-red-500/15 text-red-400',
    };
    $spClass = htmlspecialchars($manifest['service_provider'] ?? '', ENT_QUOTES, 'UTF-8');
</rax:php>

<!-- Header -->
<div class="flex items-center justify-between mb-6">
    <div class="flex items-center gap-3">
        <a href="/admin/addons"
            class="w-8 h-8 rounded-lg bg-[var(--color-dark-hover)] flex items-center justify-center text-dim hover:text-white transition">
            <i class="fas fa-arrow-left text-sm"></i>
        </a>
        <div>
            <h1 class="text-xl font-bold flex items-center gap-2">
                <i class="<?= $icon ?> text-dim"></i>
                <?= $title ?>
                <span class="text-xs px-2 py-0.5 rounded-full <?= $stateClass ?>"><?= ucfirst($state) ?></span>
                <span class="text-xs px-2 py-0.5 rounded-full bg-blue-500/15 text-blue-400">v<?= $version ?></span>
            </h1>
            <?php if ($description): ?>
                <p class="text-sm text-dim mt-0.5"><?= $description ?></p>
            <?php endif; ?>
        </div>
    </div>
</div>

<!-- Boot Error Alert -->
<?php if ($bootError): ?>
    <div class="bg-[var(--color-danger)]/10 border border-[var(--color-danger)]/30 rounded-xl p-4 mb-6">
        <div class="flex items-center gap-2 mb-1">
            <i class="fas fa-exclamation-triangle text-[var(--color-danger)]"></i>
            <span class="font-medium text-[var(--color-danger)]"><?= $p('admin_addon_boot_failed') ?></span>
        </div>
        <pre
            class="text-xs text-dim mt-1 whitespace-pre-wrap"><?= htmlspecialchars($bootError, ENT_QUOTES, 'UTF-8') ?></pre>
    </div>
<?php endif; ?>

<!-- Dashboard Grid -->
<div class="grid grid-cols-1 lg:grid-cols-2 gap-4 mb-6">

    <!-- Overview -->
    <div class="bg-[var(--color-dark-card)] border border-[var(--color-dark-border)] rounded-xl">
        <div class="px-4 py-3 border-b border-[var(--color-dark-border)]">
            <h3 class="text-sm font-semibold">Overview</h3>
        </div>
        <div class="p-4">
            <table class="w-full text-sm">
                <tr class="border-b border-[var(--color-dark-border)]/50">
                    <td class="py-2 text-dim w-40">Addon ID</td>
                    <td class="py-2"><code
                            class="text-xs bg-[var(--color-dark-hover)] px-2 py-0.5 rounded"><?= $addonId ?></code></td>
                </tr>
                <tr class="border-b border-[var(--color-dark-border)]/50">
                    <td class="py-2 text-dim">Version</td>
                    <td class="py-2"><?= $version ?> (<?= (int) ($addon->versionId ?? 0) ?>)</td>
                </tr>
                <?php if ($dev): ?>
                    <tr class="border-b border-[var(--color-dark-border)]/50">
                        <td class="py-2 text-dim">Developer</td>
                        <td class="py-2">
                            <?= $devUrl ? "<a href=\"{$devUrl}\" target=\"_blank\" class=\"text-[var(--color-primary-400)] hover:underline\">{$dev}</a>" : $dev ?>
                        </td>
                    </tr>
                <?php endif; ?>
                <tr class="border-b border-[var(--color-dark-border)]/50">
                    <td class="py-2 text-dim"><?= $p('admin_addon_service_provider') ?></td>
                    <td class="py-2">
                        <?php if ($hasServiceProvider): ?>
                            <span class="text-xs px-2 py-0.5 rounded-full bg-emerald-500/15 text-emerald-400">
                                <i class="fas fa-check mr-1"></i><?= $spClass ?>
                            </span>
                        <?php else: ?>
                            <span class="text-xs text-dim"><?= $p('admin_addon_no_provider') ?></span>
                        <?php endif; ?>
                    </td>
                </tr>
                <tr>
                    <td class="py-2 text-dim"><?= $p('admin_addon_boot_status') ?></td>
                    <td class="py-2">
                        <?php if ($bootError): ?>
                            <span class="text-xs px-2 py-0.5 rounded-full bg-red-500/15 text-red-400">
                                <i class="fas fa-times mr-1"></i><?= $p('admin_addon_boot_failed') ?>
                            </span>
                        <?php elseif ($hasServiceProvider): ?>
                            <span class="text-xs px-2 py-0.5 rounded-full bg-emerald-500/15 text-emerald-400">
                                <i class="fas fa-check mr-1"></i><?= $p('admin_addon_boot_ok') ?>
                            </span>
                        <?php else: ?>
                            <span class="text-dim">—</span>
                        <?php endif; ?>
                    </td>
                </tr>
            </table>
        </div>
    </div>

    <!-- Resources -->
    <div class="bg-[var(--color-dark-card)] border border-[var(--color-dark-border)] rounded-xl">
        <div class="px-4 py-3 border-b border-[var(--color-dark-border)]">
            <h3 class="text-sm font-semibold">Resources</h3>
        </div>
        <div class="p-4">
            <table class="w-full text-sm">
                <tr class="border-b border-[var(--color-dark-border)]/50">
                    <td class="py-2"><i class="fas fa-code text-dim mr-2"></i> <?= $p('admin_addon_extensions') ?></td>
                    <td class="py-2 text-right"><span
                            class="text-xs px-2 py-0.5 rounded-full bg-[var(--color-dark-hover)]"><?= count($classExtensions) ?></span>
                    </td>
                </tr>
                <tr class="border-b border-[var(--color-dark-border)]/50">
                    <td class="py-2"><i class="fas fa-shield-alt text-dim mr-2"></i>
                        <?= $p('admin_addon_permissions') ?></td>
                    <td class="py-2 text-right"><span
                            class="text-xs px-2 py-0.5 rounded-full bg-[var(--color-dark-hover)]"><?= count($permissions) ?></span>
                    </td>
                </tr>
                <tr class="border-b border-[var(--color-dark-border)]/50">
                    <td class="py-2"><i class="fas fa-th-large text-dim mr-2"></i> <?= $p('admin_addon_widgets') ?></td>
                    <td class="py-2 text-right"><span
                            class="text-xs px-2 py-0.5 rounded-full bg-[var(--color-dark-hover)]"><?= count($widgets) ?></span>
                    </td>
                </tr>
                <tr class="border-b border-[var(--color-dark-border)]/50">
                    <td class="py-2"><i class="fas fa-bars text-dim mr-2"></i> <?= $p('admin_addon_nav_items') ?></td>
                    <td class="py-2 text-right"><span
                            class="text-xs px-2 py-0.5 rounded-full bg-[var(--color-dark-hover)]"><?= count($navItems) ?></span>
                    </td>
                </tr>
                <tr>
                    <td class="py-2"><i class="fas fa-clock text-dim mr-2"></i> <?= $p('admin_addon_cron_entries') ?>
                    </td>
                    <td class="py-2 text-right"><span
                            class="text-xs px-2 py-0.5 rounded-full bg-[var(--color-dark-hover)]"><?= count($cronEntries) ?></span>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</div>

<!-- Class Extensions -->
<?php if (!empty($classExtensions)): ?>
    <div class="bg-[var(--color-dark-card)] border border-[var(--color-dark-border)] rounded-xl mb-4">
        <div class="px-4 py-3 border-b border-[var(--color-dark-border)]">
            <h3 class="text-sm font-semibold"><i class="fas fa-code text-dim mr-1"></i> <?= $p('admin_addon_extensions') ?>
            </h3>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--color-dark-border)]">
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Base Class</th>
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Extension</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($classExtensions as $ext): ?>
                        <tr class="border-b border-[var(--color-dark-border)]/30">
                            <td class="px-4 py-2"><code
                                    class="text-xs"><?= htmlspecialchars($ext['base_class'] ?? '', ENT_QUOTES, 'UTF-8') ?></code>
                            </td>
                            <td class="px-4 py-2"><code
                                    class="text-xs"><?= htmlspecialchars($ext['extended_class'] ?? '', ENT_QUOTES, 'UTF-8') ?></code>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>
<?php endif; ?>

<!-- Permissions -->
<?php if (!empty($permissions)): ?>
    <div class="bg-[var(--color-dark-card)] border border-[var(--color-dark-border)] rounded-xl mb-4">
        <div class="px-4 py-3 border-b border-[var(--color-dark-border)]">
            <h3 class="text-sm font-semibold"><i class="fas fa-shield-alt text-dim mr-1"></i>
                <?= $p('admin_addon_permissions') ?></h3>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--color-dark-border)]">
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Permission ID</th>
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Group</th>
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Type</th>
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Default</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($permissions as $perm): ?>
                        <tr class="border-b border-[var(--color-dark-border)]/30">
                            <td class="px-4 py-2"><code
                                    class="text-xs"><?= htmlspecialchars($perm['permission_id'] ?? '', ENT_QUOTES, 'UTF-8') ?></code>
                            </td>
                            <td class="px-4 py-2 text-dim">
                                <?= htmlspecialchars($perm['permission_group_id'] ?? '', ENT_QUOTES, 'UTF-8') ?></td>
                            <td class="px-4 py-2"><span
                                    class="text-xs px-2 py-0.5 rounded-full bg-[var(--color-dark-hover)]"><?= htmlspecialchars($perm['permission_type'] ?? '', ENT_QUOTES, 'UTF-8') ?></span>
                            </td>
                            <td class="px-4 py-2 text-dim">
                                <?= htmlspecialchars($perm['default_value'] ?? '', ENT_QUOTES, 'UTF-8') ?></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>
<?php endif; ?>

<!-- Dependencies -->
<?php if (!empty($dependencies)): ?>
    <div class="bg-[var(--color-dark-card)] border border-[var(--color-dark-border)] rounded-xl mb-4">
        <div class="px-4 py-3 border-b border-[var(--color-dark-border)]">
            <h3 class="text-sm font-semibold"><i class="fas fa-link text-dim mr-1"></i> Dependencies</h3>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--color-dark-border)]">
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Required</th>
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Type</th>
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Min Version</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($dependencies as $dep): ?>
                        <tr class="border-b border-[var(--color-dark-border)]/30">
                            <td class="px-4 py-2"><code
                                    class="text-xs"><?= htmlspecialchars($dep->productLabel ?? $dep->requiredAddonId ?? '', ENT_QUOTES, 'UTF-8') ?></code>
                            </td>
                            <td class="px-4 py-2 text-dim">
                                <?= htmlspecialchars($dep->requiredType ?? '', ENT_QUOTES, 'UTF-8') ?></td>
                            <td class="px-4 py-2 text-dim"><?= htmlspecialchars($dep->minVersion ?? '*', ENT_QUOTES, 'UTF-8') ?>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>
<?php endif; ?>

<!-- Recent Logs -->
<?php if (!empty($logs)): ?>
    <div class="bg-[var(--color-dark-card)] border border-[var(--color-dark-border)] rounded-xl mb-4">
        <div class="px-4 py-3 border-b border-[var(--color-dark-border)]">
            <h3 class="text-sm font-semibold"><i class="fas fa-history text-dim mr-1"></i> Recent Logs</h3>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--color-dark-border)]">
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Action</th>
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Status</th>
                        <th class="px-4 py-2 text-left text-dim text-xs font-medium">Date</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($logs as $log): ?>
                        <tr class="border-b border-[var(--color-dark-border)]/30">
                            <td class="px-4 py-2"><?= htmlspecialchars($log->action ?? '', ENT_QUOTES, 'UTF-8') ?></td>
                            <td class="px-4 py-2">
                                <span
                                    class="text-xs px-2 py-0.5 rounded-full <?= ($log->status ?? '') === 'success' ? 'bg-emerald-500/15 text-emerald-400' : 'bg-red-500/15 text-red-400' ?>">
                                    <?= htmlspecialchars($log->status ?? '', ENT_QUOTES, 'UTF-8') ?>
                                </span>
                            </td>
                            <td class="px-4 py-2 text-dim"><?= htmlspecialchars($log->createdAt ?? '', ENT_QUOTES, 'UTF-8') ?>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>
<?php endif; ?>

<!-- Actions -->
<div class="flex items-center gap-2 mt-6">
    <?php if ($state === 'enabled'): ?>
        <form method="post" action="/admin/addons/<?= $addonId ?>/disable" class="inline">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '', ENT_QUOTES, 'UTF-8') ?>">
            <button type="submit"
                class="btn btn-sm bg-amber-500/15 text-amber-400 hover:bg-amber-500/25 px-3 py-1.5 rounded-lg text-xs">
                <i class="fas fa-pause mr-1"></i> Disable
            </button>
        </form>
    <?php elseif ($state === 'disabled'): ?>
        <form method="post" action="/admin/addons/<?= $addonId ?>/enable" class="inline">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '', ENT_QUOTES, 'UTF-8') ?>">
            <button type="submit"
                class="btn btn-sm bg-emerald-500/15 text-emerald-400 hover:bg-emerald-500/25 px-3 py-1.5 rounded-lg text-xs">
                <i class="fas fa-play mr-1"></i> Enable
            </button>
        </form>
    <?php endif; ?>

    <a href="/admin/addons/<?= $addonId ?>/logs"
        class="btn btn-sm bg-[var(--color-dark-hover)] text-dim hover:text-white px-3 py-1.5 rounded-lg text-xs transition">
        <i class="fas fa-history mr-1"></i> Setup Logs
    </a>
    <a href="/admin/addons/<?= $addonId ?>/uninstall"
        class="btn btn-sm bg-red-500/15 text-red-400 hover:bg-red-500/25 px-3 py-1.5 rounded-lg text-xs transition">
        <i class="fas fa-trash mr-1"></i> Uninstall
    </a>
</div>