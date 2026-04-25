<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('post_edit_title') ?? 'Edit Post'; </rax:php>

<div class="max-w-3xl mx-auto">
    <h1 class="text-2xl font-semibold mb-6 rbs7-7bb0102d">
        <i class="fas fa-edit mr-2 rbs7-035cc887"></i>
        <?= $p('post_edit_title') ?>
    </h1>

    <?php if (isset($thread)): ?>
        <div class="mb-6 text-sm rbs7-8c2f1735">
            <?= $p('post_edit_in_thread') ?>:
            <a href="/threads/<?= (int) ($thread->id ?? 0) ?>" class="font-medium no-underline rbs7-035cc887"
               >
                <?= htmlspecialchars($thread->title ?? '') ?>
            </a>
        </div>
    <?php endif; ?>

    <div class="rounded-xl p-6 rbs7-b2d3daea">
        <form action="/posts/<?= (int) ($post->id ?? 0) ?>/edit" method="post" class="space-y-4">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

            <div>
                <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                    <?= $p('post_edit_message') ?>
                </label>
                <textarea name="message" id="postMessage" rows="12" required
                    class="w-full rounded-lg text-sm outline-none resize-y p-4 rbs7-3423e51e"
                   
                    onfocus="this.style.borderColor='var(--primary)'"
                    onblur="this.style.borderColor='var(--border)'"><?= htmlspecialchars($post->message ?? '') ?></textarea>
            </div>

            <div class="flex items-center justify-between pt-2">
                <a href="javascript:history.back()" class="text-sm no-underline rbs7-8c2f1735"
                   >
                    <i class="fas fa-arrow-left mr-1"></i>
                    <?= $p('post_edit_cancel') ?>
                </a>
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save mr-1.5"></i>
                    <?= $p('post_edit_save') ?>
                </button>
            </div>
        </form>
    </div>
</div>