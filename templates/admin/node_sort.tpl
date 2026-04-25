<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin_node_sort') ?? 'Sort Nodes';
    $adminPage = 'nodes';
</rax:php>

<div class="flex items-center mb-4">
    <a href="/admin/nodes" class="btn btn-ghost btn-sm mr-3"><i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_back') ?? 'Back' ?></a>
    <h2 class="text-lg font-semibold"><i class="fas fa-sort mr-1 text-[var(--color-primary-400)]"></i>
        <?= htmlspecialchars($pageTitle) ?></h2>
</div>

<div class="card">
    <div class="px-5 py-3 border-b border-[var(--color-border-dark)] flex items-center justify-between">
        <span class="text-xs text-dim">Drag and drop to reorder. Drag under a parent to create a child node.</span>
        <button id="saveSortBtn" class="btn btn-primary btn-sm" disabled>
            <i class="fas fa-save mr-1"></i> Save Order
        </button>
    </div>

    <div id="sortableTree" class="p-4 min-h-[200px]">
        <?php
        function renderSortItem(array $entry): void
        {
            $node = $entry['node'];
            $children = $entry['children'];
            ?>
            <div class="sort-item" data-id="<?= $node->id ?>" data-parent="<?= $node->parentId ?>">
                <div class="sort-handle rbs7-e9dbf28e"
                   >
                    <i class="fas fa-grip-vertical rbs7-30cff774"></i>
                    <i class="fas <?= $node->getTypeIcon() ?>"
                        style="font-size:0.875rem;color:<?= $node->isCategory() ? '#fbbf24' : 'var(--color-primary-400)' ?>;"></i>
                    <span class="rbs7-7deebef1"><?= htmlspecialchars($node->title) ?></span>
                    <span
                        style="font-size:0.55rem;padding:2px 8px;border-radius:9999px;font-weight:500;background:<?= $node->isCategory() ? 'rgba(251,191,36,0.1)' : 'rgba(59,130,246,0.1)' ?>;color:<?= $node->isCategory() ? '#fbbf24' : 'var(--color-primary-400)' ?>;">
                        <?= $node->getTypeLabel() ?>
                    </span>
                </div>
                <div class="sort-children rbs7-03882d15">
                    <?php if (!empty($children)): ?>
                        <?php foreach ($children as $child) {
                            renderSortItem($child);
                        } ?>
                    <?php endif; ?>
                </div>
            </div>
            <?php
        }
        foreach ($tree as $entry) {
            renderSortItem($entry);
        }
        ?>
    </div>
</div>

<form class="rbs7-cb458930" id="sortForm" method="POST" action="/admin/nodes/sort">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
    <input type="hidden" name="sort_tree" id="sortTreeInput" value="">
</form>

<style>
    .sort-handle:hover {
        border-color: var(--color-primary-400) !important;
    }

    .sort-handle:active {
        cursor: grabbing !important;
    }

    .sort-item.sortable-ghost {
        opacity: 0.3;
    }

    .sort-item.sortable-chosen>.sort-handle {
        outline: 2px solid var(--color-primary-500);
        outline-offset: -2px;
        border-radius: 8px;
    }

    .sort-item.sortable-drag>.sort-handle {
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.3);
    }
</style>

<script src="https://cdn.jsdelivr.net/npm/sortablejs@1.15.6/Sortable.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        var saveBtn = document.getElementById('saveSortBtn');
        var sortForm = document.getElementById('sortForm');
        var sortTreeInput = document.getElementById('sortTreeInput');

        function initSortable(el) {
            if (!el) return;
            Sortable.create(el, {
                group: 'nodes',
                animation: 200,
                fallbackOnBody: true,
                swapThreshold: 0.65,
                handle: '.sort-handle',
                draggable: '.sort-item',
                ghostClass: 'sortable-ghost',
                chosenClass: 'sortable-chosen',
                dragClass: 'sortable-drag',
                onEnd: function () {
                    saveBtn.disabled = false;
                    saveBtn.style.opacity = '1';
                }
            });
        }

        // Init root container
        initSortable(document.getElementById('sortableTree'));

        // Init ALL child containers (including empty ones for drop targets)
        var childContainers = document.querySelectorAll('.sort-children');
        for (var i = 0; i < childContainers.length; i++) {
            initSortable(childContainers[i]);
        }

        // Collect tree data and submit
        saveBtn.addEventListener('click', function () {
            var data = [];
            var order = 0;

            function walk(container, parentId) {
                var items = container.children;
                for (var i = 0; i < items.length; i++) {
                    var item = items[i];
                    if (!item.classList.contains('sort-item')) continue;

                    data.push({
                        id: parseInt(item.getAttribute('data-id')),
                        parent_id: parentId,
                        order: order++ * 10
                    });

                    // Find child container
                    var childContainer = null;
                    var divs = item.children;
                    for (var j = 0; j < divs.length; j++) {
                        if (divs[j].classList.contains('sort-children')) {
                            childContainer = divs[j];
                            break;
                        }
                    }
                    if (childContainer) {
                        walk(childContainer, parseInt(item.getAttribute('data-id')));
                    }
                }
            }

            walk(document.getElementById('sortableTree'), 0);
            sortTreeInput.value = JSON.stringify(data);
            sortForm.submit();
        });
    });
</script>