<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_route_filters'); $adminPage = 'route-filters'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-xl font-bold">
        <?= $p('admin_route_filters') ?>
    </h1>
</div>

<!-- Add Form -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-5 mb-6">
    <h3 class="text-sm font-semibold mb-3"><?= $p('admin_route_filter_add') ?></h3>
    <form method="post" action="/admin/route-filters/save">
        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
        <input type="hidden" name="id" value="0" />
        <div class="grid grid-cols-1 md:grid-cols-2 gap-3 mb-3">
            <div>
                <label class="text-xs text-dim">
                    <?= $p('admin_route_filter_find') ?>
                </label>
                <input type="text" name="find_route" required
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm font-mono focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim">
                    <?= $p('admin_route_filter_replace') ?>
                </label>
                <input type="text" name="replace_route" required
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm font-mono focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
        </div>
        <div class="flex gap-3 items-end">
            <label class="flex items-center gap-2 text-sm">
                <input type="checkbox" name="enabled" value="1" checked /> <?= $p('admin_route_filter_enabled') ?>
            </label>
            <label class="flex items-center gap-2 text-sm">
                <input type="checkbox" name="url_to_route_only" value="1" /> <?= $p('admin_route_filter_url_only') ?>
            </label>
            <button type="submit" class="btn btn-primary text-sm px-4 py-2 rounded-lg ml-auto">
                <i class="fas fa-save mr-1"></i> <?= $p('system_save') ?>
            </button>
        </div>
    </form>
</div>

<rax:if is="empty($filters)">
    <p class="text-dim text-sm"><?= $p('admin_route_filter_none') ?></p>
    <rax:else />
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)] text-left text-dim text-xs uppercase">
                    <th class="px-4 py-3"><?= $p('admin_route_filter_find') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_route_filter_replace') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_route_filter_col_status') ?></th>
                    <th class="px-4 py-3 text-right">
                        <?= $p('admin_actions') ?>
                    </th>
                </tr>
            </thead>
            <tbody>
                <rax:foreach loop="$filters as $f">
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-[var(--color-dark-hover)]">
                        <td class="px-4 py-3 font-mono text-xs">
                            <?= $e($f['find_route']) ?>
                        </td>
                        <td class="px-4 py-3 font-mono text-xs">
                            <?= $e($f['replace_route']) ?>
                        </td>
                        <td class="px-4 py-3">
                            <?php if ($f['enabled']): ?>
                                <span class="text-green-400 text-xs"><i class="fas fa-check"></i>
                                    <?= $p('admin_route_filter_active') ?></span>
                            <?php else: ?>
                                <span class="text-dim text-xs"><i class="fas fa-pause"></i>
                                    <?= $p('admin_route_filter_disabled') ?></span>
                            <?php endif; ?>
                        </td>
                        <td class="px-4 py-3 text-right">
                            <form method="post" action="/admin/route-filters/delete" class="inline"
                                onsubmit="event.preventDefault();raxConfirm('Delete?').then(function(ok){if(ok)this.submit()}.bind(this))">
                                <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
                                <input type="hidden" name="id" value="<?= (int) $f['route_filter_id'] ?>" />
                                <button type="submit" class="text-red-400 hover:text-red-300 text-xs"><i
                                        class="fas fa-trash"></i></button>
                            </form>
                        </td>
                    </tr>
                </rax:foreach>
            </tbody>
        </table>
    </div>
</rax:if>