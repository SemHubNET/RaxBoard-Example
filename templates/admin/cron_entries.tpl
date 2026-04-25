<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_cron_title'); $adminPage = 'cron'; </rax:php>

<!-- Alerts -->
<rax:if is="isset($_GET['saved'])">
<div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $p('admin_cron_saved') ?></div>
</rax:if>
<rax:if is="isset($_GET['deleted'])">
<div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $p('admin_cron_deleted') ?></div>
</rax:if>
<rax:if is="isset($_GET['ran'])">
<div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $p('admin_cron_ran_success') ?></div>
</rax:if>
<rax:if is="isset($_GET['toggled'])">
<div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $p('admin_cron_toggled') ?></div>
</rax:if>
<rax:if is="isset($_GET['error'])">
<div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($_GET['error']) ?>
</div>
</rax:if>

<!-- Header -->
<div class="flex items-center justify-between mb-4">
    <p class="text-xs text-dim"><?= $p('admin_cron_subtitle') ?></p>
    <a href="/admin/cron/create" class="btn btn-sm btn-primary"><i class="fas fa-plus mr-1"></i>
        <?= $p('admin_cron_add') ?></a>
</div>

<!-- Filter Tabs -->
<div class="flex gap-2 mb-4">
    <a href="/admin/cron"
        class="btn btn-sm <?= ($filter ?? 'all') === 'all' ? 'btn-primary' : 'btn-ghost' ?>"><?= $p('admin_cron_filter_all') ?></a>
    <a href="/admin/cron?filter=active"
        class="btn btn-sm <?= ($filter ?? '') === 'active' ? 'btn-primary' : 'btn-ghost' ?>"><?= $p('admin_cron_filter_active') ?></a>
    <a href="/admin/cron?filter=inactive"
        class="btn btn-sm <?= ($filter ?? '') === 'inactive' ? 'btn-primary' : 'btn-ghost' ?>"><?= $p('admin_cron_filter_inactive') ?></a>
</div>

<!-- Cron Entry List -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">

    <rax:if is="!empty($entries)">
    <?php foreach ($entries as $entry): ?>
        <?php
        $isActive = (bool) ($entry['active'] ?? false);
        $nextRun = $entry['next_run_at'] ?? null;
        ?>
        <div
            class="flex items-center gap-4 px-4 py-3 border-b border-[var(--color-border-dark)] hover:bg-[rgba(99,102,241,0.04)] transition-colors">

            <!-- Left: Title + Next Run -->
            <div class="flex-1 min-w-0">
                <a href="/admin/cron/<?= $entry['id'] ?>/edit"
                    class="text-sm font-semibold text-[var(--color-primary-400)] hover:underline truncate block">
                    <?= htmlspecialchars($entry['title'] ?? $entry['task_key']) ?>
                </a>
                <p class="text-xs text-dim mt-0.5">
                    <?= $p('admin_cron_next_run') ?>: <?= $nextRun ? htmlspecialchars($nextRun) : '—' ?>
                </p>
            </div>

            <!-- Right: Toggle + Actions -->
            <div class="flex items-center gap-3 shrink-0">
                <!-- Toggle Switch (uses .toggle CSS class) -->
                <form method="POST" action="/admin/cron/<?= $entry['id'] ?>/toggle" class="inline">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                    <label class="toggle" title="<?= $p('admin_cron_toggle') ?>">
                        <input type="checkbox" <?= $isActive ? 'checked' : '' ?> onchange="this.form.submit()">
                        <span class="toggle-slider"></span>
                    </label>
                </form>

                <!-- Run Now -->
                <form method="POST" action="/admin/cron/<?= $entry['id'] ?>/run" class="inline">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                    <button type="submit" class="btn btn-icon btn-ghost btn-sm" title="<?= $p('admin_cron_run_now') ?>">
                        <i class="fas fa-play text-xs"></i>
                    </button>
                </form>

                <!-- Logs -->
                <a href="/admin/cron/<?= $entry['id'] ?>/logs" class="btn btn-icon btn-ghost btn-sm"
                    title="<?= $p('admin_cron_logs_title') ?>">
                    <i class="fas fa-list-alt text-xs"></i>
                </a>

                <!-- Edit -->
                <a href="/admin/cron/<?= $entry['id'] ?>/edit" class="btn btn-icon btn-ghost btn-sm"
                    title="<?= $p('admin_cron_edit') ?>">
                    <i class="fas fa-pen text-xs"></i>
                </a>

                <!-- Delete -->
                <form method="POST" action="/admin/cron/<?= $entry['id'] ?>/delete" class="inline"
                    onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_cron_confirm_delete') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                    <button type="submit" class="btn btn-icon btn-ghost btn-sm" title="<?= $p('admin_cron_delete') ?>">
                        <i class="fas fa-trash text-xs"></i>
                    </button>
                </form>
            </div>
        </div>
    <?php endforeach; ?>
    <rax:else />
    <div class="py-8 text-center text-sm text-dim">
        <i class="fas fa-clock text-2xl mb-2 block"></i>
        <?= $p('admin_cron_no_entries') ?>
    </div>
    </rax:if>
</div>