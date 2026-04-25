<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('auth_email_confirm_title') ?? 'Email Verification'; </rax:php>

<div class="flex items-center justify-center rbs7-8c962f28">
    <div class="w-full max-w-md">
        <div class="rounded-2xl p-8 text-center rbs7-02216ee2"
           >
            <?php if (!empty($success)): ?>
                <div class="w-20 h-20 mx-auto rounded-full flex items-center justify-center mb-4 rbs7-1f5493a5"
                   >
                    <i class="fas fa-check-circle text-4xl rbs7-6e17958f"></i>
                </div>
                <h2 class="text-xl font-semibold mb-2 rbs7-7bb0102d">
                    <?= $p('auth_email_confirmed') ?>
                </h2>
                <p class="text-sm mb-6 rbs7-8c2f1735">
                    <?= $p('auth_email_confirmed_desc') ?>
                </p>
                <a href="/login" class="btn btn-primary">
                    <i class="fas fa-sign-in-alt mr-1.5"></i>
                    <?= $p('auth_login_now') ?>
                </a>
            <?php else: ?>
                <div class="w-20 h-20 mx-auto rounded-full flex items-center justify-center mb-4 rbs7-7e92767b"
                   >
                    <i class="fas fa-times-circle text-4xl rbs7-a7ceb264"></i>
                </div>
                <h2 class="text-xl font-semibold mb-2 rbs7-7bb0102d">
                    <?= $p('auth_email_confirm_failed') ?>
                </h2>
                <?php if (!empty($errors)): ?>
                    <?php foreach ((array) $errors as $err): ?>
                        <p class="text-sm mb-2 rbs7-a7ceb264">
                            <?= htmlspecialchars($err) ?>
                        </p>
                    <?php endforeach; ?>
                <?php else: ?>
                    <p class="text-sm mb-6 rbs7-8c2f1735">
                        <?= $p('auth_email_confirm_failed_desc') ?>
                    </p>
                <?php endif; ?>
                <div class="flex items-center justify-center gap-3 mt-4">
                    <a href="/" class="btn btn-primary">
                        <i class="fas fa-home mr-1.5"></i>
                        <?= $p('error_go_home') ?>
                    </a>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>