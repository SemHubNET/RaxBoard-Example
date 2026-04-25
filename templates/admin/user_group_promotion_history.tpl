<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_promotion.history_title'); $adminPage = 'user-group-promotions'; </rax:php>

<!-- Header -->
<div class="flex items-center justify-between mb-4">
    <div class="flex items-center gap-3">
        <a href="/admin/user-group-promotions" class="text-dim hover:text-white transition-colors">
            <i class="fas fa-arrow-left"></i>
        </a>
        <h2 class="text-lg font-bold text-white"><?= $p('admin_promotion.history_title') ?></h2>
    </div>
</div>

<!-- Filters -->
<form action="/admin/user-group-promotions/history" method="GET"
    class="flex flex-wrap gap-3 mb-4 bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-lg p-3">
    <input type="number" name="user_id" class="form-control w-40 text-sm" placeholder="<?= $p('admin_user_id') ?>"
        value="<?= $e($filterUserId ?? '') ?>">
    <input type="number" name="promotion_id" class="form-control w-40 text-sm"
        placeholder="<?= $p('admin_promotion_id') ?>" value="<?= $e($filterPromotionId ?? '') ?>">
    <button type="submit" class="btn btn-primary btn-sm">
        <i class="fas fa-filter mr-1"></i> <?= $p('admin_promotion.filter') ?>
    </button>
    <?php if ($filterUserId || $filterPromotionId): ?>
        <a href="/admin/user-group-promotions/history"
            class="btn btn-sm text-dim hover:text-white"><?= $p('admin_promotion.clear') ?></a>
    <?php endif; ?>
</form>

<!-- History Table -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)]">
                    <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_promotion.col_user') ?>
                    </th>
                    <th class="text-left px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_promotion.col_promotion') ?>
                    </th>
                    <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_promotion.col_state') ?>
                    </th>
                    <th class="text-center px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_promotion.col_date') ?>
                    </th>
                    <th class="text-right px-4 py-2.5 text-[0.65rem] font-bold uppercase tracking-wider text-dim">
                        <?= $p('admin_promotion.col_actions') ?>
                    </th>
                </tr>
            </thead>
            <tbody class="divide-y divide-[var(--color-border-dark)]">
                <rax:if is="isset($items) && count($items) > 0">
                    <rax:foreach loop="$items as $item">
                        <tr class="hover:bg-[rgba(99,102,241,0.04)] transition-colors">
                            <td class="px-4 py-2.5 text-sm">
                                <span class="text-white">
                                    <?= $e($item['username'] ?? 'User #' . $item['user_id']) ?>
                                </span>
                                <span class="text-dim text-xs ml-1">#<?= (int) $item['user_id'] ?></span>
                            </td>
                            <td class="px-4 py-2.5 text-sm text-dim">
                                <?= $e($item['promotion_title'] ?? 'Promotion #' . $item['promotion_id']) ?>
                            </td>
                            <td class="text-center px-4 py-2.5">
                                <?php
                                $stateColors = [
                                    'active' => 'bg-green-500/15 text-green-300',
                                    'manual' => 'bg-blue-500/15 text-blue-300',
                                    'disabled' => 'bg-red-500/15 text-red-300',
                                    'revoked' => 'bg-yellow-500/15 text-yellow-300',
                                ];
                                $stateColor = $stateColors[$item['promotion_state']] ?? 'bg-gray-500/15 text-gray-300';
                                ?>
                                <span class="px-1.5 py-0.5 text-[0.6rem] rounded font-bold <?= $stateColor ?>">
                                    <?= strtoupper($item['promotion_state']) ?>
                                </span>
                            </td>
                            <td class="text-center px-4 py-2.5 text-sm text-dim">
                                <?= $e($item['promotion_date'] ?? '—') ?>
                            </td>
                            <td class="text-right px-4 py-2.5">
                                <?php if ($item['promotion_state'] !== 'disabled'): ?>
                                    <form action="/admin/user-group-promotions/manual" method="POST" class="inline">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <input type="hidden" name="promotion_id" value="<?= (int) $item['promotion_id'] ?>">
                                        <input type="hidden" name="user_id" value="<?= (int) $item['user_id'] ?>">
                                        <input type="hidden" name="action" value="disable">
                                        <button type="submit"
                                            class="p-1.5 rounded hover:bg-red-500/10 text-dim hover:text-red-400 transition-colors text-xs"
                                            title="<?= $p('admin_promotion.disable_tooltip') ?>">
                                            <i class="fas fa-ban"></i>
                                        </button>
                                    </form>
                                <?php endif; ?>
                                <?php if ($item['promotion_state'] === 'disabled'): ?>
                                    <form action="/admin/user-group-promotions/manual" method="POST" class="inline">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <input type="hidden" name="promotion_id" value="<?= (int) $item['promotion_id'] ?>">
                                        <input type="hidden" name="user_id" value="<?= (int) $item['user_id'] ?>">
                                        <input type="hidden" name="action" value="demote">
                                        <button type="submit"
                                            class="p-1.5 rounded hover:bg-green-500/10 text-dim hover:text-green-400 transition-colors text-xs"
                                            title="<?= $p('admin_promotion.reenable_tooltip') ?>">
                                            <i class="fas fa-undo"></i>
                                        </button>
                                    </form>
                                <?php endif; ?>
                            </td>
                        </tr>
                    </rax:foreach>
                    <rax:else />
                    <tr>
                        <td colspan="5" class="text-center py-8 text-dim text-sm">
                            <?= $p('admin_promotion.no_history') ?>
                        </td>
                    </tr>
                </rax:if>
            </tbody>
        </table>
    </div>

    <!-- Pagination -->
    <?php if (($total ?? 0) > ($perPage ?? 20)): ?>
        <div class="flex items-center justify-center gap-2 p-4 border-t border-[var(--color-border-dark)]">
            <?php
            $totalPages = ceil($total / $perPage);
            $params = [];
            if ($filterUserId)
                $params['user_id'] = $filterUserId;
            if ($filterPromotionId)
                $params['promotion_id'] = $filterPromotionId;
            ?>
            @for($i = 1; $i <= $totalPages; $i++) <?php $params['page'] = $i; ?> <a
                href="/admin/user-group-promotions/history?<?= http_build_query($params) ?>"
                class="px-3 py-1 rounded text-sm <?= $i === ($page ?? 1) ? 'bg-indigo-500 text-white' : 'text-dim hover:text-white hover:bg-white/5' ?>">
                <?= $i ?>
                </a>
                @endfor
        </div>
    <?php endif; ?>
</div>