<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin_addon_setup_logs') ?? 'Setup Logs';
    $adminPage = 'addons';
    $addonTitle = htmlspecialchars($addon->title ?? 'Unknown', ENT_QUOTES, 'UTF-8');
    $addonId = htmlspecialchars($addon->addonId ?? '', ENT_QUOTES, 'UTF-8');
</rax:php>

<div class="flex items-center justify-between mb-6">
    <div class="flex items-center gap-3">
        <a href="/admin/addons/<?= $addonId ?>/detail"
            class="w-8 h-8 rounded-lg bg-[var(--color-dark-hover)] flex items-center justify-center text-dim hover:text-white transition">
            <i class="fas fa-arrow-left text-sm"></i>
        </a>
        <div>
            <h1 class="text-xl font-bold">
                <i class="fas fa-history text-dim mr-1"></i>
                <?= $p('admin_addon_setup_logs') ?? 'Setup Logs' ?>
            </h1>
            <p class="text-sm text-dim"><?= $addonTitle ?> (<?= $addonId ?>)</p>
        </div>
    </div>
</div>

<?php if (empty($logs)): ?>
    <div class="bg-[var(--color-dark-card)] border border-[var(--color-dark-border)] rounded-xl p-8 text-center">
        <i class="fas fa-clipboard-list text-3xl text-dim mb-3"></i>
        <p class="text-dim"><?= $p('admin_addon_no_logs') ?></p>
    </div>
<?php else: ?>
    <div class="bg-[var(--color-dark-card)] border border-[var(--color-dark-border)] rounded-xl overflow-hidden">
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-dark-border)] bg-[var(--color-dark-hover)]/50">
                    <th class="px-4 py-3 text-left text-dim text-xs font-medium uppercase tracking-wider">
                        <?= $p('admin_addon_log_action') ?></th>
                    <th class="px-4 py-3 text-left text-dim text-xs font-medium uppercase tracking-wider">
                        <?= $p('admin_addon_log_version') ?></th>
                    <th class="px-4 py-3 text-left text-dim text-xs font-medium uppercase tracking-wider">
                        <?= $p('admin_addon_log_status') ?></th>
                    <th class="px-4 py-3 text-left text-dim text-xs font-medium uppercase tracking-wider">
                        <?= $p('admin_addon_log_message') ?></th>
                    <th class="px-4 py-3 text-left text-dim text-xs font-medium uppercase tracking-wider">
                        <?= $p('admin_addon_log_date') ?></th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($logs as $log): ?>
                    <tr class="border-b border-[var(--color-dark-border)]/30 hover:bg-[var(--color-dark-hover)]/30 transition">
                        <td class="px-4 py-3">
                            <span class="font-medium"><?= htmlspecialchars($log->action ?? '', ENT_QUOTES, 'UTF-8') ?></span>
                        </td>
                        <td class="px-4 py-3 text-dim">
                            <?= htmlspecialchars($log->versionString ?? $log->version ?? '-', ENT_QUOTES, 'UTF-8') ?>
                        </td>
                        <td class="px-4 py-3">
                            <?php
                            $status = $log->status ?? 'unknown';
                            $statusClass = match ($status) {
                                'success' => 'bg-emerald-500/15 text-emerald-400',
                                'error', 'failed' => 'bg-red-500/15 text-red-400',
                                default => 'bg-[var(--color-dark-hover)] text-dim',
                            };
                            ?>
                            <span class="text-xs px-2 py-0.5 rounded-full <?= $statusClass ?>">
                                <?= htmlspecialchars($status, ENT_QUOTES, 'UTF-8') ?>
                            </span>
                        </td>
                        <td class="px-4 py-3 text-dim text-xs">
                            <?= htmlspecialchars($log->message ?? '-', ENT_QUOTES, 'UTF-8') ?>
                        </td>
                        <td class="px-4 py-3 text-dim text-xs whitespace-nowrap">
                            <?= htmlspecialchars($log->createdAt ?? '', ENT_QUOTES, 'UTF-8') ?>
                        </td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </div>
<?php endif; ?>

<div class="mt-4">
    <a href="/admin/addons" class="text-sm text-dim hover:text-white transition">
        <i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_addon_installed_addons') ?? 'All Add-ons' ?>
    </a>
</div>