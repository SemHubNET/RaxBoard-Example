<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('settings_upgrades'); $activePage = 'upgrades'; </rax:php>

<div class="flex gap-8 rbs7-b1d9891f">
    <?php $activePage = 'upgrades'; ?>
    <rax:include template="partials/account_sidebar" />

    <div class="flex-1 min-w-0">
        <div class="mb-6">
            <h1 class="text-2xl font-semibold mb-1 rbs7-7bb0102d"><?= $p('settings_upgrades') ?>
            </h1>
            <p class="text-sm rbs7-8c2f1735"><?= $p('upgrades_page_desc') ?></p>
        </div>

        <!-- Active Upgrades -->
        <?php if (!empty($active)): ?>
            <div class="mb-6">
                <h2 class="text-sm font-semibold mb-3 flex items-center gap-2 rbs7-7bb0102d">
                    <i class="fas fa-check-circle rbs7-3752ac33"></i>
                    <?= $p('upgrade_active') ?>
                </h2>
                <div class="space-y-3">
                    <?php foreach ($active as $upg): ?>
                        <div class="rounded-xl p-5 flex items-center gap-4 rbs7-b39251f3"
                           >
                            <div class="w-12 h-12 rounded-xl flex items-center justify-center shrink-0 rbs7-3b2eefff"
                               >
                                <i class="fas fa-gem text-lg rbs7-6e17958f"></i>
                            </div>
                            <div class="flex-1 min-w-0">
                                <div class="font-semibold text-sm rbs7-7bb0102d">
                                    <?= htmlspecialchars($upg['title'] ?? '') ?>
                                </div>
                                <?php if (!empty($upg['description'])): ?>
                                    <p class="text-xs mt-0.5 rbs7-8c2f1735">
                                        <?= htmlspecialchars($upg['description']) ?>
                                    </p>
                                <?php endif; ?>
                                <?php if (!empty($upg['end_date'])): ?>
                                    <p class="text-xs mt-1 rbs7-8c2f1735">
                                        <i class="fas fa-clock mr-1"></i>
                                        Expires:
                                        <?= date('M j, Y', is_numeric($upg['end_date']) ? (int) $upg['end_date'] : strtotime($upg['end_date'])) ?>
                                    </p>
                                <?php endif; ?>
                            </div>
                            <span class="inline-flex items-center px-2.5 py-1 rounded-full text-xs font-bold shrink-0 rbs7-cd6374d2"
                               >
                                <i class="fas fa-check mr-1 rbs7-04117789"></i> <?= $p('upgrade_active_label') ?>
                            </span>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
        <?php endif; ?>

        <!-- Available Upgrades -->
        <?php if (!empty($available)): ?>
            <div>
                <h2 class="text-sm font-semibold mb-3 flex items-center gap-2 rbs7-7bb0102d">
                    <i class="fas fa-store rbs7-287993c1"></i>
                    <?= $p('upgrade_available') ?>
                </h2>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <?php foreach ($available as $upg): ?>
                        <div class="rounded-xl overflow-hidden transition-all rbs7-b2d3daea"
                           
                            onmouseover="this.style.borderColor='var(--primary)';this.style.boxShadow='0 4px 20px color-mix(in srgb, var(--primary) 10%, transparent)'"
                            onmouseout="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                            <div class="p-5">
                                <div class="w-10 h-10 rounded-xl flex items-center justify-center mb-3 rbs7-61124ab3"
                                   >
                                    <i class="fas fa-gem rbs7-035cc887"></i>
                                </div>
                                <h3 class="font-semibold text-sm mb-1 rbs7-7bb0102d">
                                    <?= htmlspecialchars($upg['title'] ?? '') ?>
                                </h3>
                                <?php if (!empty($upg['description'])): ?>
                                    <p class="text-xs mb-3 rbs7-8c2f1735">
                                        <?= htmlspecialchars($upg['description']) ?>
                                    </p>
                                <?php endif; ?>
                                <div class="flex items-end justify-between">
                                    <?php if (!empty($upg['cost'])): ?>
                                        <div>
                                            <span class="text-lg font-bold rbs7-7bb0102d"
                                               >$<?= number_format((float) $upg['cost'], 2) ?></span>
                                            <?php if (!empty($upg['length_unit'])): ?>
                                                <span class="text-xs rbs7-8c2f1735">/
                                                    <?= htmlspecialchars($upg['length_unit']) ?></span>
                                            <?php endif; ?>
                                        </div>
                                    <?php endif; ?>
                                    <form action="/account/upgrades/<?= (int) ($upg['id'] ?? 0) ?>/purchase" method="post">
                                        <input type="hidden" name="_csrf_token"
                                            value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                        <button type="submit" class="btn btn-primary text-xs px-4 py-2">
                                            <i class="fas fa-shopping-cart mr-1"></i> <?= $p('upgrade_purchase') ?>
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
        <?php endif; ?>

        <!-- Empty State -->
        <?php if (empty($active) && empty($available)): ?>
            <div class="text-center py-20 rounded-xl rbs7-b2d3daea">
                <div class="w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4 rbs7-9d8bb9e0"
                   >
                    <i class="fas fa-gem text-2xl rbs7-cab00454"></i>
                </div>
                <h3 class="font-semibold mb-2 rbs7-7bb0102d"><?= $p('upgrade_none_available') ?></h3>
                <p class="text-sm rbs7-8c2f1735"><?= $p('upgrade_none_desc') ?></p>
            </div>
        <?php endif; ?>
    </div>
</div>