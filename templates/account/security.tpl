<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('settings_security'); $activePage = 'security'; </rax:php>

<style>
    .rax-toggle {
        position: relative;
        width: 44px;
        height: 24px;
        cursor: pointer;
    }

    .rax-toggle input {
        opacity: 0;
        width: 0;
        height: 0;
    }

    .rax-toggle .slider {
        position: absolute;
        inset: 0;
        border-radius: 12px;
        background: var(--muted);
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .rax-toggle .slider::before {
        content: '';
        position: absolute;
        height: 18px;
        width: 18px;
        left: 3px;
        top: 3px;
        border-radius: 50%;
        background: #fff;
        transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        box-shadow: 0 1px 3px rgba(0, 0, 0, 0.15);
    }

    .rax-toggle input:checked+.slider {
        background: var(--primary);
    }

    .rax-toggle input:checked+.slider::before {
        transform: translateX(20px);
    }
</style>

<div class="flex gap-8 rbs7-b1d9891f">
    <?php $activePage = 'security'; ?>
    <rax:include template="partials/account_sidebar" />

    <div class="flex-1 min-w-0">
        <div class="mb-6">
            <h1 class="text-2xl font-semibold mb-1 rbs7-7bb0102d"><?= $p('settings_security') ?>
            </h1>
            <p class="text-sm rbs7-8c2f1735"><?= $p('security_page_desc') ?></p>
        </div>

        <!-- Flash Messages -->
        <?php if (!empty($success)): ?>
            <div class="rounded-xl p-4 mb-6 flex items-center gap-3 rbs7-9ac95e07"
               >
                <div class="w-8 h-8 rounded-full flex items-center justify-center shrink-0 rbs7-18767fcb"
                   ><i class="fas fa-check text-white rbs7-2115502d"></i>
                </div>
                <p class="text-sm font-medium rbs7-6e17958f">
                    <?= htmlspecialchars(is_string($success) ? $success : $p('security_password_updated')) ?>
                </p>
            </div>
        <?php endif; ?>
        <?php if (!empty($errors)): ?>
            <div class="rounded-xl p-4 mb-6 rbs7-2a4aad68"
               >
                <?php foreach ((array) $errors as $err): ?>
                    <p class="text-sm flex items-center gap-2 rbs7-a7ceb264"><i
                            class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($err) ?></p>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>

        <div class="space-y-6">
            <!-- Change Password -->
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
               >
                <div class="px-6 py-4 flex items-center gap-2 rbs7-fedef8fa">
                    <i class="fas fa-key rbs7-287993c1"></i>
                    <h3 class="font-semibold text-sm rbs7-7bb0102d">
                        <?= $p('security_change_password') ?>
                    </h3>
                </div>
                <form action="/account/password" method="post" class="p-6 space-y-5">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

                    <div>
                        <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d"
                           ><?= $p('security_current_password') ?></label>
                        <div class="relative" x-data="{ show: false }">
                            <input :type="show ? 'text' : 'password'" name="current_password" required
                                class="w-full h-11 px-4 pr-10 rounded-lg text-sm outline-none transition-all rbs7-c8793664"
                               
                                onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 3px color-mix(in srgb, var(--primary) 10%, transparent)'"
                                onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                            <button type="button" @click="show = !show"
                                class="absolute right-3 top-1/2 -translate-y-1/2 rbs7-a8fb4539"
                               >
                                <i class="fas rbs7-8b8072bf" :class="show ? 'fa-eye-slash' : 'fa-eye'"></i>
                            </button>
                        </div>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                        <div>
                            <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d"
                               ><?= $p('security_new_password') ?></label>
                            <input type="password" name="new_password" required minlength="8"
                                class="w-full h-11 px-4 rounded-lg text-sm outline-none transition-all rbs7-c8793664"
                               
                                onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 3px color-mix(in srgb, var(--primary) 10%, transparent)'"
                                onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                        </div>
                        <div>
                            <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d"
                               ><?= $p('security_confirm_password') ?></label>
                            <input type="password" name="new_password_confirmation" required minlength="8"
                                class="w-full h-11 px-4 rounded-lg text-sm outline-none transition-all rbs7-c8793664"
                               
                                onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 3px color-mix(in srgb, var(--primary) 10%, transparent)'"
                                onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                        </div>
                    </div>

                    <div class="flex justify-end pt-2">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-lock mr-1.5"></i> <?= $p('security_update_password') ?>
                        </button>
                    </div>
                </form>
            </div>

            <!-- Two-Factor Authentication -->
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
               >
                <div class="px-6 py-4 flex items-center gap-2 rbs7-fedef8fa">
                    <i class="fas fa-shield-alt rbs7-287993c1"></i>
                    <h3 class="font-semibold text-sm rbs7-7bb0102d"><?= $p('security_2fa_title') ?>
                    </h3>
                </div>
                <div class="p-6">
                    <div class="flex items-start gap-4">
                        <div class="w-12 h-12 rounded-xl flex items-center justify-center shrink-0"
                            style="background: color-mix(in srgb, <?= ($tfaEnabled ?? false) ? 'var(--success)' : 'var(--warning)' ?> 10%, transparent);">
                            <i class="fas <?= ($tfaEnabled ?? false) ? 'fa-check-shield' : 'fa-exclamation-triangle' ?>"
                                style="color: <?= ($tfaEnabled ?? false) ? 'var(--success)' : 'var(--warning)' ?>; font-size: 1.1rem;"></i>
                        </div>
                        <div class="flex-1">
                            <div class="flex items-center gap-3 mb-1">
                                <span class="font-medium text-sm rbs7-7bb0102d"
                                   ><?= $p('security_2fa_title') ?></span>
                                <?php if ($tfaEnabled ?? false): ?>
                                    <span class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium rbs7-3accd11f"
                                       >
                                        <i class="fas fa-check mr-1 rbs7-04117789"></i>
                                        <?= $p('security_2fa_active') ?>
                                    </span>
                                <?php else: ?>
                                    <span class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium rbs7-66f21da4"
                                       >
                                        <?= $p('security_2fa_inactive') ?>
                                    </span>
                                <?php endif; ?>
                            </div>
                            <p class="text-sm mb-4 rbs7-8c2f1735">
                                <?= $p('security_2fa_desc') ?>
                            </p>
                            <?php if ($tfaEnabled ?? false): ?>
                                <form action="/account/two-factor/disable" method="post" class="inline"
                                    onsubmit="return confirm('<?= $p('security_2fa_disable_confirm') ?>')">
                                    <input type="hidden" name="_csrf_token"
                                        value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <button type="submit" class="btn text-sm rbs7-5a43f9f2"
                                       >
                                        <i class="fas fa-times mr-1.5"></i> <?= $p('security_2fa_disable') ?>
                                    </button>
                                </form>
                            <?php else: ?>
                                <form action="/account/two-factor/enable" method="post" class="inline">
                                    <input type="hidden" name="_csrf_token"
                                        value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <button type="submit" class="btn btn-primary text-sm">
                                        <i class="fas fa-shield-alt mr-1.5"></i> <?= $p('security_2fa_enable') ?>
                                    </button>
                                </form>
                            <?php endif; ?>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Active Sessions Info -->
            <div class="rounded-xl p-5 rbs7-55aa0bb4"
               >
                <div class="flex items-center gap-3">
                    <i class="fas fa-info-circle rbs7-035cc887"></i>
                    <p class="text-sm rbs7-7bb0102d"><?= $p('security_session_info') ?></p>
                </div>
            </div>
        </div>
    </div>
</div>