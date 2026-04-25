<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('auth_reset_password_title') ?? 'Reset Password'; </rax:php>

<div class="flex items-center justify-center rbs7-8c962f28">
    <div class="w-full max-w-md">
        <div class="rounded-2xl p-8 rbs7-02216ee2"
           >
            <div class="text-center mb-6">
                <div class="w-16 h-16 mx-auto rounded-full flex items-center justify-center mb-4 rbs7-1c08dc5f"
                   >
                    <i class="fas fa-lock-open text-2xl rbs7-035cc887"></i>
                </div>
                <h1 class="text-xl font-semibold mb-1 rbs7-7bb0102d">
                    <?= $p('auth_reset_password_title') ?>
                </h1>
                <p class="text-sm rbs7-8c2f1735">
                    <?= $p('auth_reset_password_desc') ?>
                </p>
            </div>

            <?php if (!empty($success)): ?>
                <div class="rounded-xl p-4 mb-4 rbs7-9a68c6a0"
                   >
                    <div class="flex items-center gap-2">
                        <i class="fas fa-check-circle rbs7-6e17958f"></i>
                        <p class="text-sm rbs7-6e17958f">
                            <?= $p('auth_reset_password_success') ?>
                        </p>
                    </div>
                </div>
                <div class="text-center">
                    <a href="/login" class="btn btn-primary">
                        <?= $p('auth_login_now') ?>
                    </a>
                </div>
            <?php else: ?>

                <?php if (!empty($errors)): ?>
                    <div class="rounded-xl p-4 mb-4 rbs7-f8f55e0d"
                       >
                        <?php foreach ((array) $errors as $err): ?>
                            <div class="flex items-center gap-2">
                                <i class="fas fa-exclamation-circle rbs7-a7ceb264"></i>
                                <p class="text-sm rbs7-a7ceb264">
                                    <?= htmlspecialchars($err) ?>
                                </p>
                            </div>
                        <?php endforeach; ?>
                    </div>
                <?php endif; ?>

                <form action="/reset-password" method="post" class="space-y-4">
                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                    <input type="hidden" name="token" value="<?= htmlspecialchars($token ?? '') ?>">

                    <div>
                        <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                            <?= $p('auth_new_password') ?>
                        </label>
                        <div class="relative">
                            <input type="password" name="password" id="pw1" required
                                placeholder="<?= $p('auth_new_password_placeholder') ?>"
                                class="w-full h-11 px-4 pr-10 rounded-lg text-sm outline-none rbs7-c8793664"
                               
                                onfocus="this.style.borderColor='var(--primary)'"
                                onblur="this.style.borderColor='var(--border)'">
                            <button type="button" class="absolute right-3 top-1/2 -translate-y-1/2 rbs7-a8fb4539"
                               
                                onclick="var i=document.getElementById('pw1');i.type=i.type==='password'?'text':'password'">
                                <i class="fas fa-eye rbs7-8b8072bf"></i>
                            </button>
                        </div>
                    </div>

                    <div>
                        <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                            <?= $p('auth_confirm_password') ?>
                        </label>
                        <input type="password" name="password_confirmation" required
                            placeholder="<?= $p('auth_confirm_password_placeholder') ?>"
                            class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                           
                            onfocus="this.style.borderColor='var(--primary)'"
                            onblur="this.style.borderColor='var(--border)'">
                    </div>

                    <button type="submit" class="btn btn-primary w-full rbs7-7df2a9a2">
                        <i class="fas fa-check mr-1.5"></i>
                        <?= $p('auth_reset_password_submit') ?>
                    </button>
                </form>
            <?php endif; ?>
        </div>
    </div>
</div>