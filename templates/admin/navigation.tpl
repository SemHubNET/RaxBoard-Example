<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin.nav_title'); $adminPage = 'navigation'; </rax:php>

<!-- Alert Messages -->
<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin.nav_saved') ?? 'Navigation saved successfully.' ?></div>
</rax:if>
<rax:if is="isset($deleted) && $deleted">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin.nav_deleted') ?? 'Navigation entry deleted.' ?></div>
</rax:if>
<rax:if is="isset($imported) && $imported !== ''">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $imported ?>
        <?= $p('admin.nav_imported') ?? 'entries imported.' ?>
    </div>
</rax:if>
<rax:if is="isset($error) && $error">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($error) ?></div>
</rax:if>

<!-- Header + Actions -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <div>
        <p class="text-xs text-dim"><?= $p('admin.nav_subtitle') ?? 'Manage navigation entries, drag to reorder.' ?></p>
    </div>
    <div class="flex flex-wrap gap-2">
        <!-- Search -->
        <form action="/admin/navigation" method="GET" class="flex gap-1">
            <div class="relative">
                <i class="fas fa-magnifying-glass absolute left-2.5 top-1/2 -translate-y-1/2 text-dim text-xs"></i>
                <input type="text" name="q" class="form-control form-control-sm pl-7 w-40"
                    placeholder="<?= $p('admin.nav_search_ph') ?? 'Search...' ?>"
                    value="<?= htmlspecialchars($query ?? '') ?>">
            </div>
            <button type="submit" class="btn btn-sm btn-ghost"><i class="fas fa-search"></i></button>
        </form>
        <a href="/admin/navigation/add" class="btn btn-sm btn-primary"><i class="fas fa-plus mr-1"></i>
            <?= $p('admin.nav_add') ?? 'Add Entry' ?></a>
        <a href="/admin/navigation/export" class="btn btn-sm btn-ghost"><i class="fas fa-file-export mr-1"></i>
            <?= $p('admin.nav_export') ?? 'Export' ?></a>
        <form method="POST" action="/admin/navigation/rebuild-cache" class="inline-block">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <button type="submit" class="btn btn-sm btn-ghost"><i class="fas fa-arrows-rotate mr-1"></i>
                <?= $p('admin.nav_rebuild') ?? 'Rebuild Cache' ?></button>
        </form>
    </div>
</div>

<!-- Import (collapse) -->
<details class="mb-4">
    <summary class="btn btn-sm btn-ghost cursor-pointer"><i class="fas fa-file-import mr-1"></i>
        <?= $p('admin.nav_import') ?? 'Import JSON' ?></summary>
    <div class="mt-2 p-4 card">
        <form method="POST" action="/admin/navigation/import" enctype="multipart/form-data">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <div class="flex items-end gap-3">
                <div class="flex-1">
                    <label class="text-xs font-medium text-dim">JSON File</label>
                    <input type="file" name="import_file" accept=".json" class="form-control text-sm mt-1" required>
                </div>
                <label class="flex items-center gap-1.5 text-sm">
                    <input type="checkbox" name="overwrite" value="1" class="w-4 h-4 rounded">
                    <span class="text-dim"><?= $p('admin.nav_overwrite') ?? 'Overwrite existing' ?></span>
                </label>
                <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-upload mr-1"></i>
                    <?= $p('admin.nav_import_btn') ?? 'Import' ?></button>
            </div>
        </form>
    </div>
</details>

<!-- Navigation Tree -->
<?php
// Build tree for display
$treeNodes = [];
$childrenMap = [];
if (isset($items) && is_array($items)) {
    foreach ($items as $item) {
        $pid = $item['parent_nav_id'] ?? null;
        if ($pid === null || $pid === '') {
            $treeNodes[] = $item;
        } else {
            $childrenMap[$pid][] = $item;
        }
    }
}

function countNavChildren($navId, $childrenMap)
{
    $count = 0;
    if (isset($childrenMap[$navId])) {
        $count = count($childrenMap[$navId]);
        foreach ($childrenMap[$navId] as $child) {
            $count += countNavChildren($child['nav_id'] ?? '', $childrenMap);
        }
    }
    return $count;
}

