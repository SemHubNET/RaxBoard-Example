<rax:extends template="layouts/main" />
<rax:php> $pageTitle = '500 - Server Error'; </rax:php>

<div class="flex items-center justify-center rbs7-8c962f28">
    <div class="text-center max-w-md mx-auto">
        <div class="mb-6">
            <div class="w-24 h-24 mx-auto rounded-full flex items-center justify-center rbs7-7e92767b"
               >
                <i class="fas fa-exclamation-triangle text-4xl rbs7-3864c82d"></i>
            </div>
        </div>
        <h1 class="text-6xl font-bold mb-2 rbs7-73db8417">500</h1>
        <h2 class="text-xl font-semibold mb-3 rbs7-7bb0102d">
            <?= $p('error_500_title') ?>
        </h2>
        <p class="mb-6 rbs7-8c2f1735">
            <?= $p('error_500_desc') ?>
        </p>
        <div class="flex items-center justify-center gap-3">
            <a href="/" class="btn btn-primary">
                <i class="fas fa-home mr-1.5"></i>
                <?= $p('error_go_home') ?>
            </a>
            <button onclick="location.reload()" class="btn rbs7-498a8d77"
               >
                <i class="fas fa-redo mr-1.5"></i>
                <?= $p('error_try_again') ?>
            </button>
        </div>
    </div>
</div>