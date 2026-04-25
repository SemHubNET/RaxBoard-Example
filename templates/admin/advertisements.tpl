<rax:extends template="admin/layout" />

<rax:section name="content">
    <div class="flex items-center justify-between mb-6">
        <h1 class="text-2xl font-bold">
            <?= $p('admin_ad_title') ?>
        </h1>
        <a href="/admin/advertisements/create" class="btn btn-primary btn-sm">
            <i class="fas fa-plus mr-1"></i>
            <?= $p('admin_ad_add') ?>
        </a>
    </div>

    <?php if (empty($grouped)): ?>
        <div class="card p-8 text-center text-dim">
            <i class="fas fa-ad text-3xl mb-3 opacity-40"></i>
            <p>
                <?= $p('admin_ad_no_results') ?>
            </p>
        </div>
    <?php else: ?>

        <?php foreach ($grouped as $posKey => $ads): ?>
            <div class="mb-6">
                <h3 class="text-sm font-semibold text-dim uppercase tracking-wider mb-3">
                    <i class="fas fa-map-pin mr-1"></i>
                    <?= $p($positions[$posKey] ?? $posKey) ?>
                    <span
                        class="ml-2 px-2 py-0.5 rounded-full bg-[var(--color-dark-elevated)] text-xs font-mono"><?= count($ads) ?></span>
                </h3>
                <div class="card overflow-hidden">
                    <table class="w-full text-sm">
                        <thead>
                            <tr
                                class="border-b border-[var(--color-border)] dark:border-[var(--color-border-dark)] bg-[var(--color-surface-raised)] dark:bg-[var(--color-dark-elevated)]">
                                <th class="text-left p-3 font-medium">
                                    <?= $p('admin_ad_name') ?>
                                </th>
                                <th class="text-center p-3 font-medium">
                                    <?= $p('admin_ad_status') ?>
                                </th>
                                <th class="text-center p-3 font-medium">
                                    <?= $p('admin_ad_duration') ?>
                                </th>
                                <th class="text-center p-3 font-medium">
                                    <?= $p('admin_ad_order') ?>
                                </th>
                                <th class="text-center p-3 font-medium">
                                    <?= $p('admin_ad_active') ?>
                                </th>
                                <th class="text-right p-3 font-medium w-32"></th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($ads as $ad): ?>
                                <?php
                                $status = $ad->getStatus();
                                $statusColors = [
                                    'active' => 'text-green-400 bg-green-500/10',
                                    'expired' => 'text-red-400 bg-red-500/10',
                                    'scheduled' => 'text-blue-400 bg-blue-500/10',
                                    'disabled' => 'text-gray-400 bg-gray-500/10',
                                ];
                                $statusIcons = [
                                    'active' => 'fa-check-circle',
                                    'expired' => 'fa-clock',
                                    'scheduled' => 'fa-calendar-alt',
                                    'disabled' => 'fa-ban',
                                ];
                                ?>
                                <tr
                                    class="border-b border-[var(--color-border)] dark:border-[var(--color-border-dark)] hover:bg-[var(--color-surface-raised)] dark:hover:bg-[var(--color-dark-elevated)] transition-colors">
                                    <td class="p-3">
                                        <a href="/admin/advertisements/<?= $e((string) $ad->id) ?>/edit"
                                            class="font-medium text-[var(--color-primary-500)] hover:underline">
                                            <?= $e($ad->title) ?>
                                        </a>
                                    </td>
                                    <td class="p-3 text-center">
                                        <span
                                            class="inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-xs font-medium <?= $statusColors[$status] ?? '' ?>">
                                            <i class="fas <?= $statusIcons[$status] ?? '' ?> text-[0.6rem]"></i>
                                            <?= $p('admin_ad_status_' . $status) ?>
                                        </span>
                                    </td>
                                    <td class="p-3 text-center text-xs text-dim">
                                        <?php if ($ad->startDate > 0 || $ad->endDate > 0): ?>
                                            <?php if ($ad->startDate > 0): ?>
                                                <span title="<?= $p('admin_ad_start') ?>"><?= date('M j, Y', $ad->startDate) ?></span>
                                            <?php else: ?>
                                                <span>—</span>
                                            <?php endif; ?>
                                            <span class="mx-1">→</span>
                                            <?php if ($ad->endDate > 0): ?>
                                                <span title="<?= $p('admin_ad_end') ?>"
                                                    class="<?= $ad->isExpired() ? 'text-red-400' : '' ?>"><?= date('M j, Y', $ad->endDate) ?></span>
                                            <?php else: ?>
                                                <span>∞</span>
                                            <?php endif; ?>
                                        <?php else: ?>
                                            <span class="opacity-40">∞ <?= $p('admin_ad_status_active') ?></span>
                                        <?php endif; ?>
                                    </td>
                                    <td class="p-3 text-center font-mono text-xs">
                                        <?= $e((string) $ad->displayOrder) ?>
                                    </td>
                                    <td class="p-3 text-center">
                                        <form method="post" action="/admin/advertisements/<?= $e((string) $ad->id) ?>/toggle"
                                            class="inline">
                                            <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
                                            <button type="submit"
                                                class="text-lg <?= $ad->active ? 'text-green-400' : 'text-gray-500' ?> hover:scale-110 transition-transform">
                                                <i class="fas fa-<?= $ad->active ? 'toggle-on' : 'toggle-off' ?>"></i>
                                            </button>
                                        </form>
                                    </td>
                                    <td class="p-3 text-right">
                                        <div class="flex items-center justify-end gap-2">
                                            <a href="/admin/advertisements/<?= $e((string) $ad->id) ?>/edit"
                                                class="btn btn-ghost btn-sm"><i class="fas fa-pen-to-square"></i></a>
                                            <form method="post" action="/admin/advertisements/<?= $e((string) $ad->id) ?>/delete"
                                                class="inline"
                                                onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_ad_confirm_delete') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                                <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
                                                <button type="submit"
                                                    class="btn btn-ghost btn-sm text-red-400 hover:text-red-300"><i
                                                        class="fas fa-trash"></i></button>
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