function renderNavRow($item, $childrenMap, $depth, $p, $csrf_token)
{
    $navId = $item['nav_id'] ?? '';
    $isActive = (bool) ($item['is_active'] ?? true);
    $isCustomized = (bool) ($item['is_customized'] ?? false);
    $childCount = countNavChildren($navId, $childrenMap);
    $titlePhrase = $item['title_phrase'] ?? '';
    $resolvedTitle = $p($titlePhrase);
    $hasChildren = isset($childrenMap[$navId]) && count($childrenMap[$navId]) > 0;

    // --- Row ---
    echo '<div class="nav-item flex items-center gap-3 px-4 py-2.5 border-b border-[var(--color-border-dark)] hover:bg-[rgba(99,102,241,0.04)] transition-colors" data-nav-id="' . htmlspecialchars($navId) . '" data-parent="' . htmlspecialchars($item['parent_nav_id'] ?? '') . '">';

    // Drag handle
    echo '<i class="fas fa-grip-vertical text-xs text-dim opacity-30 cursor-grab nav-drag-handle" title="' . $p('admin_drag_reorder') . '"></i>';

    // Depth indicator
    if ($depth > 0) {
        echo '<span class="text-dim text-xs opacity-40">└</span>';
    }

    // Icon
    $icon = $item['icon_class'] ?? '';
    if ($icon !== '') {
        if (!str_starts_with($icon, 'fas ') && !str_starts_with($icon, 'fab ') && !str_starts_with($icon, 'far ')) {
            $icon = 'fas ' . $icon;
        }
        echo '<i class="' . htmlspecialchars($icon) . ' text-xs text-[var(--color-primary-400)]"></i>';
    } else {
        echo '<i class="fas fa-bars text-xs text-dim"></i>';
    }

    // Title (resolved) + nav_id
    echo '<div class="flex-1 min-w-0">';
    echo '<p class="text-sm font-semibold truncate ' . ($isActive ? '' : 'line-through opacity-50') . '">';
    echo htmlspecialchars($resolvedTitle !== $titlePhrase ? $resolvedTitle : ($titlePhrase ?: $navId));
    echo '</p>';
    echo '<div class="flex items-center gap-2">';
    echo '<span class="text-[0.6rem] text-dim font-mono">' . htmlspecialchars($navId) . '</span>';
    if ($titlePhrase !== '' && $resolvedTitle !== $titlePhrase) {
        echo '<span class="text-[0.55rem] text-dim opacity-60">(' . htmlspecialchars($titlePhrase) . ')</span>';
    }
    echo '</div></div>';

    // Child count
    if ($childCount > 0) {
        echo '<span class="badge badge-info text-[0.5rem]">' . $childCount . ' <i class="fas fa-folder-tree text-[0.45rem]"></i></span>';
    }

    // Badges
    if ($isCustomized)
        echo '<span class="badge badge-warning text-[0.5rem]">' . $p('admin_nav_customized') . '</span>';
    echo '<span class="badge ' . ($isActive ? 'badge-success' : 'badge-error') . ' text-[0.5rem] hidden sm:inline-flex">' . ($isActive ? $p('admin_nav_active') : $p('admin_nav_disabled')) . '</span>';
    echo '<span class="badge badge-info text-[0.5rem] hidden md:inline-flex">' . htmlspecialchars($item['nav_type'] ?? 'basic') . '</span>';

    // Link
    $link = $item['link'] ?? '';
    if ($link !== '') {
        echo '<span class="text-[0.6rem] text-dim hidden lg:inline truncate max-w-[120px]" title="' . htmlspecialchars($link) . '">' . htmlspecialchars($link) . '</span>';
    }

    // Actions
    echo '<div class="flex items-center gap-1 shrink-0">';

    // Add child
    echo '<a href="/admin/navigation/add?parent=' . urlencode($navId) . '" class="btn btn-icon btn-ghost btn-sm" title="' . $p('admin_nav_add_sub') . '"><i class="fas fa-plus text-xs text-[var(--color-primary-400)]"></i></a>';

    // Toggle
    echo '<form method="POST" action="/admin/navigation/toggle" class="inline"><input type="hidden" name="_csrf_token" value="' . htmlspecialchars($csrf_token ?? '') . '"><input type="hidden" name="nav_id" value="' . htmlspecialchars($navId) . '"><button type="submit" class="btn btn-icon btn-ghost btn-sm" title="' . $p('admin_nav_toggle') . '"><i class="fas fa-' . ($isActive ? 'eye' : 'eye-slash') . ' text-xs"></i></button></form>';

    // Edit
    echo '<a href="/admin/navigation/' . urlencode($navId) . '/edit" class="btn btn-icon btn-ghost btn-sm" title="' . $p('admin_edit') . '"><i class="fas fa-pen text-xs"></i></a>';

    // Delete
    echo '<form method="POST" action="/admin/navigation/delete" class="inline" onsubmit="event.preventDefault();raxConfirm(\'' . $p('admin_confirm_delete') . '\').then(function(ok){if(ok)this.submit()}.bind(this))"><input type="hidden" name="_csrf_token" value="' . htmlspecialchars($csrf_token ?? '') . '"><input type="hidden" name="nav_id" value="' . htmlspecialchars($navId) . '"><button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]" title="' . $p('admin_delete') . '"><i class="fas fa-trash text-xs"></i></button></form>';

    // Revert (only for customized items)
    if ($isCustomized) {
        echo '<form method="POST" action="/admin/navigation/revert" class="inline" onsubmit="event.preventDefault();raxConfirm(\'' . $p('admin.nav_revert_confirm') . '\').then(function(ok){if(ok)this.submit()}.bind(this))"><input type="hidden" name="_csrf_token" value="' . htmlspecialchars($csrf_token ?? '') . '"><input type="hidden" name="nav_id" value="' . htmlspecialchars($navId) . '"><button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-warning)]" title="' . $p('admin.nav_revert') . '"><i class="fas fa-rotate-left text-xs"></i></button></form>';
    }

    echo '</div></div>';

    // --- Children container (sortable group) ---
    if ($hasChildren) {
        echo '<div class="nav-children" data-parent-id="' . htmlspecialchars($navId) . '">';
        foreach ($childrenMap[$navId] as $child) {
            renderNavRow($child, $childrenMap, $depth + 1, $p, $csrf_token);
        }
        echo '</div>';
    }
}
?>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden"
    id="nav-root-container">
    <rax:if is="count($treeNodes) > 0">
        <?php
        foreach ($treeNodes as $rootItem) {
            renderNavRow($rootItem, $childrenMap, 0, $p, $csrf_token);
        }
        ?>
        <rax:else />
        <div class="py-8 text-center text-sm text-dim">
            <i class="fas fa-bars text-2xl mb-2 block"></i>
            <?= $p('admin.nav_none') ?? 'No navigation entries found.' ?>
        </div>
    </rax:if>
