<rax:extends template="layouts/main" />
<rax:php> $pageTitle = 'Account Banned'; </rax:php>

<div class="flex items-center justify-center rbs7-8c962f28">
    <div class="text-center max-w-lg mx-auto">
        <div class="mb-6">
            <div class="w-24 h-24 mx-auto rounded-full flex items-center justify-center rbs7-7e92767b"
               >
                <i class="fas fa-gavel text-4xl rbs7-3864c82d"></i>
            </div>
        </div>
        <h2 class="text-xl font-semibold mb-3 rbs7-a7ceb264">
            <?= $p('error_banned_title') ?>
        </h2>

        <div class="rounded-xl p-6 mb-6 text-left rbs7-b2d3daea">
            <div class="space-y-4">
                <?php if (!empty($banReason)): ?>
                    <div>
                        <div class="text-xs font-semibold mb-1 rbs7-bc78d967"
                           >
                            <?= $p('error_banned_reason') ?>
                        </div>
                        <p class="text-sm rbs7-7bb0102d">
                            <?= htmlspecialchars($banReason) ?>
                        </p>
                    </div>
                <?php endif; ?>
                <div class="flex gap-6">
                    <div>
                        <div class="text-xs font-semibold mb-1 rbs7-bc78d967"
                           >
                            <?= $p('error_banned_by') ?>
                        </div>
                        <p class="text-sm rbs7-7bb0102d">
                            <?= htmlspecialchars($bannedBy ?? 'System') ?>
                        </p>
                    </div>
                    <div>
                        <div class="text-xs font-semibold mb-1 rbs7-bc78d967"
                           >
                            <?= $p('error_banned_date') ?>
                        </div>
                        <p class="text-sm rbs7-7bb0102d">
                            <?= ($banDate ?? 0) > 0 ? date('M j, Y', (int) $banDate) : '—' ?>
                        </p>
                    </div>
                </div>
                <div>
                    <div class="text-xs font-semibold mb-1 rbs7-bc78d967"
                       >
                        <?= $p('error_banned_duration') ?>
                    </div>
                    <p class="text-sm font-semibold"
                        style="color: <?= ($isPermanent ?? false) ? 'var(--danger)' : 'var(--warning)' ?>;">
                        <?php if ($isPermanent ?? false): ?>
                            <i class="fas fa-infinity mr-1"></i>
                            <?= $p('error_banned_permanent') ?>
                        <?php else: ?>
                            <i class="fas fa-clock mr-1"></i>
                            <?= htmlspecialchars($banRemaining ?? '') ?>
                        <?php endif; ?>
                    </p>
                </div>
            </div>
        </div>

        <a href="/logout" class="btn rbs7-498a8d77"
           >
            <i class="fas fa-right-from-bracket mr-1.5"></i>
            <?= $p('error_banned_logout') ?>
        </a>
    </div>
</div>