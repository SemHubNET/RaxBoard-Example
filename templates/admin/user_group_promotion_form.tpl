<rax:extends template="admin/layout" />

<rax:php>
$isEdit = isset($promotion) && $promotion !== null;
$pageTitle = $isEdit ? $p('admin_promotion.edit_title') : $p('admin_promotion.add_title');
$adminPage = 'user-group-promotions';
</rax:php>

<div class="max-w-3xl mx-auto">
    <div class="flex items-center gap-3 mb-4">
        <a href="/admin/user-group-promotions" class="text-dim hover:text-white transition-colors">
            <i class="fas fa-arrow-left"></i>
        </a>
        <h2 class="text-lg font-bold text-white"><?= $isEdit ? $p('admin_promotion.edit_title') : $p('admin_promotion.add_title') ?></h2>
    </div>

    <form action="/admin/user-group-promotions/save" method="POST"
        class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6 space-y-5">

        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <?php if ($isEdit): ?>
            <input type="hidden" name="id" value="<?= $promotion->id ?>">
        <?php endif; ?>

        <!-- Title -->
        <div>
            <label class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_promotion.field_title') ?> <span class="text-red-400">*</span></label>
            <input type="text" name="title" class="form-control" required maxlength="100"
                value="<?= $e($isEdit ? $promotion->title : '') ?>"
                placeholder="e.g. Auto-promote active users">
        </div>

        <!-- Active -->
        <div class="flex items-center gap-3">
            <label class="toggle-switch">
                <input type="hidden" name="active" value="0">
                <input type="checkbox" name="active" value="1"
                    <?= (!$isEdit || $promotion->active) ? 'checked' : '' ?>>
                <span class="toggle-track"></span>
                <span class="toggle-label"><?= $p('admin_promotion.field_active') ?></span>
            </label>
        </div>

        <!-- Target User Groups -->
        <div>
            <label class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_promotion.field_target_groups') ?> <span class="text-red-400">*</span></label>
            <div class="grid grid-cols-2 md:grid-cols-3 gap-2">
                <?php foreach ($groups ?? [] as $gid => $gtitle): ?>
                <label class="flex items-center gap-2 p-2 rounded hover:bg-white/5 cursor-pointer">
                    <input type="checkbox" name="extra_user_group_ids[]" value="<?= $gid ?>"
                        class="rounded border-gray-500 text-indigo-500 focus:ring-indigo-500"
                        <?= ($isEdit && in_array($gid, $promotion->extraUserGroupIds)) ? 'checked' : '' ?>>
                    <span class="text-sm text-white"><?= $e($gtitle) ?></span>
                </label>
                <?php endforeach; ?>
            </div>
            <p class="text-[0.65rem] text-dim/60 mt-1"><?= $p('admin_promotion.target_help') ?></p>
        </div>

        <hr class="border-[var(--color-border-dark)]">

        <!-- User Criteria -->
        <h3 class="text-sm font-bold text-white flex items-center gap-2">
            <i class="fas fa-filter text-amber-400 text-xs"></i>
            <?= $p('admin_promotion.criteria_section') ?>
        </h3>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
            <!-- Message Count -->
            <div>
                <label class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5">
                    <i class="fas fa-comment text-[0.6rem] text-indigo-400 mr-1"></i>
                    <?= $p('admin_promotion.min_messages') ?>
                </label>
                <input type="number" name="user_criteria[message_count]" class="form-control" min="0"
                    value="<?php
                        $mc = $isEdit ? ($promotion->userCriteria['message_count'] ?? '') : '';
                        echo $e(is_array($mc) ? ($mc[1] ?? $mc[0] ?? '') : $mc);
                    ?>"
                    placeholder="e.g. 10">
            </div>

            <!-- Days Registered -->
            <div>
                <label class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5">
                    <i class="fas fa-calendar text-[0.6rem] text-green-400 mr-1"></i>
                    <?= $p('admin_promotion.min_days') ?>
                </label>
                <input type="number" name="user_criteria[days_registered]" class="form-control" min="0"
                    value="<?php
                        $dr = $isEdit ? ($promotion->userCriteria['days_registered'] ?? '') : '';
                        echo $e(is_array($dr) ? ($dr[1] ?? $dr[0] ?? '') : $dr);
                    ?>"
                    placeholder="e.g. 30">
            </div>

            <!-- Reaction Score -->
            <div>
                <label class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5">
                    <i class="fas fa-heart text-[0.6rem] text-pink-400 mr-1"></i>
                    <?= $p('admin_promotion.min_reactions') ?>
                </label>
                <input type="number" name="user_criteria[reaction_score]" class="form-control" min="0"
                    value="<?php
                        $rs = $isEdit ? ($promotion->userCriteria['reaction_score'] ?? '') : '';
                        echo $e(is_array($rs) ? ($rs[1] ?? $rs[0] ?? '') : $rs);
                    ?>"
                    placeholder="e.g. 50">
            </div>

            <!-- Trophy Points -->
            <div>
                <label class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5">
                    <i class="fas fa-trophy text-[0.6rem] text-amber-400 mr-1"></i>
                    <?= $p('admin_promotion.min_trophies') ?>
                </label>
                <input type="number" name="user_criteria[trophy_points]" class="form-control" min="0"
                    value="<?php
                        $tp = $isEdit ? ($promotion->userCriteria['trophy_points'] ?? '') : '';
                        echo $e(is_array($tp) ? ($tp[1] ?? $tp[0] ?? '') : $tp);
                    ?>"
                    placeholder="e.g. 100">
            </div>
        </div>

        <!-- Actions -->
        <div class="flex items-center justify-end gap-3 pt-3 border-t border-[var(--color-border-dark)]">
            <a href="/admin/user-group-promotions" class="btn btn-sm text-dim hover:text-white"><?= $p('admin_promotion.cancel') ?></a>
            <button type="submit" class="btn btn-primary btn-sm">
                <i class="fas fa-save mr-1"></i> <?= $p('admin_promotion.save') ?>
            </button>
        </div>
    </form>
</div>
