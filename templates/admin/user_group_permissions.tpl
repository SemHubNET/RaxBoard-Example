<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_usergroup.permissions_title') . ': ' . $e($group->title); $adminPage = 'user-groups';
</rax:php>

<div class="mx-auto" x-data="{ expandedCats: {} }">
    <!-- Header -->
    <div class="flex items-center justify-between mb-4">
        <div class="flex items-center gap-3">
            <a href="/admin/user-groups/<?= $group->id ?>/edit"
                class="w-8 h-8 rounded-lg bg-white/5 hover:bg-white/10 flex items-center justify-center text-dim hover:text-white transition-all">
                <i class="fas fa-arrow-left text-xs"></i>
            </a>
            <div>
                <h2 class="text-base font-bold text-white flex items-center gap-2">
                    <i class="fas fa-shield-halved text-indigo-400 text-sm"></i>
                    <?= $p('admin_usergroup.permissions_title') ?>
                </h2>
                <p class="text-[0.65rem] text-dim"><?= $e($group->title) ?></p>
            </div>
        </div>
        <div class="flex gap-2">
            <button type="button" @click="Object.keys(expandedCats).length ? expandedCats = {} : (<?php
            $catKeys = array_keys($definitions ?? []);
            echo "expandedCats = {" . implode(',', array_map(fn($k) => "'{$k}':true", $catKeys)) . "}";
            ?>)" class="btn btn-sm bg-white/5 text-dim hover:text-white border border-white/10 hover:border-white/20">
                <i class="fas fa-arrows-up-down text-[0.6rem] mr-1"></i>
                <span class="text-[0.65rem]">Toggle All</span>
            </button>
        </div>
    </div>

    <?php if (!empty($_GET['saved'])): ?>
        <div
            class="bg-green-500/10 border border-green-500/30 rounded-lg px-3 py-2.5 mb-4 text-green-300 text-xs flex items-center gap-2">
            <i class="fas fa-check-circle"></i> <?= $p('admin_usergroup.permissions_saved') ?>
        </div>
    <?php endif; ?>

    <form action="/admin/user-groups/<?= $group->id ?>/permissions/save" method="POST">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <input type="hidden" name="group_id" value="<?= $group->id ?>">

        <?php
        $catIcons = [
            'general' => 'fa-globe',
            'forum' => 'fa-comments',
            'thread' => 'fa-message',
            'post' => 'fa-pen-to-square',
            'user' => 'fa-user-gear',
            'admin' => 'fa-shield-halved',
            'moderation' => 'fa-gavel',
            'conversation' => 'fa-envelope',
            'profilePost' => 'fa-id-card',
            'signature' => 'fa-pen-fancy',
            'bookmark' => 'fa-bookmark',
        ];
        $catColors = [
            'general' => 'indigo',
            'forum' => 'blue',
            'thread' => 'sky',
            'post' => 'cyan',
            'user' => 'violet',
            'admin' => 'amber',
            'moderation' => 'orange',
            'conversation' => 'emerald',
            'profilePost' => 'pink',
            'signature' => 'rose',
            'bookmark' => 'yellow',
        ];
        ?>

        <div class="space-y-2">
            <?php foreach ($definitions ?? [] as $category => $perms): ?>
                <?php
                $icon = $catIcons[$category] ?? 'fa-key';
                $color = $catColors[$category] ?? 'indigo';
                $catPhrase = $p('admin_usergroup.cat_' . $category);
                $allowCount = 0;
                $denyCount = 0;
                foreach ($perms as $pp) {
                    $v = $values[$pp['permission_key']] ?? 'unset';
                    if ($v === 'allow')
                        $allowCount++;
                    if ($v === 'deny')
                        $denyCount++;
                }
                ?>
                <div
                    class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
                    <!-- Collapsible Category Header -->
                    <button type="button" @click="expandedCats['<?= $category ?>'] = !expandedCats['<?= $category ?>']"
                        class="w-full flex items-center gap-3 px-4 py-2.5 hover:bg-white/[0.02] transition-colors text-left">
                        <i class="fas <?= $icon ?> text-<?= $color ?>-400 text-xs w-4 text-center"></i>
                        <span class="text-xs font-bold text-white flex-1"><?= $e($catPhrase) ?></span>
                        <!-- Stats badges -->
                        <span class="text-[0.55rem] text-dim bg-white/5 px-1.5 py-0.5 rounded"><?= count($perms) ?></span>
                        <?php if ($allowCount): ?>
                            <span class="text-[0.55rem] text-green-400 bg-green-500/10 px-1.5 py-0.5 rounded"><?= $allowCount ?>
                                ✓</span>
                        <?php endif; ?>
                        <?php if ($denyCount): ?>
                            <span class="text-[0.55rem] text-red-400 bg-red-500/10 px-1.5 py-0.5 rounded"><?= $denyCount ?>
                                ✕</span>
                        <?php endif; ?>
                        <i class="fas fa-chevron-down text-dim text-[0.5rem] transition-transform"
                            :class="expandedCats['<?= $category ?>'] && 'rotate-180'"></i>
                    </button>

                    <!-- Permission Rows -->
                    <div x-show="expandedCats['<?= $category ?>']" x-collapse>
                        <div class="border-t border-[var(--color-border-dark)]">
                            <div
                                class="flex items-center px-4 py-1 bg-white/[0.015] border-b border-[var(--color-border-dark)]">
                                <div class="flex-1 rbs7-b5904fa8"
                                   >
                                    <?= $p('admin_usergroup.perm_permission') ?>
                                </div>
                                <div class="rbs7-caa722c7"
                                   >
                                    <?= $p('admin_usergroup.perm_allow') ?>
                                </div>
                                <div class="rbs7-0b88d1b3"
                                   >
                                    <?= $p('admin_usergroup.perm_deny') ?>
                                </div>
                                <div class="rbs7-0447fe08"
                                   >
                                    <?= $p('admin_usergroup.perm_unset') ?>
                                </div>
                            </div>

                            <?php foreach ($perms as $perm): ?>
                                <?php
                                $key = $perm['permission_key'];
                                $currentVal = $values[$key] ?? 'unset';
                                ?>
                                <div
                                    class="flex items-center px-4 py-1.5 border-b border-[var(--color-border-dark)] last:border-b-0 hover:bg-[rgba(99,102,241,0.03)] transition-colors">
                                    <div class="flex-1 min-w-0 pr-3">
                                        <span class="text-white/80 rbs7-8b685211"><?= $e($p('perm.' . $key)) ?></span>
                                        <?php if (!empty($perm['description'])): ?>
                                            <span
                                                class="text-dim/40 ml-2 rbs7-d9e14ae8"><?= $e($perm['description']) ?></span>
                                        <?php endif; ?>
                                    </div>
                                    <!-- Allow -->
                                    <div class="text-center rbs7-9ab095ba">
                                        <label
                                            class="inline-flex items-center justify-center w-6 h-6 rounded cursor-pointer transition-all">
                                            <input type="radio" name="permissions[<?= $e($key) ?>]" value="allow"
                                                class="w-3.5 h-3.5 text-green-500 focus:ring-green-500 focus:ring-1 border-gray-600 bg-transparent"
                                                <?= $currentVal === 'allow' ? 'checked' : '' ?>>
                                        </label>
                                    </div>
                                    <!-- Deny -->
                                    <div class="text-center rbs7-9ab095ba">
                                        <label
                                            class="inline-flex items-center justify-center w-6 h-6 rounded cursor-pointer transition-all">
                                            <input type="radio" name="permissions[<?= $e($key) ?>]" value="deny"
                                                class="w-3.5 h-3.5 text-red-500 focus:ring-red-500 focus:ring-1 border-gray-600 bg-transparent"
                                                <?= $currentVal === 'deny' ? 'checked' : '' ?>>
                                        </label>
                                    </div>
                                    <!-- Unset -->
                                    <div class="text-center rbs7-9ab095ba">
                                        <label
                                            class="inline-flex items-center justify-center w-6 h-6 rounded cursor-pointer transition-all">
                                            <input type="radio" name="permissions[<?= $e($key) ?>]" value="unset"
                                                class="w-3.5 h-3.5 text-gray-500 focus:ring-gray-500 focus:ring-1 border-gray-600 bg-transparent"
                                                <?= $currentVal === 'unset' ? 'checked' : '' ?>>
                                        </label>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>

        <!-- Sticky Save Bar -->
        <div
            class="sticky bottom-0 mt-4 -mx-4 px-4 py-3 bg-[var(--color-dark-bg)]/95 backdrop-blur-sm border-t border-[var(--color-border-dark)]">
            <div class="flex items-center justify-between">
                <p class="text-[0.6rem] text-dim">
                    <?= $e($group->title) ?> &mdash;
                    <?php $totalPerms = 0;
                    foreach ($definitions ?? [] as $ps)
                        $totalPerms += count($ps); ?>
                    <?= $totalPerms ?> <?= $p('admin_usergroup.perm_count') ?>
                </p>
                <div class="flex gap-2">
                    <a href="/admin/user-groups/<?= $group->id ?>/edit"
                        class="btn btn-sm text-dim hover:text-white"><?= $p('admin_usergroup.cancel') ?></a>
                    <button type="submit" class="btn btn-primary btn-sm">
                        <i class="fas fa-save mr-1"></i> <?= $p('admin_usergroup.save_permissions') ?>
                    </button>
                </div>
            </div>
        </div>
    </form>
</div>