<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_smilies'); $adminPage = 'smilies'; </rax:php>

<?php
$totalSmilies = count($smilies ?? []);
?>

<rax:if is="$flash_success ?? false">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i> <?= $e($flash_success) ?></div>
</rax:if>
<rax:if is="$flash_error ?? false">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i> <?= $e($flash_error) ?></div>
</rax:if>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-xl font-bold">
        <i class="fas fa-smile mr-2 text-[var(--color-primary-400)]"></i>
        <?= $p('admin_smilies') ?>
        <span class="text-dim text-sm font-normal ml-2">(<?= $totalSmilies ?>)</span>
    </h1>
</div>

<!-- Add Form -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-5 mb-6">
    <h3 class="text-sm font-semibold mb-3">
        <i class="fas fa-plus-circle mr-1 text-green-400"></i>
        <?= $p('admin_smilie_add') ?>
    </h3>
    <form method="post" action="/admin/smilies/store">
        <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />
        <div class="grid grid-cols-2 md:grid-cols-4 gap-3 mb-3">
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_title_label') ?> *</label>
                <input type="text" name="title" required
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_text') ?> *</label>
                <input type="text" name="smilie_text" placeholder=":smile:" required
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm font-mono focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_image') ?></label>
                <input type="text" name="image_url" placeholder="https://..."
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_emoji') ?></label>
                <input type="text" name="emoji_shortname" placeholder="😀"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
        </div>
        <div class="grid grid-cols-2 md:grid-cols-4 gap-3 mb-3">
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_display_order') ?></label>
                <input type="number" name="display_order" value="0" min="0" max="65535"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_category') ?></label>
                <select name="category_id"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]">
                    <?php foreach ($categories ?? [] as $cat): ?>
                        <option value="<?= (int) $cat['smilie_category_id'] ?>"><?= $e($cat['title']) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="flex items-end">
                <label class="flex items-center gap-2 text-sm cursor-pointer">
                    <input type="checkbox" name="display_in_editor" value="1" checked
                        class="w-4 h-4 rounded border-[var(--color-border-dark)] accent-[var(--color-accent)]" />
                    <?= $p('admin_smilie_show_editor') ?>
                </label>
            </div>
        </div>
        <button type="submit" class="btn btn-primary text-sm px-4 py-2 rounded-lg">
            <i class="fas fa-save mr-1"></i> <?= $p('system_save') ?>
        </button>
    </form>
</div>

<!-- Smilie List -->
<rax:if is="empty($smilies)">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-8 text-center">
        <i class="far fa-smile text-3xl text-dim mb-3"></i>
        <p class="text-dim text-sm"><?= $p('admin_smilie_empty') ?></p>
    </div>
    <rax:else />
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)] text-left text-dim text-xs uppercase">
                    <th class="px-4 py-3"><?= $p('admin_smilie_preview') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_smilie_title_label') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_smilie_code_label') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_smilie_display_order') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_smilie_show_editor') ?></th>
                    <th class="px-4 py-3 text-right"><?= $p('admin_actions') ?></th>
                </tr>
            </thead>
            <tbody>
                <rax:foreach loop="$smilies as $s">
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-[var(--color-dark-hover)]">
                        <td class="px-4 py-3 text-2xl">
                            <?php if (!empty($s['image_url'])): ?>
                                <img src="<?= $e($s['image_url']) ?>" alt="<?= $e($s['title']) ?>" class="w-6 h-6" />
                            <?php else: ?>
                                <?= $e($s['emoji_shortname'] ?? '😀') ?>
                            <?php endif; ?>
                        </td>
                        <td class="px-4 py-3"><?= $e($s['title']) ?></td>
                        <td class="px-4 py-3 font-mono text-xs text-dim"><?= $e($s['smilie_text']) ?></td>
                        <td class="px-4 py-3 text-dim text-xs"><?= (int) ($s['display_order'] ?? 0) ?></td>
                        <td class="px-4 py-3">
                            <?php if ($s['display_in_editor'] ?? true): ?>
                                <span class="text-green-400 text-xs"><i class="fas fa-check"></i></span>
                            <?php else: ?>
                                <span class="text-red-400 text-xs"><i class="fas fa-times"></i></span>
                            <?php endif; ?>
                        </td>
                        <td class="px-4 py-3 text-right flex items-center justify-end gap-2">
                            <a href="/admin/smilies/<?= (int) $s['smilie_id'] ?>/edit"
                                class="text-[var(--color-primary-400)] hover:text-[var(--color-primary-300)] text-xs">
                                <i class="fas fa-edit"></i>
                            </a>
                            <form method="post" action="/admin/smilies/<?= (int) $s['smilie_id'] ?>/delete"
                                class="inline"
                                onsubmit="event.preventDefault();raxConfirm('<?= $p('system_confirm_delete') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />
                                <button type="submit" class="text-red-400 hover:text-red-300 text-xs">
                                    <i class="fas fa-trash"></i>
                                </button>
                            </form>
                        </td>
                    </tr>
                </rax:foreach>
            </tbody>
        </table>
    </div>
</rax:if>