<rax:extends template="admin/layout" />

<rax:php> $pageTitle = isset($node) && $node ? $p('admin.forum_edit_title') : $p('admin.forum_create_title'); $adminPage =
'forums'; </rax:php>

<div class="mb-4 flex items-center justify-between">
    <h2 class="text-xl font-bold">
        <?= isset($node) && $node ? $p('admin.forum_edit_title') : $p('admin.forum_create_title') ?>
    </h2>
    <a href="/admin/forums" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin.btn_back') ?></a>
</div>

<div class="card">
    <div class="card-body p-6">
        <form method="POST" action="<?= $e($formAction ?? '/admin/forums/store') ?>">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

            <div class="form-group">
                <label for="title"><i class="fas fa-heading text-dim text-xs mr-0.5"></i>
                    <?= $p('admin.forum_label_title') ?></label>
                <input type="text" id="title" name="title" class="form-control" required
                    value="<?= htmlspecialchars($node->title ?? '') ?>">
            </div>

            <div class="form-group">
                <label for="description"><i class="fas fa-align-left text-dim text-xs mr-0.5"></i>
                    <?= $p('admin.forum_label_desc') ?></label>
                <textarea id="description" name="description"
                    class="form-control min-h-[80px]"><?= htmlspecialchars($node->description ?? '') ?></textarea>
            </div>

            <div class="form-group">
                <label for="node_type"><i class="fas fa-layer-group text-dim text-xs mr-0.5"></i>
                    <?= $p('admin.forum_label_type') ?></label>
                <select id="node_type" name="node_type" class="form-control">
                    <option value="Forum" <?= ($node->nodeTypeId ?? '') === 'Forum' ? 'selected' : '' ?>>
                        <?= $p('admin.forum_label_type_forum') ?></option>
                    <option value="Category" <?= ($node->nodeTypeId ?? '') === 'Category' ? 'selected' : '' ?>>
                        <?= $p('admin.forum_label_type_category') ?></option>
                </select>
            </div>

            <div class="form-group">
                <label for="parent_node_id"><i class="fas fa-sitemap text-dim text-xs mr-0.5"></i>
                    <?= $p('admin.forum_label_parent') ?></label>
                <select id="parent_node_id" name="parent_node_id" class="form-control">
                    <option value="0"><?= $p('admin.forum_label_parent_none') ?></option>
                    <rax:if is="isset($parentNodes)">
                    <rax:foreach loop="$parentNodes as $pn">
                    <option value="<?= $e($pn['id'] ?? $pn['node_id'] ?? '') ?>" <?= ($node->parentNodeId ?? 0) == ($pn['id'] ?? $pn['node_id'] ?? 0) ? 'selected' : '' ?>>
                        <?= $e($pn['title'] ?? '') ?>
                    </option>
                    </rax:foreach>
                    </rax:if>
                </select>
            </div>

            <div class="flex items-center justify-end gap-2 pt-4">
                <a href="/admin/forums" class="btn btn-ghost"><?= $p('admin.btn_cancel') ?></a>
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save mr-1"></i>
                    <?= isset($node) && $node ? $p('admin.btn_update') : $p('admin.btn_create') ?>
                </button>
            </div>
        </form>
    </div>
</div>