</div>

<!-- Sort Save Button (hidden until drag) -->
<div id="nav-sort-bar" class="mt-3 flex items-center justify-between gap-2 rbs7-cb458930">
    <span class="text-xs text-dim"><i class="fas fa-info-circle mr-1"></i>
        <?= $p('admin.nav_drag_hint') ?? 'Drag items to reorder. Drop on an item to nest it as a sub-menu.' ?></span>
    <form method="POST" action="/admin/navigation/sort" id="nav-sort-form">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <input type="hidden" name="navigation_tree" id="nav-sort-data" value="[]">
        <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-save mr-1"></i>
            <?= $p('admin.nav_save_order') ?? 'Save Order' ?></button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/sortablejs@1.15.6/Sortable.min.js"></script>
<script>
    (function () {
        const rootContainer = document.getElementById('nav-root-container');
        if (!rootContainer) return;

        // Initialize sortable on root container
        initSortable(rootContainer, null);

        // Initialize sortable on all child containers
        document.querySelectorAll('.nav-children').forEach(container => {
            const parentId = container.dataset.parentId || null;
            initSortable(container, parentId);
        });

        function initSortable(el, parentId) {
            new Sortable(el, {
                group: 'navigation',
                handle: '.nav-drag-handle',
                animation: 200,
                fallbackOnBody: true,
                swapThreshold: 0.65,
                ghostClass: 'opacity-20',
                dragClass: 'shadow-xl',
                filter: '.nav-children',
                draggable: '.nav-item',
                onEnd: function () {
                    document.getElementById('nav-sort-bar').style.display = 'flex';
                    collectSortData();
                }
            });
        }

        function collectSortData() {
            const data = [];
            let order = 0;

            // Root-level items
            rootContainer.querySelectorAll(':scope > .nav-item').forEach(el => {
                data.push({
                    nav_id: el.dataset.navId,
                    parent_nav_id: null,
                    display_order: order
                });
                order += 10;

                // Children of this item
                const childContainer = el.nextElementSibling;
                if (childContainer && childContainer.classList.contains('nav-children')) {
                    collectChildData(childContainer, el.dataset.navId, data);
                }
            });

            document.getElementById('nav-sort-data').value = JSON.stringify(data);
        }

        function collectChildData(container, parentNavId, data) {
            let order = 0;
            container.querySelectorAll(':scope > .nav-item').forEach(el => {
                data.push({
                    nav_id: el.dataset.navId,
                    parent_nav_id: parentNavId,
                    display_order: order
                });
                order += 10;

                // Nested children
                const childContainer = el.nextElementSibling;
                if (childContainer && childContainer.classList.contains('nav-children')) {
                    collectChildData(childContainer, el.dataset.navId, data);
                }
            });
        }
    })();
</script>