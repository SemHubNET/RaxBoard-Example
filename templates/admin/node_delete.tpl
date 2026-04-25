<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = ($p('admin_node_delete') ?? 'Delete Node') . ': ' . htmlspecialchars($node->title);
    $adminPage = 'nodes';
    $hasChildren = !empty($children);
</rax:php>

<div class="flex items-center mb-4">
    <a href="/admin/nodes" class="btn btn-ghost btn-sm mr-3"><i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_back') ?? 'Back' ?>
    </a>
    <h2 class="text-lg font-semibold text-red-400"><i class="fas fa-trash mr-1"></i>
        <?= htmlspecialchars($pageTitle) ?>
    </h2>
</div>

<div class="card mb-4">
    <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
        <h3 class="text-sm font-semibold"><i
                class="fas <?= $node->getTypeIcon() ?> mr-1 text-[var(--color-primary-400)]"></i>
            <?= htmlspecialchars($node->title) ?>
        </h3>
    </div>
    <div class="p-5">
        <div class="grid grid-cols-2 gap-4 text-sm">
            <div>
                <span class="text-dim">
                    <?= $p('admin_node_type') ?? 'Type' ?>:
                </span>
                <span class="ml-1 font-medium">
                    <?= $node->getTypeLabel() ?>
                </span>
            </div>
            <div>
                <span class="text-dim">
                    <?= $p('admin_node_slug') ?? 'Slug' ?>:
                </span>
                <span class="ml-1 font-mono">
                    <?= htmlspecialchars($node->nodeName ?? '—') ?>
                </span>
            </div>
            <?php if ($node->description): ?>
                <div class="col-span-2">
                    <span class="text-dim">
                        <?= $p('admin_node_description') ?? 'Description' ?>:
                    </span>
                    <span class="ml-1">
                        <?= htmlspecialchars($node->description) ?>
                    </span>
                </div>
            <?php endif; ?>
        </div>

        <?php if ($hasChildren): ?>
            <div class="mt-4 p-3 rounded-lg bg-amber-500/5 border border-amber-500/20">
                <p class="text-sm text-amber-400 font-medium mb-2">
                    <i class="fas fa-exclamation-triangle mr-1"></i>
                    <?= $p('admin_node_has_children') ?? 'This node has child nodes:' ?>
                </p>
                <ul class="text-xs text-dim space-y-1 ml-4">
                    <?php foreach ($children as $child): ?>
                        <li><i class="fas <?= $child->getTypeIcon() ?> mr-1"></i>
                            <?= htmlspecialchars($child->title) ?> (
                            <?= $child->getTypeLabel() ?>)
                        </li>
                    <?php endforeach; ?>
                </ul>
            </div>
        <?php endif; ?>
    </div>
</div>

<form method="POST" action="/admin/nodes/<?= $node->id ?>/delete">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

    <?php if ($hasChildren): ?>
        <div class="card mb-4">
            <div class="px-5 py-3 border-b border-[var(--color-border-dark)]">
                <h3 class="text-sm font-semibold">
                    <?= $p('admin_node_child_action') ?? 'What should happen to child nodes?' ?>
                </h3>
            </div>
            <div class="p-5 space-y-3">
                <label class="flex items-start gap-3 p-3 rounded-lg border border-[var(--color-border-dark)] cursor-pointer
                          has-[:checked]:bg-[var(--color-primary-500)]/10 has-[:checked]:border-[var(--color-primary-500)]
                          hover:border-[var(--color-primary-400)] transition-all">
                    <input type="radio" name="child_action" value="move_up" checked class="mt-1">
                    <div>
                        <span class="text-sm font-medium">
                            <?= $p('admin_node_move_children_up') ?? 'Move child nodes up' ?>
                        </span>
                        <p class="text-[0.65rem] text-dim mt-0.5">
                            <?= $p('admin_node_move_children_up_desc') ?? 'Child nodes will be moved to the parent of this node.' ?>
                        </p>
                    </div>
                </label>
                <label class="flex items-start gap-3 p-3 rounded-lg border border-[var(--color-border-dark)] cursor-pointer
                          has-[:checked]:bg-red-500/10 has-[:checked]:border-red-500
                          hover:border-red-400 transition-all">
                    <input type="radio" name="child_action" value="cascade" class="mt-1">
                    <div>
                        <span class="text-sm font-medium text-red-400">
                            <?= $p('admin_node_cascade_delete') ?? 'Delete all child nodes' ?>
                        </span>
                        <p class="text-[0.65rem] text-dim mt-0.5">
                            <?= $p('admin_node_cascade_delete_desc') ?? 'All child nodes and their content will be permanently deleted.' ?>
                        </p>
                    </div>
                </label>
            </div>
        </div>
    <?php else: ?>
        <input type="hidden" name="child_action" value="move_up">
    <?php endif; ?>

    <div class="flex items-center gap-3">
        <button type="submit" class="btn btn-sm rbs7-ddd7f61e"
            onclick="event.preventDefault();raxConfirm('<?= $p('admin_node_delete_confirm') ?? 'Are you sure you want to delete this node?' ?>').then(function(ok){if(ok)this.closest('form').submit()}.bind(this))">
            <i class="fas fa-trash mr-1"></i>
            <?= $p('admin_node_delete') ?? 'Delete Node' ?>
        </button>
        <a href="/admin/nodes" class="btn btn-ghost btn-sm">
            <?= $p('admin_cancel') ?? 'Cancel' ?>
        </a>
    </div>
</form>