<rax:extends template="layouts/main" />
<rax:php> $pageTitle = '503 - Maintenance'; </rax:php>

<div class="flex items-center justify-center rbs7-8c962f28">
    <div class="text-center max-w-md mx-auto">
        <div class="mb-6">
            <div class="w-24 h-24 mx-auto rounded-full flex items-center justify-center rbs7-1c08dc5f"
               >
                <i class="fas fa-tools text-4xl rbs7-11acad33"></i>
            </div>
        </div>
        <h2 class="text-xl font-semibold mb-3 rbs7-7bb0102d">
            <?= $p('error_503_title') ?>
        </h2>
        <p class="mb-6 rbs7-8c2f1735">
            <?= $p('error_503_desc') ?>
        </p>
        <button onclick="location.reload()" class="btn btn-primary">
            <i class="fas fa-redo mr-1.5"></i>
            <?= $p('error_try_again') ?>
        </button>
    </div>
</div>