<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_addon_title'); $adminPage = 'addons'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-xl font-bold"><?= $p('admin_addon_installed_addons') ?></h1>
    <div class="flex items-center gap-2">
        <a href="/admin/marketplace?type=addon" class="btn btn-outline text-sm px-4 py-2 rounded-lg">
            <i class="fas fa-store mr-1"></i> <?= $p('admin_marketplace_browse') ?>
        </a>
        <a href="/admin/addons/install" class="btn btn-primary text-sm px-4 py-2 rounded-lg">
            <i class="fas fa-plus mr-1"></i> <?= $p('admin_addon_install') ?>
        </a>
    </div>
</div>

<?php if (!empty($bootErrors)): ?>
    <div class="bg-[var(--color-danger)]/10 border border-[var(--color-danger)]/30 rounded-xl p-4 mb-4">
        <div class="flex items-center gap-2 mb-2">
            <i class="fas fa-exclamation-triangle text-[var(--color-danger)]"></i>
            <strong class="text-[var(--color-danger)]"><?= $p('admin_addon_boot_failed') ?></strong>
        </div>
        <div class="text-xs text-dim space-y-1">
            <?php foreach ($bootErrors as $errAddonId => $errMsg): ?>
                <div class="flex items-start gap-2">
                    <code class="text-[0.65rem]"><?= htmlspecialchars((string) $errAddonId, ENT_QUOTES, 'UTF-8') ?></code>
                    <span
                        class="text-[var(--color-danger)]"><?= htmlspecialchars((string) $errMsg, ENT_QUOTES, 'UTF-8') ?></span>
                </div>
            <?php endforeach; ?>
        </div>
    </div>
<?php endif; ?>

