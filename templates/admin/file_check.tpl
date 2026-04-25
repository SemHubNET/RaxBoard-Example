<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_file_check_title'); $adminPage = 'file-check'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-xl font-bold"><?= $p('admin_file_check_title') ?></h1>
    <form method="post" action="/admin/tools/file-check/generate">
        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
        <button type="submit" class="btn btn-primary text-sm px-4 py-2 rounded-lg">
            <i class="fas fa-rotate mr-1"></i> <?= $p('admin_file_check_regenerate') ?>
        </button>
    </form>
</div>

<?php if (empty($result)): ?>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-8 text-center">
        <i class="fas fa-shield-check text-3xl text-green-400 mb-3"></i>
        <p class="text-dim text-sm"><?= $p('admin_file_check_no_manifest') ?></p>
    </div>
<?php elseif (empty($result['modified']) && empty($result['missing'])): ?>
    <div class="bg-[var(--color-dark-surface)] border border-green-500/30 rounded-xl p-8 text-center">
        <i class="fas fa-shield-check text-4xl text-green-400 mb-3"></i>
        <h2 class="text-green-400 font-bold mb-1"><?= $p('admin_file_check_all_ok') ?></h2>
        <p class="text-dim text-sm"><?= $p('admin_file_check_no_modifications') ?>
            <?= count($result['checked'] ?? []) ?>     <?= $p('admin_file_check_files_checked') ?>
        </p>
    </div>
<?php else: ?>
    <?php if (!empty($result['modified'])): ?>
        <div class="bg-[var(--color-dark-surface)] border border-amber-500/30 rounded-xl p-5 mb-4">
            <h3 class="text-sm font-bold text-amber-400 mb-2">
                <i class="fas fa-triangle-exclamation mr-1"></i>
                <?= $p('admin_file_check_modified') ?> (<?= count($result['modified']) ?>)
            </h3>
            <div class="space-y-1">
                <?php foreach ($result['modified'] as $file): ?>
                    <div class="text-xs font-mono text-amber-300 py-1">
                        <?= $e($file) ?>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>
    <?php endif; ?>

    <?php if (!empty($result['missing'])): ?>
        <div class="bg-[var(--color-dark-surface)] border border-red-500/30 rounded-xl p-5">
            <h3 class="text-sm font-bold text-red-400 mb-2">
                <i class="fas fa-file-circle-xmark mr-1"></i>
                <?= $p('admin_file_check_missing') ?> (<?= count($result['missing']) ?>)
            </h3>
            <div class="space-y-1">
                <?php foreach ($result['missing'] as $file): ?>
                    <div class="text-xs font-mono text-red-300 py-1">
                        <?= $e($file) ?>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>
    <?php endif; ?>
<?php endif; ?>