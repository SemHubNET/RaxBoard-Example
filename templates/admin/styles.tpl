<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin.style_title'); $adminPage = 'styles'; </rax:php>

<!-- Alerts -->
<rax:if is="!empty($saved)">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin.saved_success') ?></div>
</rax:if>
<rax:if is="!empty($deleted)">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin.deleted_success') ?></div>
</rax:if>
<rax:if is="!empty($cloned)">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin.style_cloned') ?></div>
</rax:if>
<rax:if is="!empty($imported)">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin.style_imported') ?></div>
</rax:if>
<rax:if is="!empty($rebuilt)">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin.style_cache_rebuilt') ?></div>
</rax:if>
<rax:if is="!empty($error)">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i>
        <?= htmlspecialchars((string) $error) ?></div>
</rax:if>

<!-- Header + Actions -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <div>
        <p class="text-xs text-dim"><?= $p('admin.style_subtitle') ?></p>
    </div>
    <div class="flex flex-wrap gap-2">
        <a href="/admin/marketplace?type=theme" class="btn btn-sm btn-outline"><i class="fas fa-store mr-1"></i>
            <?= $p('admin_marketplace_browse') ?></a>
        <a href="/admin/styles/add" class="btn btn-sm btn-primary"><i class="fas fa-plus mr-1"></i>
            <?= $p('admin.style_add') ?></a>
        <form method="POST" action="/admin/styles/rebuild-cache" class="inline-block">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <button type="submit" class="btn btn-sm btn-ghost"><i class="fas fa-arrows-rotate mr-1"></i>
                <?= $p('admin.style_rebuild') ?></button>
        </form>
    </div>
</div>

<!-- Import (collapse) -->
<details class="mb-4">
    <summary class="btn btn-sm btn-ghost cursor-pointer"><i class="fas fa-file-import mr-1"></i>
        <?= $p('admin.style_import') ?></summary>
    <div class="mt-2 p-4 card">
        <form method="POST" action="/admin/styles/import" enctype="multipart/form-data">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <div class="flex items-end gap-3">
                <div class="flex-1">
                    <label class="text-xs font-medium text-dim"><?= $p('admin.style_import_file') ?></label>
                    <input type="file" name="import_file" accept=".json" class="form-control text-sm mt-1" required>
                </div>
                <label class="flex items-center gap-1.5 text-sm">
                    <input type="checkbox" name="overwrite" value="1" class="w-4 h-4 rounded">
                    <span class="text-dim"><?= $p('admin.style_overwrite') ?></span>
                </label>
                <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-upload mr-1"></i>
                    <?= $p('admin_import') ?></button>
            </div>
        </form>
    </div>
</details>

