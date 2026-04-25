<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin_tpl_mod_title');
    $adminPage = 'styles';
</rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-2xl font-bold">
        <?= $p('admin_tpl_mod_title') ?>
    </h1>
    <a href="/admin/template-modifications/create" class="btn btn-primary btn-sm">
        <i class="fas fa-plus mr-1"></i>
        <?= $p('admin_tpl_mod_add') ?>
    </a>
</div>

<!-- Search -->
<form method="get" class="mb-6">
    <div class="flex gap-2">
        <input type="text" name="q" value="<?= $e($search ?? '') ?>"
            placeholder="<?= $p('admin_tpl_mod_search_placeholder') ?>" class="form-control flex-1">
        <button type="submit" class="btn btn-ghost btn-sm"><i class="fas fa-search"></i></button>
    </div>
</form>

<rax:if is="empty($mods)">
    <div class="card p-8 text-center text-dim">
        <i class="fas fa-puzzle-piece text-3xl mb-3 opacity-40"></i>
        <p>
            <?= $p('admin_tpl_mod_no_results') ?>
        </p>
    </div>
    <rax:else />

    <rax:foreach loop="$grouped as $addon => $modsList">
        <div class="mb-6">
            <h3 class="text-sm font-semibold text-dim uppercase tracking-wider mb-3">
                <i class="fas fa-cube mr-1"></i>
                <?= $e($addon) ?>
            </h3>
            <div class="card overflow-hidden">
                <table class="w-full text-sm">
                    <thead>
                        <tr
                            class="border-b border-[var(--color-border)] dark:border-[var(--color-border-dark)] bg-[var(--color-surface-raised)] dark:bg-[var(--color-dark-elevated)]">
                            <th class="text-left p-3 font-medium">
                                <?= $p('admin_tpl_mod_key') ?>
                            </th>
                            <th class="text-left p-3 font-medium">
                                <?= $p('admin_tpl_mod_template') ?>
                            </th>
                            <th class="text-left p-3 font-medium">
                                <?= $p('admin_tpl_mod_description') ?>
                            </th>
                            <th class="text-center p-3 font-medium">
                                <?= $p('admin_tpl_mod_search_type') ?>
                            </th>
                            <th class="text-center p-3 font-medium">
                                <?= $p('admin_tpl_mod_order') ?>
                            </th>
                            <th class="text-center p-3 font-medium">
                                <?= $p('admin_tpl_mod_enabled') ?>
                            </th>
                            <th class="text-center p-3 font-medium">
                                <?= $p('admin_tpl_mod_apply_status') ?>
                            </th>
                            <th class="text-right p-3 font-medium w-32"></th>
                        </tr>
                    </thead>
                    <tbody>
                        <rax:foreach loop="$modsList as $mod">
                            <tr
                                class="border-b border-[var(--color-border)] dark:border-[var(--color-border-dark)] hover:bg-[var(--color-surface-raised)] dark:hover:bg-[var(--color-dark-elevated)] transition-colors">
                                <td class="p-3">
                                    <a href="/admin/template-modifications/<?= $e($mod->id) ?>/edit"
                                        class="font-medium text-[var(--color-primary-500)] hover:underline">
                                        <?= $e($mod->modificationKey) ?>
                                    </a>
                                </td>
                                <td class="p-3">
                                    <code
                                        class="text-xs bg-[var(--color-dark-bg)] px-2 py-0.5 rounded"><?= $e($mod->templateName) ?></code>
                                </td>
                                <td class="p-3 text-dim text-xs max-w-[200px] truncate">
                                    <?= $e($mod->description) ?>
                                </td>
                                <td class="p-3 text-center">
                                    <?php
                                    $__stLabel = match ($mod->searchType) {
                                        'regex' => $p('admin.tpl_mod_search_regex_label'),
                                        'insert_before' => $p('admin_tpl_mod_search_insert_before'),
                                        'insert_after' => $p('admin_tpl_mod_search_insert_after'),
                                        default => $p('admin.tpl_mod_search_simple_label'),
                                    };
                                    $__stCls = match ($mod->searchType) {
                                        'regex' => 'badge-warning',
                                        'insert_before', 'insert_after' => 'badge-info',
                                        default => 'badge-info',
                                    };
                                    ?>
                                    <span class="badge <?= $__stCls ?> text-xs">
                                        <?= $__stLabel ?>
                                    </span>
                                </td>
                                <td class="p-3 text-center font-mono text-xs">
                                    <?= $e((string) $mod->executionOrder) ?>
                                </td>
                                <td class="p-3 text-center">
                                    <form method="post"
                                        action="/admin/template-modifications/<?= $e($mod->id) ?>/toggle"
                                        class="inline">
                                        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
                                        <button type="submit"
                                            class="text-lg <?= $mod->enabled ? 'text-green-400' : 'text-gray-500' ?> hover:scale-110 transition-transform"
                                            title="<?= $p('admin.style_toggle') ?>">
                                            <i class="fas fa-<?= $mod->enabled ? 'toggle-on' : 'toggle-off' ?>"></i>
                                        </button>
                                    </form>
                                </td>
                                <td class="p-3 text-center">
                                    <?php
                                    $__applyStatus = $mod->lastApplyStatus ?? null;
                                    if ($__applyStatus === 'applied'): ?>
                                        <span class="badge text-xs rbs7-1d39594b"
                                           >✓ Applied</span>
                                    <?php elseif ($__applyStatus === 'not_matched'): ?>
                                        <span class="badge text-xs rbs7-5c5cfd2b"
                                           >⚠ No Match</span>
                                    <?php elseif ($__applyStatus === 'error'): ?>
                                        <span class="badge text-xs rbs7-cd251448"
                                           >✗ Error</span>
                                    <?php else: ?>
                                        <span class="text-xs text-dim">—</span>
                                    <?php endif; ?>
                                </td>
                                <td class="p-3 text-right">
                                    <div class="flex items-center justify-end gap-2">
                                        <a href="/admin/template-modifications/<?= $e($mod->id) ?>/edit"
                                            class="btn btn-ghost btn-sm" title="<?= $p('admin.tmpl_edit_btn') ?>">
                                            <i class="fas fa-pen-to-square"></i>
                                        </a>
                                        <form method="post"
                                            action="/admin/template-modifications/<?= $e($mod->id) ?>/delete"
                                            class="inline"
                                            onsubmit="event.preventDefault();raxConfirm('<?= addslashes($p('admin_tpl_mod_confirm_delete')) ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                            <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
                                            <button type="submit"
                                                class="btn btn-ghost btn-sm text-red-400 hover:text-red-300">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </rax:foreach>
                    </tbody>
                </table>
            </div>
        </div>
    </rax:foreach>

</rax:if>