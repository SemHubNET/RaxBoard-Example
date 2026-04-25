<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin_nodes') ?? 'Nodes';
    $adminPage = 'nodes';
</rax:php>

<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_node_saved') ?? 'Node saved successfully.' ?>
    </div>
</rax:if>
<rax:if is="isset($deleted) && $deleted">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_node_deleted') ?? 'Node deleted successfully.' ?>
    </div>
</rax:if>
<rax:if is="isset($sorted) && $sorted">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_node_sorted') ?? 'Node tree sorted successfully.' ?>
    </div>
</rax:if>
<rax:if is="isset($rebuilt) && $rebuilt">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_node_rebuild_tree') ?? 'Node tree rebuilt successfully.' ?>
    </div>
</rax:if>
<rax:if is="isset($error) && $error">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i>
        <?= htmlspecialchars($error) ?>
    </div>
</rax:if>

<!-- Action Bar -->
<div class="flex items-center justify-between mb-4">
    <div class="flex items-center gap-2">
        <a href="/admin/nodes/create?type=category" class="btn btn-primary btn-sm">
            <i class="fas fa-folder-plus mr-1"></i>
            <?= $p('admin_node_add_category') ?? 'Add Category' ?>
        </a>
        <a href="/admin/nodes/create?type=forum" class="btn btn-sm rbs7-1f6b133b"
           >
            <i class="fas fa-comments mr-1"></i>
            <?= $p('admin_node_add_forum') ?? 'Add Forum' ?>
        </a>
    </div>
    <div class="flex items-center gap-2">
        <a href="/admin/nodes/sort" class="btn btn-ghost btn-sm"><i class="fas fa-sort mr-1"></i>
            <?= $p('admin_node_sort') ?? 'Sort' ?>
        </a>
        <form method="POST" action="/admin/nodes/rebuild" class="inline">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <button type="submit" class="btn btn-ghost btn-sm"
                onclick="event.preventDefault();raxConfirm(<?= htmlspecialchars(json_encode($p('admin_node_rebuild_confirm') ?? 'Are you sure you want to rebuild the node tree?'), ENT_QUOTES) ?>).then(function(ok){if(ok)this.closest('form').submit()}.bind(this))">
                <i class="fas fa-sync-alt mr-1"></i>
                <?= $p('admin_node_rebuild_tree') ?? 'Rebuild Tree' ?>
            </button>
        </form>
    </div>
</div>

<!-- Node Tree -->
<div class="card">
    <div class="px-5 py-3 border-b border-[var(--color-border-dark)] flex items-center justify-between">
        <h3 class="text-sm font-semibold"><i class="fas fa-sitemap mr-1 text-[var(--color-primary-400)]"></i>
            <?= $p('admin_node_tree') ?? 'Node Tree' ?>
        </h3>
        <span class="text-xs text-dim">
            <?= count($nodes ?? []) ?>
            <?= $p('admin_nodes_total') ?? 'nodes' ?>
        </span>
    </div>

    <?php if (empty($tree)): ?>
        <div class="p-8 text-center text-sm text-dim">
            <i class="fas fa-sitemap text-2xl mb-2 block"></i>
            <?= $p('admin_no_nodes') ?? 'No nodes defined yet. Create a category or forum to get started.' ?>
        </div>
    <?php else: ?>
        <div class="divide-y divide-[var(--color-border-dark)]">
            <?php
            function renderNodeRow(array $entry, array $extras, callable $p): void
            {
                $node = $entry['node'];
                $children = $entry['children'];
                $indent = $node->depth * 24;
                $extra = $extras[$node->id] ?? [];
                $discCount = $extra['discussion_count'] ?? 0;
                $msgCount = $extra['message_count'] ?? 0;
                ?>
                <div class="flex items-center gap-3 px-5 py-2.5 hover:bg-[rgba(99,102,241,0.03)] transition-colors"
                    style="padding-left: <?= 20 + $indent ?>px;">
                    <!-- Type Icon -->
                    <?= $node->getIconHtml($node->isCategory() ? 'text-amber-400' : 'text-[var(--color-primary-400)]') ?>

                    <!-- Title -->
                    <div class="flex-1 min-w-0">
                        <a href="/admin/nodes/<?= $node->id ?>/edit"
                            class="text-sm font-medium hover:text-[var(--color-primary-400)] transition-colors">
                            <?= htmlspecialchars($node->title) ?>
                        </a>
                        <?php if ($node->nodeName): ?>
                            <span class="text-[0.6rem] text-dim ml-1 font-mono">/
                                <?= htmlspecialchars($node->nodeName) ?>
                            </span>
                        <?php endif; ?>
                        <?php if ($node->description): ?>
                            <p class="text-[0.6rem] text-dim mt-0.5 truncate">
                                <?= htmlspecialchars($node->description) ?>
                            </p>
                        <?php endif; ?>
                    </div>

                    <!-- Type Badge -->
                    <span
                        class="text-[0.55rem] px-2 py-0.5 rounded-full font-medium
                  <?= $node->isCategory() ? 'bg-amber-500/10 text-amber-400' : 'bg-[var(--color-primary-500)]/10 text-[var(--color-primary-400)]' ?>">
                        <?= $node->getTypeLabel() ?>
                    </span>

                    <!-- Stats (forum only) -->
                    <?php if ($node->isForum() || $discCount > 0): ?>
                        <div class="flex items-center gap-3 text-[0.6rem] text-dim">
                            <span title="<?= $p('admin_node_stat_topics') ?? 'Topics' ?>"><i class="fas fa-comments mr-0.5"></i>
                                <?= number_format($discCount) ?>
                            </span>
                            <span title="<?= $p('admin_node_stat_messages') ?? 'Messages' ?>"><i class="fas fa-envelope mr-0.5"></i>
                                <?= number_format($msgCount) ?>
                            </span>
                        </div>
                    <?php endif; ?>

                    <!-- Display toggle -->
                    <?php if (!$node->displayInList): ?>
                        <span class="text-[0.5rem] text-amber-400" title="<?= $p('admin_node_hidden') ?>"><i
                                class="fas fa-eye-slash"></i></span>
                    <?php endif; ?>

                    <!-- Actions -->
                    <div class="flex items-center gap-1">
                        <a href="/admin/nodes/<?= $node->id ?>/edit" class="btn btn-ghost btn-xs"
                            title="<?= $p('admin_edit') ?>">
                            <i class="fas fa-pen text-[0.6rem]"></i>
                        </a>
                        <?php if ($node->isCategory()): ?>
                            <a href="/admin/nodes/create?type=forum&parent_id=<?= $node->id ?>" class="btn btn-ghost btn-xs"
                                title="<?= $p('admin_node_add_child') ?>">
                                <i class="fas fa-plus text-[0.6rem]"></i>
                            </a>
                        <?php endif; ?>
                        <a href="/admin/nodes/<?= $node->id ?>/delete" class="btn btn-ghost btn-xs text-red-400"
                            title="<?= $p('admin_delete') ?>">
                            <i class="fas fa-trash text-[0.6rem]"></i>
                        </a>
                    </div>
                </div>
                <?php
                foreach ($children as $child) {
                    renderNodeRow($child, $extras, $p);
                }
            }
            foreach ($tree as $entry) {
                renderNodeRow($entry, $extras ?? [], $p);
            }
            ?>
        </div>
    <?php endif; ?>
</div>