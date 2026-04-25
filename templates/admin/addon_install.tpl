<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_addon_install_addon'); $adminPage = 'addons'; </rax:php>

<div class="flex items-center gap-3 mb-6">
    <a href="/admin/addons" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left"></i></a>
    <h1 class="text-xl font-bold"><?= $p('admin_addon_install_addon') ?></h1>
</div>

<rax:if is="$error ?? null">
<div
    class="mb-4 px-4 py-3 rounded-lg bg-[var(--color-danger)]/10 border border-[var(--color-danger)]/25 text-sm text-[var(--color-danger)]">
    <i class="fas fa-exclamation-circle mr-1"></i> <?= $e($error) ?>
</div>
</rax:if>

<!-- Install from directory path -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6 mb-6">
    <h2 class="text-sm font-bold mb-4"><?= $p('admin_addon_install_from_path') ?></h2>
    <form method="POST" action="/admin/addons/install">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <div class="mb-4">
            <label class="block text-xs text-dim mb-1.5"><?= $p('admin_addon_install_from_path') ?></label>
            <input type="text" name="path" placeholder="<?= $p('admin_addon_path_placeholder') ?>"
                class="w-full bg-[var(--color-dark-bg)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:border-[var(--color-primary-500)] focus:outline-none transition-colors"
                required>
        </div>
        <button type="submit" class="btn btn-primary text-sm px-5 py-2 rounded-lg">
            <i class="fas fa-download mr-1"></i> <?= $p('admin_addon_install') ?>
        </button>
    </form>
</div>

<!-- Upload ZIP Archive -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6">
    <h2 class="text-sm font-bold mb-4"><?= $p('admin_addon_upload_zip') ?></h2>
    <rax:if is="$archiveEnabled ?? false">
    <form method="POST" action="/admin/addons/upload" enctype="multipart/form-data">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <div class="mb-4">
            <label class="block text-xs text-dim mb-1.5"><?= $p('admin_addon_upload_zip_desc') ?></label>
            <input type="file" name="addon_zip" accept=".zip" class="block w-full text-sm text-dim
                          file:mr-4 file:py-2 file:px-4 file:rounded-lg file:border-0
                          file:text-sm file:font-medium file:bg-[var(--color-primary-500)] file:text-white
                          hover:file:bg-[var(--color-primary-600)] file:cursor-pointer file:transition-colors"
                required>
        </div>
        <button type="submit" class="btn btn-primary text-sm px-5 py-2 rounded-lg">
            <i class="fas fa-upload mr-1"></i> <?= $p('admin_addon_install') ?>
        </button>
    </form>
    <rax:else />
    <div class="text-sm text-dim">
        <i class="fas fa-lock mr-1"></i> <?= $p('admin_addon_archive_disabled') ?>
    </div>
    </rax:if>
</div>