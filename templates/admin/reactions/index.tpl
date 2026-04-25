<rax:extends template="admin/layout" />

<div class="admin-content-header">
    <div class="flex items-center justify-between">
        <div>
            <h1 class="admin-page-title"><i class="fas fa-smile-beam"></i>
                <?= $p('admin_reactions_title') ?>
            </h1>
            <p class="admin-page-subtitle">
                <?= $p('admin_reactions_desc') ?>
            </p>
        </div>
        <a href="/admin/reactions/create" class="btn btn-primary">
            <i class="fas fa-plus"></i>
            <?= $p('admin_reactions_add') ?>
        </a>
    </div>
</div>

<div class="admin-card">
    <table class="admin-table">
        <thead>
            <tr>
                <th class="rbs7-9ab095ba">
                    <?= $p('admin_column_id') ?>
                </th>
                <th class="rbs7-8db8d854"><?= $p('admin_reactions_emoji_label') ?></th>
                <th>
                    <?= $p('admin_column_title') ?>
                </th>
                <th><?= $p('admin_reactions_text_code') ?></th>
                <th class="rbs7-8db8d854"><?= $p('admin_reactions_order') ?></th>
                <th class="rbs7-8db8d854">
                    <?= $p('admin_column_active') ?>
                </th>
                <th class="rbs7-df7d1005"><?= $p('admin_column_actions') ?></th>
            </tr>
        </thead>
        <tbody>
            <?php if (empty($definitions)): ?>
                <tr>
                    <td colspan="7" class="text-center rbs7-0e3585e3">
                        <?= $p('admin_reactions_empty') ?>
                    </td>
                </tr>
            <?php else: ?>
                <?php foreach ($definitions as $def): ?>
                    <tr>
                        <td>
                            <?= $def->reactionDefinitionId ?>
                        </td>
                        <td class="rbs7-0fabaf4d">
                            <?= htmlspecialchars($def->emoji, ENT_QUOTES) ?>
                        </td>
                        <td><strong>
                                <?= htmlspecialchars($def->title, ENT_QUOTES) ?>
                            </strong></td>
                        <td><code><?= htmlspecialchars($def->textCode, ENT_QUOTES) ?></code></td>
                        <td>
                            <?= $def->displayOrder ?>
                        </td>
                        <td>
                            <form class="rbs7-5677b988" method="post" action="/admin/reactions/<?= $def->reactionDefinitionId ?>/toggle"
                               >
                                <input type="hidden" name="_csrf_token" value="<?= $csrfToken ?? '' ?>">
                                <button type="submit" class="btn btn-sm <?= $def->active ? 'btn-success' : 'btn-ghost' ?>">
                                    <?= $def->active ? '✅' : '❌' ?>
                                </button>
                            </form>
                        </td>
                        <td class="flex gap-1">
                            <a href="/admin/reactions/<?= $def->reactionDefinitionId ?>/edit" class="btn btn-sm btn-ghost">
                                <i class="fas fa-pen"></i>
                            </a>
                            <form class="rbs7-5677b988" method="post" action="/admin/reactions/<?= $def->reactionDefinitionId ?>/delete"
                                onsubmit="return confirm('<?= $p('system_confirm_delete') ?>');">
                                <input type="hidden" name="_csrf_token" value="<?= $csrfToken ?? '' ?>">
                                <button type="submit" class="btn btn-sm btn-ghost rbs7-a7ceb264">
                                    <i class="fas fa-trash"></i>
                                </button>
                            </form>
                        </td>
                    </tr>
                <?php endforeach; ?>
            <?php endif; ?>
        </tbody>
    </table>
</div>