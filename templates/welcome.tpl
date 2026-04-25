<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('welcome_title') ?? 'Welcome'; </rax:php>

<div class="text-center py-16">
    <h1 class="text-3xl font-bold mb-4 rbs7-7bb0102d">
        <?= $p('welcome_title') ?>
    </h1>
    <p class="text-lg mb-8 rbs7-8c2f1735">
        <?= $p('welcome_desc') ?>
    </p>
    <div class="flex items-center justify-center gap-4">
        <a href="/" class="btn btn-primary"><i class="fas fa-home mr-1.5"></i>
            <?= $p('welcome_browse') ?>
        </a>
        <a href="/register" class="btn rbs7-498a8d77"
           >
            <i class="fas fa-user-plus mr-1.5"></i>
            <?= $p('welcome_register') ?>
        </a>
    </div>
</div>