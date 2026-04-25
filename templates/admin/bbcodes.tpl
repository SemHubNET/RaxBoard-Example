<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_bbcode_title'); $adminPage = 'bbcodes'; </rax:php>

<rax:if is="!empty($flash_saved)">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_bbcode_saved') ?>
    </div>
</rax:if>
<rax:if is="!empty($flash_deleted)">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_bbcode_deleted') ?>
    </div>
</rax:if>
<rax:if is="!empty($flash_imported)">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_bbcode_imported') ?> (
        <?= (int) ($flash_imported ?? 0) ?>)
    </div>
</rax:if>
<rax:if is="!empty($flash_error)">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i>
        <?= htmlspecialchars($flash_error) ?>
    </div>
</rax:if>

<!-- Header + Actions -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <div>
        <p class="text-xs text-dim">
            <?= $p('admin_bbcode_subtitle') ?>
        </p>
    </div>
    <div class="flex flex-wrap gap-2">
        <a href="/admin/bb-codes/button-manager" class="btn btn-sm btn-outlined"><i class="fas fa-sliders-h mr-1"></i>
            <?= $p('admin_button_manager_title') ?>
        </a>
        <a href="/admin/bb-codes/create" class="btn btn-sm btn-primary"><i class="fas fa-plus mr-1"></i>
            <?= $p('admin_bbcode_add') ?>
        </a>
        <a href="/admin/bb-codes/export" class="btn btn-sm btn-ghost" target="_blank"><i
                class="fas fa-file-export mr-1"></i>
            <?= $p('admin_bbcode_export') ?>
        </a>
    </div>
</div>

<!-- Search -->
<form method="GET" action="/admin/bb-codes" class="mb-4">
    <div class="flex gap-2">
        <input type="text" name="search" value="<?= htmlspecialchars($search ?? '') ?>"
            placeholder="<?= $p('admin_bbcode_search_placeholder') ?>" class="form-control text-sm flex-1">
        <button type="submit" class="btn btn-sm btn-ghost"><i class="fas fa-search"></i></button>
        <rax:if is="!empty($search)">
            <a href="/admin/bb-codes" class="btn btn-sm btn-ghost"><i class="fas fa-times"></i></a>
        </rax:if>
    </div>
</form>

<!-- Import (collapse) -->
<details class="mb-4">
    <summary class="btn btn-sm btn-ghost cursor-pointer"><i class="fas fa-file-import mr-1"></i>
        <?= $p('admin_bbcode_import') ?>
    </summary>
    <div class="mt-2 p-4 card">
        <form method="POST" action="/admin/bb-codes/import" enctype="multipart/form-data">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <div class="flex items-end gap-3">
                <div class="flex-1">
                    <label class="text-xs font-medium text-dim"><?= $p('admin_bbcode_json_file') ?></label>
                    <input type="file" name="import_file" accept=".json" class="form-control text-sm mt-1" required>
                </div>
                <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-upload mr-1"></i>
                    <?= $p('admin_bbcode_upload') ?>
                </button>
            </div>
        </form>
    </div>
</details>

<!-- BB Code List -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">

    <!-- Table Header -->
    <div
        class="hidden sm:grid grid-cols-[1fr_100px_80px_80px_120px] gap-2 px-4 py-2 text-xs font-medium text-dim border-b border-[var(--color-border-dark)] bg-[rgba(99,102,241,0.04)]">
        <span>
            <?= $p('admin_bbcode_col_tag') ?>
        </span>
        <span class="text-center">
            <?= $p('admin_bbcode_col_mode') ?>
        </span>
        <span class="text-center">
            <?= $p('admin_bbcode_col_option') ?>
        </span>
        <span class="text-center">
            <?= $p('admin_bbcode_col_status') ?>
        </span>
        <span class="text-right">
            <?= $p('admin_bbcode_col_actions') ?>
        </span>
    </div>

    <rax:if is="isset($bbCodes) && count($bbCodes) > 0">
        <?php foreach ($bbCodes as $bb): ?>
            <div
                class="grid grid-cols-1 sm:grid-cols-[1fr_100px_80px_80px_120px] gap-2 px-4 py-2.5 border-b border-[var(--color-border-dark)] hover:bg-[rgba(99,102,241,0.04)] transition-colors items-center">

                <!-- Tag Name + Title -->
                <div class="flex items-center gap-2 min-w-0">
                    <?php if ($bb->editorIconType === 'fa' && $bb->editorIconValue): ?>
                        <i
                            class="fas <?= htmlspecialchars($bb->editorIconValue) ?> text-xs text-[var(--color-primary-400)]"></i>
                    <?php else: ?>
                        <i class="fas fa-code text-xs text-dim"></i>
                    <?php endif; ?>
                    <div class="min-w-0">
                        <p class="text-sm font-semibold truncate">[
                            <?= htmlspecialchars($bb->tagName) ?>]
                        </p>
                        <p class="text-[0.65rem] text-dim">
                            <?= htmlspecialchars($bb->title) ?>
                        </p>
                    </div>
                    <?php if ($bb->isCustom): ?>
                        <span class="badge badge-primary text-[0.5rem]"><?= $p('admin_bbcode_custom') ?></span>
                    <?php endif; ?>
                </div>

                <!-- Mode -->
                <span class="text-xs text-center">
                    <span class="badge badge-<?= $bb->bbCodeMode === 'callback' ? 'warning' : 'info' ?> text-[0.5rem]">
                        <?= $bb->bbCodeMode ?>
                    </span>
                </span>

                <!-- Option -->
                <span class="text-xs text-dim text-center">
                    <?= $bb->hasOption ?>
                </span>

                <!-- Status -->
                <span class="text-center">
                    <form method="POST" action="/admin/bb-codes/<?= $bb->id ?>/toggle" class="inline">
                        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                        <input type="hidden" name="active" value="<?= $bb->active ? '0' : '1' ?>">
                        <button type="submit" class="text-xs cursor-pointer">
                            <?php if ($bb->active): ?>
                                <span class="badge badge-success text-[0.5rem]">
                                    <?= $p('admin_active') ?>
                                </span>
                            <?php else: ?>
                                <span class="badge badge-error text-[0.5rem]">
                                    <?= $p('admin_inactive') ?>
                                </span>
                            <?php endif; ?>
                        </button>
                    </form>
                </span>

                <!-- Actions -->
                <div class="flex items-center gap-1 justify-end">
                    <a href="/admin/bb-codes/<?= $bb->id ?>/edit" class="btn btn-icon btn-ghost btn-sm"
                        title="<?= $p('admin_edit') ?>">
                        <i class="fas fa-pen text-xs"></i></a>

                    <form method="POST" action="/admin/bb-codes/<?= $bb->id ?>/duplicate" class="inline">
                        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                        <button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-info)]"
                            title="<?= $p('admin_bbcode_duplicate') ?>">
                            <i class="fas fa-clone text-xs"></i></button>
                    </form>

                    <?php if ($bb->isCustom): ?>
                        <form method="POST" action="/admin/bb-codes/<?= $bb->id ?>/delete" class="inline"
                            onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_bbcode_delete_confirm') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                            <button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]"
                                title="<?= $p('admin_delete') ?>">
                                <i class="fas fa-trash text-xs"></i></button>
                        </form>
                    <?php endif; ?>
                </div>
            </div>
        <?php endforeach; ?>
        <rax:else />
        <div class="py-8 text-center text-sm text-dim">
            <i class="fas fa-code text-2xl mb-2 block"></i>
            <?= $p('admin_bbcode_none') ?>
        </div>
    </rax:if>
</div>