<!-- Style Tree -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">

    <rax:if is="isset($styles) && count($styles) > 0">
        <rax:php>
            function renderStyleTree(array $items, int $depth, callable $p, string $csrf_token): void
            {
            foreach ($items as $style) {
            $id = (int) $style['id'];
            $isDefault = !empty($style['default_style']);
            $isSelectable = !empty($style['user_selectable']);

            echo '<div
                class="flex items-center gap-3 px-4 py-2.5 border-b border-[var(--color-border-dark)] hover:bg-[rgba(99,102,241,0.04)] transition-colors"
               >';

                // Depth indicator
                if ($depth > 0) {
                echo '<span class="text-dim text-xs opacity-40">└</span>';
                }

                // Icon
                echo '<i class="fas fa-palette text-xs text-[var(--color-primary-400)]"></i>';

                // Title + Description
                echo '<div class="flex-1 min-w-0">';
                    echo '<p class="text-sm font-semibold truncate">' . htmlspecialchars($style['title']) . '</p>';
                    if (!empty($style['description'])) {
                    echo '<p class="text-[0.6rem] text-dim">' . htmlspecialchars($style['description']) . '</p>';
                    }
                    echo '</div>';

                // Badges
                if ($isDefault) {
                echo '<span class="badge badge-success text-[0.5rem]">' . $p('admin.style_default') . '</span>';
                }
                if (!$isSelectable) {
                echo '<span class="badge badge-error text-[0.5rem]">' . $p('admin.style_hidden') . '</span>';
                }

                // Actions
                echo '<div class="flex items-center gap-1 shrink-0">';

                    // Customize (Live Editor)
                    echo '<a href="/admin/customizer?style_id=' . $id . '" class="btn btn-icon btn-sm rbs7-c4d073a9"
                       
                        title="' . $p('admin.style_customize') . '">';
                        echo '<i class="fas fa-palette text-xs"></i></a>';

                    // Properties
                    echo '<a href="/admin/styles/' . $id . '/properties" class="btn btn-icon btn-ghost btn-sm"
                        title="' . $p('admin.style_properties') . '">';
                        echo '<i class="fas fa-sliders text-xs"></i></a>';

                    // Templates
                    echo '<a href="/admin/styles/' . $id . '/templates" class="btn btn-icon btn-ghost btn-sm"
                        title="' . $p('admin.style_templates') . '">';
                        echo '<i class="fas fa-code text-xs"></i></a>';

                    // Toggle
                    echo '<form method="POST" action="/admin/styles/' . $id . '/toggle" class="inline">';
                        echo '<input type="hidden" name="_csrf_token" value="' . htmlspecialchars($csrf_token) . '">';
                        echo '<button type="submit" class="btn btn-icon btn-ghost btn-sm"
                            title="' . $p('admin.style_toggle') . '">';
                            echo '<i class="fas fa-' . ($isSelectable ? 'eye' : 'eye-slash') . ' text-xs"></i>';
                            echo '</button></form>';

                    // Set Default
                    if (!$isDefault) {
                    echo '<form method="POST" action="/admin/styles/' . $id . '/default" class="inline">';
                        echo '<input type="hidden" name="_csrf_token" value="' . htmlspecialchars($csrf_token) . '">';
                        echo '<button type="submit" class="btn btn-icon btn-ghost btn-sm"
                            title="' . $p('admin.style_set_default') . '">';
                            echo '<i class="fas fa-star text-xs"></i>';
                            echo '</button></form>';
                    }

                    // Export (POST form for CSRF protection)
                    echo '<form method="POST" action="/admin/styles/' . $id . '/export" class="inline">';
                        echo '<input type="hidden" name="_csrf_token" value="' . htmlspecialchars($csrf_token) . '">';
                        echo '<button type="submit" class="btn btn-icon btn-ghost btn-sm"
                            title="' . $p('admin.style_export') . '">';
                            echo '<i class="fas fa-file-export text-xs"></i>';
                            echo '</button></form>';

                    // Clone
                    echo '<form method="POST" action="/admin/styles/' . $id . '/clone" class="inline">';
                        echo '<input type="hidden" name="_csrf_token" value="' . htmlspecialchars($csrf_token) . '">';
                        echo '<input type="hidden" name="title"
                            value="' . htmlspecialchars($style['title']) . ' ' . $p('admin.style_copy_suffix') . '">';
                        echo '<button type="submit" class="btn btn-icon btn-ghost btn-sm"
                            title="' . $p('admin.style_clone') . '">';
                            echo '<i class="fas fa-copy text-xs"></i>';
                            echo '</button></form>';

                    // Edit
                    echo '<a href="/admin/styles/' . $id . '/edit" class="btn btn-icon btn-ghost btn-sm"
                        title="' . $p('admin.style_edit_btn') . '">';
                        echo '<i class="fas fa-pen text-xs"></i></a>';

                    // Delete
                    if (!$isDefault) {
                    echo '<form method="POST" action="/admin/styles/' . $id . '/delete" class="inline"
                        onsubmit="event.preventDefault();raxConfirm(\'' . addslashes($p('admin.style_delete_confirm')) . '\').then(function(ok){if(ok)this.submit()}.bind(this))">
                        ';
                        echo '<input type="hidden" name="_csrf_token" value="' . htmlspecialchars($csrf_token) . '">';
                        echo '<button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]"
                            title="' . $p('admin.style_delete') . '">';
                            echo '<i class="fas fa-trash text-xs"></i>';
                            echo '</button></form>';
                    }

                    echo '</div>'; // actions
                echo '</div>'; // row

            // Render children
            if (!empty($style['children'])) {
            renderStyleTree($style['children'], $depth + 1, $p, $csrf_token);
            }
            }
            }

            renderStyleTree($styles, 0, $p, $csrf_token ?? '');
        </rax:php>
        <rax:else />
        <div class="py-8 text-center text-sm text-dim">
            <i class="fas fa-palette text-2xl mb-2 block"></i>
            <?= $p('admin.style_none') ?>
        </div>
    </rax:if>
</div>