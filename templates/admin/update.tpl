<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_update_title'); $adminPage = 'updates'; </rax:php>

<div class="flex flex-col gap-6">
    <!-- Breadcrumbs -->
    <nav class="text-xs text-dim">
        <a href="/admin/"
            class="hover:text-[var(--color-text)] transition-colors"><?= $p('admin_breadcrumb_dashboard') ?></a>
        <span class="mx-1">/</span>
        <span class="text-[var(--color-text)]"><?= $p('admin_breadcrumb_update') ?></span>
    </nav>

    <div class="flex items-center justify-between">
        <h2 class="text-lg font-bold">
            <?= $p('admin_update_title') ?>
        </h2>
        <a href="/admin/changelog" class="btn btn-sm btn-ghost text-xs"><i class="fas fa-scroll mr-1"></i>
            <?= $p('admin_changelog_title') ?>
        </a>
    </div>

    <!-- Success messages -->
    <rax:if is="isset($_GET['updated'])">
        <div class="p-4 rounded-xl border border-[var(--color-success)]/30 bg-[var(--color-success)]/5">
            <p class="text-sm text-[var(--color-success)]"><i class="fas fa-check-circle mr-1"></i>
                <?= $p('admin_update_complete') ?>
            </p>
        </div>
    </rax:if>
    <rax:if is="isset($_GET['backup'])">
        <div class="p-4 rounded-xl border border-[var(--color-success)]/30 bg-[var(--color-success)]/5">
            <p class="text-sm text-[var(--color-success)]"><i class="fas fa-check-circle mr-1"></i>
                <?= $p('admin_update_backup_created') ?>
            </p>
        </div>
    </rax:if>
    <rax:if is="isset($_GET['rollback'])">
        <div class="p-4 rounded-xl border border-[var(--color-success)]/30 bg-[var(--color-success)]/5">
            <p class="text-sm text-[var(--color-success)]"><i class="fas fa-check-circle mr-1"></i>
                <?= $p('admin_update_rollback_success') ?>
            </p>
        </div>
    </rax:if>

    <!-- Error -->
    <rax:if is="isset($error)">
        <div class="p-4 rounded-xl border border-[var(--color-danger)]/30 bg-[var(--color-danger)]/5">
            <p class="text-sm text-[var(--color-danger)]"><i class="fas fa-times-circle mr-1"></i>
                <?= $e($error ?? '') ?>
            </p>
        </div>
    </rax:if>

    <!-- Degraded -->
    <rax:if is="isset($isDegraded) && $isDegraded">
        <div class="p-6 rounded-xl border border-[var(--color-danger)]/30 bg-[var(--color-danger)]/5 text-center">
            <i class="fas fa-shield-halved text-3xl text-[var(--color-danger)] mb-3"></i>
            <p class="text-sm font-medium text-[var(--color-danger)]">
                <?= $p('admin_license_degraded') ?>
            </p>
            <a href="/admin/license" class="btn btn-sm btn-outline mt-3">
                <?= $p('admin_license_revalidate') ?>
            </a>
        </div>
    </rax:if>

    <rax:if is="!isset($isDegraded) || !$isDegraded">
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
            <!-- Version Info -->
            <div class="card">
                <div class="card-header">
                    <?= $p('admin_update_current_version') ?>
                </div>
                <div class="card-body p-4">
                    <div class="flex items-center gap-4">
                        <div
                            class="w-16 h-16 rounded-xl bg-[var(--color-primary-500)]/10 flex items-center justify-center">
                            <i class="fas fa-cube text-2xl text-[var(--color-primary-400)]"></i>
                        </div>
                        <div>
                            <div class="text-2xl font-bold font-mono">
                                <?= $e($current['version'] ?? '1.0.0') ?>
                            </div>
                            <div class="text-xs text-dim">
                                <?= $p('admin_update_channel') ?>:
                                <span
                                    class="px-1.5 py-0.5 rounded-full text-[0.55rem] font-bold <?= ($current['channel'] ?? 'stable') === 'stable' ? 'bg-[var(--color-success)]/15 text-[var(--color-success)]' : 'bg-[var(--color-warning)]/15 text-[var(--color-warning)]' ?>">
                                    <?= ($current['channel'] ?? 'stable') === 'stable' ? $p('admin_update_channel_stable') : $p('admin_update_channel_beta') ?>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Update Status -->
            <div class="card">
                <div class="card-header">
                    <?= $p('admin_update_check') ?>
                </div>
                <div class="card-body p-4">
                    <rax:if is="($updateInfo['available'] ?? false)">
                        <div class="flex items-center gap-4">
                            <div
                                class="w-16 h-16 rounded-xl bg-[var(--color-primary-500)]/10 flex items-center justify-center">
                                <i class="fas fa-arrow-up text-2xl text-[var(--color-primary-400)] animate-bounce"></i>
                            </div>
                            <div>
                                <div class="text-lg font-bold text-[var(--color-primary-400)]">
                                    <?= $p('admin_update_available') ?>
                                </div>
                                <div class="text-sm">
                                    <?= $p('admin_update_latest_version') ?>: <span class="font-mono font-bold">
                                        <?= $e($updateInfo['latest_version'] ?? '') ?>
                                    </span>
                                </div>
                                <rax:if is="!empty($updateInfo['released_at'])">
                                    <div class="text-xs text-dim mt-0.5">
                                        <?= $e($updateInfo['released_at'] ?? '') ?>
                                    </div>
                                </rax:if>
                            </div>
                        </div>
                    </rax:if>
                    <rax:if is="!($updateInfo['available'] ?? false)">
                        <div class="flex items-center gap-4">
                            <div
                                class="w-16 h-16 rounded-xl bg-[var(--color-success)]/10 flex items-center justify-center">
                                <i class="fas fa-check text-2xl text-[var(--color-success)]"></i>
                            </div>
                            <div>
                                <div class="text-sm font-medium text-[var(--color-success)]">
                                    <?= $p('admin_update_up_to_date') ?>
                                </div>
                            </div>
                        </div>
                    </rax:if>
                </div>
            </div>
        </div>

        <!-- Pre-Update Checks -->
        <rax:if is="($updateInfo['available'] ?? false)">
            <div class="card">
                <div class="card-header">
                    <?= $p('admin_update_pre_check') ?>
                </div>
                <div class="card-body p-4">
                    <div class="grid grid-cols-2 sm:grid-cols-4 gap-3">
                        <div class="flex items-center gap-2 text-xs">
                            <i
                                class="fas <?= ($preCheck['php_ok'] ?? false) ? 'fa-check-circle text-[var(--color-success)]' : 'fa-times-circle text-[var(--color-danger)]' ?>"></i>
                            <span>
                                <?= $p('admin_update_php_ok') ?>
                            </span>
                        </div>
                        <div class="flex items-center gap-2 text-xs">
                            <i
                                class="fas <?= ($preCheck['disk_ok'] ?? false) ? 'fa-check-circle text-[var(--color-success)]' : 'fa-times-circle text-[var(--color-danger)]' ?>"></i>
                            <span>
                                <?= $p('admin_update_disk_ok') ?>
                            </span>
                        </div>
                        <div class="flex items-center gap-2 text-xs">
                            <i
                                class="fas <?= ($preCheck['writable_ok'] ?? false) ? 'fa-check-circle text-[var(--color-success)]' : 'fa-times-circle text-[var(--color-danger)]' ?>"></i>
                            <span>
                                <?= $p('admin_update_writable_ok') ?>
                            </span>
                        </div>
                        <div class="flex items-center gap-2 text-xs">
                            <i
                                class="fas <?= ($preCheck['license_ok'] ?? false) ? 'fa-check-circle text-[var(--color-success)]' : 'fa-times-circle text-[var(--color-danger)]' ?>"></i>
                            <span>
                                <?= $p('admin_license_status') ?>
                            </span>
                        </div>
                    </div>

                    <rax:if is="empty($preCheck['errors'] ?? [])">
                        <div class="mt-4 flex items-center gap-3">
                            <form method="POST" action="/admin/update/apply">
                                <input type="hidden" name="_csrf_token"
                                    value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <button type="submit" class="btn btn-primary"
                                    onclick="return confirm('<?= $p('admin_update_backup_warning') ?>')">
                                    <i class="fas fa-download mr-1"></i>
                                    <?= $p('admin_update_download_start') ?>
                                </button>
                            </form>
                        </div>
                    </rax:if>
                </div>
            </div>

            <!-- Release Notes -->
            <rax:if is="!empty($updateInfo['changelog'])">
                <div class="card">
                    <div class="card-header">
                        <?= $p('admin_update_release_notes') ?>
                    </div>
                    <div class="card-body p-4 text-sm text-dim leading-relaxed font-mono whitespace-pre-line">
                        <?= $e($updateInfo['changelog'] ?? '') ?>
                    </div>
                </div>
            </rax:if>
        </rax:if>

        <!-- Backups -->
        <div class="card">
            <div class="card-header flex items-center justify-between">
                <span><?= $p('admin_update_backups') ?></span>
                <form method="POST" action="/admin/update/backup" class="inline">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                    <button type="submit" class="btn btn-sm btn-ghost text-xs"><i class="fas fa-plus mr-1"></i>
                        <?= $p('admin_update_create_backup') ?></button>
                </form>
            </div>
            <div class="card-body p-0">
                <rax:if is="!empty($backups)">
                    <rax:foreach loop="($backups ?? []) as $bk">
                        <div
                            class="px-4 py-3 border-b border-[var(--color-border-dark)] last:border-0 flex items-center justify-between text-xs">
                            <div class="flex items-center gap-3">
                                <i class="fas fa-archive text-dim"></i>
                                <span class="font-mono">
                                    <?= $e($bk['name'] ?? '') ?>
                                </span>
                                <span class="text-dim">
                                    <?= number_format(($bk['size'] ?? 0) / 1024 / 1024, 1) ?> MB
                                </span>
                            </div>
                            <div class="flex items-center gap-3">
                                <span class="text-dim">
                                    <?= $e($bk['date'] ?? '') ?>
                                </span>
                                <form method="POST" action="/admin/update/rollback" class="inline">
                                    <input type="hidden" name="_csrf_token"
                                        value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <input type="hidden" name="backup_name" value="<?= $e($bk['name'] ?? '') ?>">
                                    <button type="submit"
                                        class="text-[var(--color-primary-400)] hover:text-[var(--color-primary-300)] transition-colors"
                                        onclick="return confirm('<?= $p('admin_update_rollback_confirm') ?>')">
                                        <i class="fas fa-rotate-left mr-0.5"></i> <?= $p('admin_update_rollback') ?>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </rax:foreach>
                </rax:if>
                <rax:if is="empty($backups)">
                    <div class="p-6 text-center text-xs text-dim">
                        <i class="fas fa-archive text-2xl mb-2"></i>
                        <p><?= $p('admin_update_no_backups') ?></p>
                    </div>
                </rax:if>
            </div>
        </div>
    </rax:if>
</div>