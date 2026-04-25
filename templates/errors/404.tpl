<rax:extends template="layouts/main" />
<rax:php> $pageTitle = '404 - Page Not Found'; </rax:php>

<div class="flex items-center justify-center rbs7-8c962f28">
    <div class="text-center max-w-md mx-auto">
        <div class="mb-6">
            <div class="w-24 h-24 mx-auto rounded-full flex items-center justify-center rbs7-bd45ad5f"
               >
                <i class="fas fa-search text-4xl rbs7-3ff5f644"></i>
            </div>
        </div>
        <h1 class="text-6xl font-bold mb-2 rbs7-73db8417">404</h1>
        <h2 class="text-xl font-semibold mb-3 rbs7-7bb0102d">
            <?= $p('error_404_title') ?>
        </h2>
        <p class="mb-6 rbs7-8c2f1735">
            <?= $p('error_404_desc') ?>
        </p>
        <div class="flex items-center justify-center gap-3">
            <a href="/" class="btn btn-primary">
                <i class="fas fa-home mr-1.5"></i>
                <?= $p('error_go_home') ?>
            </a>
            <button onclick="history.back()" class="btn rbs7-498a8d77"
               >
                <i class="fas fa-arrow-left mr-1.5"></i>
                <?= $p('error_go_back') ?>
            </button>
        </div>
    </div>
</div>