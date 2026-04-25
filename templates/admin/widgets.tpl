<rax:extends template="admin/layout" />

<rax:section name="content">
<div class="flex items-center justify-between mb-6">
    <h1 class="text-2xl font-bold">
        <?= $p('admin_widget_title') ?>
    </h1>
    <a href="/admin/widgets/create" class="btn btn-primary btn-sm">
        <i class="fas fa-plus mr-1"></i>
        <?= $p('admin_widget_add') ?>
    </a>
</div>

<?php if (empty($grouped)): ?>
    <div class="card p-8 text-center text-dim">
        <i class="fas fa-th-large text-3xl mb-3 opacity-40"></i>
        <p>
            <?= $p('admin_widget_no_results') ?>
        </p>
    </div>
<?php else: ?>

    <?php foreach ($grouped as $posKey => $widgets): ?>
        <div class="mb-6">
            <h3 class="text-sm font-semibold text-dim uppercase tracking-wider mb-3">
                <i class="fas fa-columns mr-1"></i>
                <?= $e($posKey) ?>
            </h3>
            <div class="card overflow-hidden">
                <table class="w-full text-sm">
                    <thead>
                        <tr
                            class="border-b border-[var(--color-border)] dark:border-[var(--color-border-dark)] bg-[var(--color-surface-raised)] dark:bg-[var(--color-dark-elevated)]">
                            <th class="text-left p-3 font-medium">
                                <?= $p('admin_widget_key') ?>
                            </th>
                            <th class="text-left p-3 font-medium">
                                <?= $p('admin_widget_definition') ?>
                            </th>
                            <th class="text-left p-3 font-medium">
                                <?= $p('admin_widget_custom_title') ?>
                            </th>
                            <th class="text-center p-3 font-medium">
                                <?= $p('admin_widget_order') ?>
                            </th>
                            <th class="text-center p-3 font-medium">
                                <?= $p('admin_widget_active') ?>
                            </th>
                            <th class="text-right p-3 font-medium w-32"></th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($widgets as $w): ?>
                            <tr
                                class="border-b border-[var(--color-border)] dark:border-[var(--color-border-dark)] hover:bg-[var(--color-surface-raised)] dark:hover:bg-[var(--color-dark-elevated)] transition-colors">
                                <td class="p-3">
                                    <a href="/admin/widgets/<?= $e((string) $w['id']) ?>/edit"
                                        class="font-medium text-[var(--color-primary-500)] hover:underline">
                                        <?= $e($w['widget_key']) ?>
                                    </a>
                                </td>
                                <td class="p-3">
                                    <code
                                        class="text-xs bg-[var(--color-dark-bg)] px-2 py-0.5 rounded"><?= $e($w['definition_key'] ?? '') ?></code>
                                </td>
                                <td class="p-3 text-dim text-xs">
                                    <?= $e($w['title'] ?? '') ?>
                                </td>
                                <td class="p-3 text-center font-mono text-xs">
                                    <?= $e((string) $w['display_order']) ?>
                                </td>
                                <td class="p-3 text-center">
                                    <form method="post" action="/admin/widgets/<?= $e((string) $w['id']) ?>/toggle" class="inline">
                                        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
                                        <button type="submit"
                                            class="text-lg <?= $w['active'] ? 'text-green-400' : 'text-gray-500' ?> hover:scale-110 transition-transform">
                                            <i class="fas fa-<?= $w['active'] ? 'toggle-on' : 'toggle-off' ?>"></i>
                                        </button>
                                    </form>
                                </td>
                                <td class="p-3 text-right">
                                    <div class="flex items-center justify-end gap-2">
                                        <a href="/admin/widgets/<?= $e((string) $w['id']) ?>/edit" class="btn btn-ghost btn-sm">
                                            <i class="fas fa-pen-to-square"></i>
                                        </a>
                                        <form method="post" action="/admin/widgets/<?= $e((string) $w['id']) ?>/delete"
                                            class="inline"  onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_widget_confirm_delete') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                            <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
                                            <button type="submit" class="btn btn-ghost btn-sm text-red-400 hover:text-red-300">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        </div>
    <?php endforeach; ?>

<?php endif; ?>
</rax:section>