<rax:extends template="admin/layout" />

<?php
$isEdit = !empty($definition);
$pageTitle = $isEdit ? $p('admin_reactions_edit') : $p('admin_reactions_add');
$actionUrl = $isEdit ? '/admin/reactions/' . $definition->reactionDefinitionId . '/update' : '/admin/reactions/store';
?>

<div class="admin-content-header">
    <div class="flex items-center gap-3">
        <a href="/admin/reactions" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left"></i></a>
        <h1 class="admin-page-title"><i class="fas fa-smile-beam"></i>
            <?= $pageTitle ?>
        </h1>
    </div>
</div>

<div class="admin-card rbs7-3e9d9c4c">
    <form method="post" action="<?= $actionUrl ?>" class="space-y-4 p-4">
        <input type="hidden" name="_csrf_token" value="<?= $csrfToken ?? '' ?>">

        <div>
            <label class="admin-label">
                <?= $p('admin_reactions_emoji_label') ?>
            </label>
            <input type="text" name="emoji" class="admin-input rbs7-c91ce99b"
               
                value="<?= htmlspecialchars($isEdit ? $definition->emoji : '👍', ENT_QUOTES) ?>" required>
            <small class="rbs7-8c2f1735">
                <?= $p('admin_reactions_emoji_help') ?>
            </small>
        </div>

        <div>
            <label class="admin-label">
                <?= $p('admin_column_title') ?>
            </label>
            <input type="text" name="title" class="admin-input"
                value="<?= htmlspecialchars($isEdit ? $definition->title : '', ENT_QUOTES) ?>"
                placeholder="e.g. Love, Haha, Wow" required>
        </div>

        <div>
            <label class="admin-label"><?= $p('admin_reactions_text_code') ?></label>
            <input type="text" name="text_code" class="admin-input"
                value="<?= htmlspecialchars($isEdit ? $definition->textCode : '', ENT_QUOTES) ?>"
                placeholder="e.g. love, haha, wow" required>
            <small class="rbs7-8c2f1735"><?= $p('admin_reactions_text_code_help') ?></small>
        </div>

        <div class="flex gap-4">
            <div class="rbs7-da5cd676">
                <label class="admin-label"><?= $p('admin_reactions_order') ?></label>
                <input type="number" name="display_order" class="admin-input"
                    value="<?= $isEdit ? $definition->displayOrder : 0 ?>" min="0">
            </div>
            <div class="rbs7-da5cd676">
                <label class="admin-label">
                    <?= $p('admin_column_active') ?>
                </label>
                <select name="active" class="admin-input">
                    <option value="1" <?= (!$isEdit || $definition->active) ? 'selected' : '' ?>><?= $p('system_yes') ?>
                    </option>
                    <option value="0" <?= ($isEdit && !$definition->active) ? 'selected' : '' ?>><?= $p('system_no') ?>
                    </option>
                </select>
            </div>
        </div>

        <?php if ($isEdit): ?>
            <div class="p-3 rounded-lg rbs7-8120f69c">
                <span class="rbs7-5c0e5c5c">
                    <?= htmlspecialchars($definition->emoji, ENT_QUOTES) ?>
                </span>
                <span class="ml-2 text-sm rbs7-8c2f1735">
                    <?= $p('admin_reactions_current_preview') ?> —
                    <?= htmlspecialchars($definition->title, ENT_QUOTES) ?>
                </span>
            </div>
        <?php endif; ?>

        <div class="flex justify-end gap-2 pt-4 rbs7-accfabec">
            <a href="/admin/reactions" class="btn btn-ghost">
                <?= $p('system_cancel') ?>
            </a>
            <button type="submit" class="btn btn-primary">
                <?= $p('system_save') ?>
            </button>
        </div>
    </form>
</div>