<rax:if is="empty($addons)">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-8 text-center">
        <i class="fas fa-cube text-3xl text-dim mb-3"></i>
        <p class="text-dim text-sm"><?= $p('admin_addon_no_addons') ?></p>
    </div>
    <rax:else />
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)] text-left text-xs text-dim">
                    <th class="px-4 py-3"><?= $p('admin_addon_col_title') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_addon_col_version') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_addon_col_developer') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_addon_col_state') ?></th>
                    <th class="px-4 py-3 text-right"><?= $p('admin_addon_col_actions') ?></th>
                </tr>
            </thead>
            <tbody class="divide-y divide-[var(--color-border-dark)]">
                <rax:foreach loop="$addons as $addon">
                    <?php $hasBootError = isset($bootErrors[$addon->addonId]); ?>
                    <tr
                        class="hover:bg-[rgba(99,102,241,0.04)] transition-colors<?= $hasBootError ? ' bg-[var(--color-danger)]/5' : '' ?>">
                        <td class="px-4 py-3">
                            <div class="flex items-center gap-3">
                                <rax:if is="$addon->icon">
                                    <div
                                        class="w-8 h-8 rounded-lg bg-[var(--color-primary-500)]/15 flex items-center justify-center">
                                        <i class="<?= $e($addon->icon) ?> text-sm text-[var(--color-primary-400)]"></i>
                                    </div>
                                    <rax:else />
                                    <div
                                        class="w-8 h-8 rounded-lg bg-[var(--color-dark-hover)] flex items-center justify-center">
                                        <i class="fas fa-cube text-sm text-dim"></i>
                                    </div>
                                </rax:if>
                                <div>
                                    <a href="/admin/addons/<?= $e($addon->addonId) ?>/detail"
                                        class="font-medium hover:text-[var(--color-primary-400)] transition-colors">
                                        <?= $e($addon->title) ?>
                                    </a>
                                    <div class="text-[0.65rem] text-dim"><?= $e($addon->addonId) ?></div>
                                    <rax:if is="$addon->description">
                                        <div class="text-[0.6rem] text-dim mt-0.5"><?= $e($addon->description) ?></div>
                                    </rax:if>
                                    <?php if ($hasBootError): ?>
                                        <div class="text-[0.6rem] text-[var(--color-danger)] mt-0.5">
                                            <i class="fas fa-exclamation-triangle"></i>
                                            <?= $p('admin_addon_boot_failed') ?>
                                        </div>
                                    <?php endif; ?>
                                    <?php
                                    $warnings = $depWarnings[$addon->addonId] ?? [];
                                    if (!empty($warnings)):
                                        ?>
                                        <div class="text-[0.6rem] text-[var(--color-warning)] mt-0.5"
                                            title="<?= $e(implode('; ', $warnings)) ?>">
                                            <i class="fas fa-link-slash"></i>
                                            <?= $p('admin_addon_dep_warning') ?>
                                        </div>
                                    <?php endif; ?>
                                </div>
                            </div>
                        </td>
                        <td class="px-4 py-3">
                            <span class="text-xs font-mono"><?= $e($addon->versionString) ?></span>
                            <span class="text-[0.6rem] text-dim">(<?= $addon->versionId ?>)</span>
                            <?php
                            $upgrade = $upgradeInfo[$addon->addonId] ?? null;
                            if ($upgrade && $upgrade['available']):
                                ?>
                                <span
                                    class="inline-flex items-center gap-1 text-[0.6rem] px-1.5 py-0.5 rounded-full bg-[var(--color-primary-500)]/15 text-[var(--color-primary-400)] ml-1"
                                    title="<?= $p('admin_addon_upgrade_to') ?> v<?= $e($upgrade['new']) ?>">
                                    <i class="fas fa-arrow-up"></i>
                                    v<?= $e($upgrade['new']) ?>
                                </span>
                            <?php endif; ?>
                        </td>
                        <td class="px-4 py-3">
                            <rax:if is="$addon->devUrl">
                                <a href="<?= $e($addon->devUrl) ?>" target="_blank"
                                    class="text-xs text-[var(--color-primary-400)] hover:underline">
                                    <?= $e($addon->dev ?: '-') ?>
                                </a>
                                <rax:else />
                                <span class="text-xs"><?= $e($addon->dev ?: '-') ?></span>
                            </rax:if>
                        </td>
                        <td class="px-4 py-3">
                            <rax:if is="$addon->state === 'enabled'">
                                <span
                                    class="inline-flex items-center gap-1 text-xs px-2 py-0.5 rounded-full bg-[var(--color-success)]/15 text-[var(--color-success)]">
                                    <i class="fas fa-check-circle text-[0.6rem]"></i>
                                    <?= $p('admin_addon_state_enabled') ?>
                                </span>
                                <rax:elseif is="$addon->state === 'disabled'" />
                                <span
                                    class="inline-flex items-center gap-1 text-xs px-2 py-0.5 rounded-full bg-[var(--color-warning)]/15 text-[var(--color-warning)]">
                                    <i class="fas fa-pause-circle text-[0.6rem]"></i>
                                    <?= $p('admin_addon_state_disabled') ?>
                                </span>
                                <rax:else />
                                <span
                                    class="inline-flex items-center gap-1 text-xs px-2 py-0.5 rounded-full bg-[var(--color-info)]/15 text-[var(--color-info)]">
                                    <i class="fas fa-info-circle text-[0.6rem]"></i>
                                    <?= $p('admin_addon_state_installed') ?>
                                </span>
                            </rax:if>
                        </td>
                        <td class="px-4 py-3 text-right">
                            <div class="flex items-center justify-end gap-1">
                                <a href="/admin/addons/<?= $e($addon->addonId) ?>/detail"
                                    class="btn btn-ghost btn-sm text-xs" title="<?= $p('admin_addon_debug') ?>">
                                    <i class="fas fa-info-circle"></i>
                                </a>
                                <rax:if is="$addon->state === 'enabled'">
                                    <form method="POST" action="/admin/addons/<?= $e($addon->addonId) ?>/disable"
                                        class="inline">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <button type="submit" class="btn btn-ghost btn-sm text-xs"
                                            title="<?= $p('admin_addon_disable') ?>">
                                            <i class="fas fa-toggle-on text-[var(--color-success)]"></i>
                                        </button>
                                    </form>
                                    <rax:else />
                                    <form method="POST" action="/admin/addons/<?= $e($addon->addonId) ?>/enable"
                                        class="inline">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <button type="submit" class="btn btn-ghost btn-sm text-xs"
                                            title="<?= $p('admin_addon_enable') ?>">
                                            <i class="fas fa-toggle-off text-dim"></i>
                                        </button>
                                    </form>
                                </rax:if>
                                <a href="/admin/addons/<?= $e($addon->addonId) ?>/logs"
                                    class="btn btn-ghost btn-sm text-xs" title="<?= $p('admin_addon_setup_logs') ?>">
                                    <i class="fas fa-clock-rotate-left"></i>
                                </a>
                                <a href="/admin/addons/<?= $e($addon->addonId) ?>/uninstall"
                                    class="btn btn-ghost btn-sm text-xs text-[var(--color-danger)]"
                                    title="<?= $p('admin_addon_uninstall') ?>">
                                    <i class="fas fa-trash-can"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                </rax:foreach>
            </tbody>
        </table>
    </div>
</rax:if>