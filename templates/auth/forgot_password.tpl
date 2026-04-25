<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('auth_forgot_password_title') ?? 'Forgot Password'; </rax:php>

<div class="flex items-center justify-center rbs7-8c962f28">
    <div class="w-full max-w-md">
        <div class="rounded-2xl p-8 rbs7-02216ee2"
           >
            <div class="text-center mb-6">
                <div class="w-16 h-16 mx-auto rounded-full flex items-center justify-center mb-4 rbs7-1c08dc5f"
                   >
                    <i class="fas fa-key text-2xl rbs7-035cc887"></i>
                </div>
                <h1 class="text-xl font-semibold mb-1 rbs7-7bb0102d">
                    <?= $p('auth_forgot_password_title') ?>
                </h1>
                <p class="text-sm rbs7-8c2f1735">
                    <?= $p('auth_forgot_password_desc') ?>
                </p>
            </div>

            <?php if (!empty($success)): ?>
                <div class="rounded-xl p-4 mb-4 rbs7-9a68c6a0"
                   >
                    <div class="flex items-center gap-2">
                        <i class="fas fa-check-circle rbs7-6e17958f"></i>
                        <p class="text-sm rbs7-6e17958f">
                            <?= $p('auth_forgot_password_success') ?>
                        </p>
                    </div>
                </div>
            <?php endif; ?>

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

            <form action="/forgot-password" method="post" class="space-y-4">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

                <div>
                    <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                        <?= $p('auth_email') ?>
                    </label>
                    <input type="email" name="email" required autofocus
                        placeholder="<?= $p('auth_email_placeholder') ?>"
                        class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                       
                        onfocus="this.style.borderColor='var(--primary)';this.style.boxShadow='0 0 0 2px rgba(59,130,246,0.15)'"
                        onblur="this.style.borderColor='var(--border)';this.style.boxShadow='none'">
                </div>

                <button type="submit" class="btn btn-primary w-full rbs7-7df2a9a2">
                    <i class="fas fa-paper-plane mr-1.5"></i>
                    <?= $p('auth_send_reset_link') ?>
                </button>
            </form>

            <div class="text-center mt-6">
                <a href="/login" class="text-sm no-underline rbs7-035cc887">
                    <i class="fas fa-arrow-left mr-1"></i>
                    <?= $p('auth_back_to_login') ?>
                </a>
            </div>
        </div>
    </div>
</div>