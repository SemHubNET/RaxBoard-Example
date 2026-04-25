<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_addon_uninstall'); $adminPage = 'addons'; </rax:php>

<div class="flex items-center gap-3 mb-6">
    <a href="/admin/addons" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left"></i></a>
    <h1 class="text-xl font-bold"><?= $p('admin_addon_uninstall') ?></h1>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6">
    <div class="flex items-start gap-4 mb-6">
        <div class="w-12 h-12 rounded-xl bg-[var(--color-danger)]/15 flex items-center justify-center shrink-0">
            <i class="fas fa-exclamation-triangle text-xl text-[var(--color-danger)]"></i>
        </div>
        <div>
            <h2 class="text-lg font-bold mb-1"><?= $e($addon->title ?? '') ?></h2>
            <p class="text-sm text-dim mb-2"><?= $e($addon->addonId ?? '') ?> — v<?= $e($addon->versionString ?? '') ?>
            </p>
            <p class="text-sm text-[var(--color-danger)]"><?= $p('admin_addon_uninstall_warning') ?></p>
        </div>
    </div>

    <?php if (!empty($dependents)): ?>
        <div class="bg-[var(--color-danger)]/10 border border-[var(--color-danger)]/30 rounded-xl p-4 mb-4">
            <div class="flex items-center gap-2 mb-2">
                <i class="fas fa-ban text-[var(--color-danger)]"></i>
                <strong class="text-sm text-[var(--color-danger)]"><?= $p('admin_addon_uninstall_blocked') ?></strong>
            </div>
            <ul class="text-xs text-dim space-y-1 ml-6 list-disc">
                <?php foreach ($dependents as $depTitle): ?>
                    <li><?= htmlspecialchars($depTitle, ENT_QUOTES, 'UTF-8') ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>

    <?php
    $rc = $resourceCounts ?? [];
    $totalResources = ($rc['permissions'] ?? 0) + ($rc['widgets'] ?? 0) + ($rc['navItems'] ?? 0) + ($rc['cronEntries'] ?? 0);
    if ($totalResources > 0):
        ?>
        <div class="bg-[var(--color-warning)]/10 border border-[var(--color-warning)]/30 rounded-xl p-4 mb-4">
            <div class="flex items-center gap-2 mb-2">
                <i class="fas fa-boxes-stacked text-[var(--color-warning)]"></i>
                <strong class="text-sm text-[var(--color-warning)]"><?= $p('admin_addon_resources_removed') ?></strong>
            </div>
            <div class="grid grid-cols-2 gap-2 text-xs text-dim">
                <?php if (($rc['permissions'] ?? 0) > 0): ?>
                    <div><i class="fas fa-shield-alt mr-1"></i> <?= $rc['permissions'] ?>         <?= $p('admin_addon_permissions') ?>
                    </div>
                <?php endif; ?>
                <?php if (($rc['widgets'] ?? 0) > 0): ?>
                    <div><i class="fas fa-th-large mr-1"></i> <?= $rc['widgets'] ?>         <?= $p('admin_addon_widgets') ?></div>
                <?php endif; ?>
                <?php if (($rc['navItems'] ?? 0) > 0): ?>
                    <div><i class="fas fa-bars mr-1"></i> <?= $rc['navItems'] ?>         <?= $p('admin_addon_nav_items') ?></div>
                <?php endif; ?>
                <?php if (($rc['cronEntries'] ?? 0) > 0): ?>
                    <div><i class="fas fa-clock mr-1"></i> <?= $rc['cronEntries'] ?>         <?= $p('admin_addon_cron_entries') ?></div>
                <?php endif; ?>
            </div>
        </div>
    <?php endif; ?>

    <form method="POST" action="/admin/addons/<?= urlencode($addon->addonId ?? '') ?>/uninstall">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <div class="mb-6">
            <label class="flex items-center gap-2 text-sm cursor-pointer">
                <input type="checkbox" name="delete_files" value="1"
                    class="rounded border-[var(--color-border-dark)] bg-[var(--color-dark-bg)] text-[var(--color-primary-500)]">
                <?= $p('admin_addon_delete_files') ?>
            </label>
        </div>

        <div class="flex items-center gap-3">
            <?php if (empty($dependents)): ?>
                <button type="submit"
                    class="btn bg-[var(--color-danger)] hover:bg-[var(--color-danger)]/80 text-white text-sm px-5 py-2 rounded-lg transition-colors">
                    <i class="fas fa-trash-can mr-1"></i> <?= $p('admin_addon_uninstall') ?>
                </button>
            <?php else: ?>
                <button type="button" disabled
                    class="btn bg-gray-600 text-gray-400 text-sm px-5 py-2 rounded-lg cursor-not-allowed opacity-50">
                    <i class="fas fa-trash-can mr-1"></i> <?= $p('admin_addon_uninstall') ?>
                </button>
            <?php endif; ?>
            <a href="/admin/addons" class="btn btn-ghost text-sm px-5 py-2 rounded-lg">
                <?= $p('admin_cancel') ?>
            </a>
        </div>
    </form>
</div>