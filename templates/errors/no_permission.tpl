<rax:extends template="layouts/main" />
<rax:php> $pageTitle = 'No Permission'; </rax:php>

<div class="flex items-center justify-center rbs7-8c962f28">
    <div class="text-center max-w-md mx-auto">
        <div class="mb-6">
            <div class="w-24 h-24 mx-auto rounded-full flex items-center justify-center rbs7-bd45ad5f"
               >
                <i class="fas fa-shield-alt text-4xl rbs7-3ff5f644"></i>
            </div>
        </div>
        <h2 class="text-xl font-semibold mb-3 rbs7-7bb0102d">
            <?= $p('error_no_permission_title') ?>
        </h2>
        <p class="mb-6 rbs7-8c2f1735">
            <?= $p('error_no_permission_desc') ?>
        </p>
        <div class="flex items-center justify-center gap-3">
            <a href="/" class="btn btn-primary">
                <i class="fas fa-home mr-1.5"></i>
                <?= $p('error_go_home') ?>
            </a>
            <?php if (!isset($currentUser) || !$currentUser): ?>
                <a href="/login" class="btn rbs7-498a8d77"
                   >
                    <i class="fas fa-sign-in-alt mr-1.5"></i>
                    <?= $p('error_login') ?>
                </a>
            <?php endif; ?>
        </div>
    </div>
</div>