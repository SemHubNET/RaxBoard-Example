<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_changelog_title'); $adminPage = 'marketplace'; </rax:php>

<div class="max-w-3xl mx-auto">
    <rax:if is="isset($updateInfo) && $updateInfo !== null">
        <!-- Update Info Card -->
        <div
            class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden mb-6">
            <div class="p-6">
                <rax:if is="$updateInfo['available'] ?? false">
                    <div class="flex items-center gap-3 mb-4">
                        <div
                            class="w-10 h-10 rounded-xl bg-[var(--color-primary-500)]/15 flex items-center justify-center">
                            <i class="fas fa-arrow-up-from-bracket text-lg text-[var(--color-primary-400)]"></i>
                        </div>
                        <div>
                            <h2 class="text-lg font-bold">
                                <?= $p('admin_update_available') ?>
                                <?= $e($updateInfo['latest_version'] ?? '') ?>
                            </h2>
                            <p class="text-xs text-dim">
                                <?= $p('admin_update_current_version') ?>:
                                <?= $e($updateInfo['current_version'] ?? '') ?>
                            </p>
                        </div>
                    </div>
                </rax:if>
                <rax:if is="!($updateInfo['available'] ?? false)">
                    <div class="flex items-center gap-3 mb-4">
                        <div class="w-10 h-10 rounded-xl bg-[var(--color-success)]/15 flex items-center justify-center">
                            <i class="fas fa-check text-lg text-[var(--color-success)]"></i>
                        </div>
                        <div>
                            <h2 class="text-lg font-bold">
                                <?= $p('admin_update_up_to_date') ?>
                            </h2>
                            <p class="text-xs text-dim">
                                <?= $p('admin_update_current_version') ?>:
                                <?= $e($updateInfo['current_version'] ?? '') ?>
                            </p>
                        </div>
                    </div>
                </rax:if>

                <!-- Release Info -->
                <rax:if is="!empty($updateInfo['released_at'])">
                    <p class="text-xs text-dim mb-4">
                        <?= $p('admin_update_released') ?>:
                        <?= $e($updateInfo['released_at'] ?? '') ?>
                    </p>
                </rax:if>

                <!-- Backup Warning -->
                <rax:if is="$updateInfo['available'] ?? false">
                    <div
                        class="p-3 rounded-lg bg-[var(--color-warning)]/5 border border-[var(--color-warning)]/20 mb-4">
                        <p class="text-xs text-[var(--color-warning)]"><i class="fas fa-exclamation-triangle mr-1"></i>
                            <?= $p('admin_update_backup_warning') ?>
                        </p>
                    </div>
                </rax:if>

                <!-- Changelog -->
                <rax:if is="!empty($updateInfo['changelog'])">
                    <h3 class="text-sm font-bold mb-3">
                        <?= $p('admin_update_changelog') ?>
                    </h3>
                    <div class="prose prose-invert prose-sm max-w-none bg-[var(--color-dark-bg)] rounded-lg p-4">
                        <?= nl2br($e($updateInfo['changelog'] ?? '')) ?>
                    </div>
                </rax:if>
            </div>
        </div>
    </rax:if>

    <rax:if is="!isset($updateInfo) || $updateInfo === null">
        <div class="p-8 text-center">
            <div
                class="w-16 h-16 rounded-2xl bg-[var(--color-warning)]/15 flex items-center justify-center mx-auto mb-4">
                <i class="fas fa-cloud-slash text-2xl text-[var(--color-warning)]"></i>
            </div>
            <p class="text-sm text-dim">
                <?= $p('admin_update_offline') ?>
            </p>
        </div>
    </rax:if>
</div>