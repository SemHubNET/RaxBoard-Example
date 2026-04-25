<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin_smilie_edit_title');
    $adminPage = 'smilies';
</rax:php>

<rax:if is="$flash_error ?? false">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i> <?= $e($flash_error) ?></div>
</rax:if>

<div class="mb-4">
    <a href="/admin/smilies" class="text-xs text-dim hover:text-[var(--color-primary-400)]">
        <i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_smilie_back') ?>
    </a>
</div>

<form method="POST" action="/admin/smilies/<?= (int) $smilie['smilie_id'] ?>/update">
    <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />

    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-5 mb-4">
        <h3 class="text-sm font-bold mb-4">
            <i class="fas fa-edit mr-1 text-[var(--color-primary-400)]"></i>
            <?= $p('admin_smilie_edit_title') ?>:
            <?php if (!empty($smilie['image_url'])): ?>
                <img src="<?= $e($smilie['image_url']) ?>" alt="" class="w-5 h-5 inline ml-1" />
            <?php else: ?>
                <span class="ml-1"><?= $e($smilie['emoji_shortname'] ?? '') ?></span>
            <?php endif; ?>
        </h3>

        <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-4">
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_title_label') ?> *</label>
                <input type="text" name="title" required value="<?= $e($smilie['title'] ?? '') ?>"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_text') ?> *</label>
                <input type="text" name="smilie_text" required value="<?= $e($smilie['smilie_text'] ?? '') ?>"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm font-mono focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_image') ?></label>
                <input type="text" name="image_url" value="<?= $e($smilie['image_url'] ?? '') ?>"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_emoji') ?></label>
                <input type="text" name="emoji_shortname" value="<?= $e($smilie['emoji_shortname'] ?? '') ?>"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
        </div>
        <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-4">
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_display_order') ?></label>
                <input type="number" name="display_order" min="0" max="65535"
                    value="<?= (int) ($smilie['display_order'] ?? 0) ?>"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim"><?= $p('admin_smilie_category') ?></label>
                <select name="category_id"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]">
                    <?php foreach ($categories ?? [] as $cat): ?>
                        <option value="<?= (int) $cat['smilie_category_id'] ?>" <?php if ((int) ($smilie['category_id'] ?? 1) === (int) $cat['smilie_category_id']): ?>selected<?php endif; ?>>
                            <?= $e($cat['title']) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="flex items-end">
                <label class="flex items-center gap-2 text-sm cursor-pointer">
                    <input type="checkbox" name="display_in_editor" value="1" <?php if ($smilie['display_in_editor'] ?? true): ?>checked<?php endif; ?>
                        class="w-4 h-4 rounded border-[var(--color-border-dark)] accent-[var(--color-accent)]" />
                    <?= $p('admin_smilie_show_editor') ?>
                </label>
            </div>
        </div>
    </div>

    <div class="flex items-center gap-3">
        <button type="submit" class="btn btn-primary text-sm px-4 py-2 rounded-lg">
            <i class="fas fa-save mr-1"></i> <?= $p('system_save') ?>
        </button>
        <a href="/admin/smilies" class="btn btn-secondary text-sm px-4 py-2 rounded-lg">
            <?= $p('system_cancel') ?>
        </a>
    </div>
</form>