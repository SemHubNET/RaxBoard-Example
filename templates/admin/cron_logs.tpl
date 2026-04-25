<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_cron_logs_title'); $adminPage = 'cron'; </rax:php>

<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <div>
        <p class="text-sm font-semibold"><?= htmlspecialchars($entry['title'] ?? $entry['task_key'] ?? '') ?></p>
        <p class="text-[0.65rem] text-dim"><?= htmlspecialchars($entry['task_key'] ?? '') ?></p>
    </div>
    <a href="/admin/cron" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_cron_form_cancel') ?></a>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">

    <!-- Table Header -->
    <div
        class="hidden sm:grid grid-cols-[180px_180px_80px_80px_1fr] gap-2 px-4 py-2 text-xs font-medium text-dim border-b border-[var(--color-border-dark)] bg-[rgba(99,102,241,0.04)]">
        <span><?= $p('admin_cron_logs_run_start') ?></span>
        <span><?= $p('admin_cron_logs_run_end') ?></span>
        <span class="text-center"><?= $p('admin_cron_logs_duration') ?></span>
        <span class="text-center"><?= $p('admin_cron_logs_status') ?></span>
        <span><?= $p('admin_cron_logs_message') ?></span>
    </div>

    <?php if (!empty($logs)): ?>
        <?php foreach ($logs as $log): ?>
            <?php
            $duration = '';
            if (!empty($log['run_end']) && !empty($log['run_start'])) {
                $diff = strtotime($log['run_end']) - strtotime($log['run_start']);
                $duration = $diff . 's';
            }
            $statusClass = match ($log['status'] ?? '') {
                'success' => 'badge-success',
                'error' => 'badge-error',
                default => 'badge-warning',
            };
            $statusLabel = match ($log['status'] ?? '') {
                'success' => $p('admin_cron_logs_status_success'),
                'error' => $p('admin_cron_logs_status_error'),
                default => $p('admin_cron_logs_status_running'),
            };
            ?>
            <div
                class="grid grid-cols-1 sm:grid-cols-[180px_180px_80px_80px_1fr] gap-2 px-4 py-2.5 border-b border-[var(--color-border-dark)] hover:bg-[rgba(99,102,241,0.04)] transition-colors items-center">
                <span class="text-xs text-dim"><?= htmlspecialchars($log['run_start'] ?? '') ?></span>
                <span class="text-xs text-dim"><?= htmlspecialchars($log['run_end'] ?? '—') ?></span>
                <span class="text-xs text-dim text-center"><?= $duration ?: '—' ?></span>
                <span class="text-center">
                    <span class="badge <?= $statusClass ?> text-[0.5rem]"><?= $statusLabel ?></span>
                </span>
                <span class="text-xs text-dim truncate"><?= htmlspecialchars($log['message'] ?? '') ?></span>
            </div>
        <?php endforeach; ?>
    <?php else: ?>
        <div class="py-8 text-center text-sm text-dim">
            <i class="fas fa-history text-2xl mb-2 block"></i>
            <?= $p('admin_cron_logs_no_logs') ?>
        </div>
    <?php endif; ?>
</div>