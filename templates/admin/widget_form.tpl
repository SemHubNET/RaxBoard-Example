<rax:extends template="admin/layout" />

<rax:section name="content">
<div class="flex items-center justify-between mb-6">
    <h1 class="text-2xl font-bold"><?= $widget ? $p('admin_widget_edit') : $p('admin_widget_add') ?></h1>
    <a href="/admin/widgets" class="btn btn-ghost btn-sm">
        <i class="fas fa-arrow-left mr-1"></i> <?= $p('back') ?>
    </a>
</div>

<?php if (!empty($error)): ?>
<div class="alert alert-danger mb-4">
    <i class="fas fa-exclamation-circle mr-1"></i> <?= $e($error) ?>
</div>
<?php endif; ?>

<form method="post" action="/admin/widgets/save" class="card p-6">
    <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
    <?php if ($widget): ?>
    <input type="hidden" name="id" value="<?= $e((string) $widget['id']) ?>">
    <?php endif; ?>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <!-- Left column -->
        <div class="space-y-4">
            <!-- Widget Key -->
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_widget_key') ?></label>
                <input type="text" name="widget_key" 
                       value="<?= $e($widget ? $widget['widget_key'] : '') ?>"
                       <?= $widget ? 'readonly' : '' ?>
                       class="form-control w-full <?= $widget ? 'opacity-60' : '' ?>"
                       placeholder="my_sidebar_widget" required>
                <p class="text-xs text-dim mt-1"><?= $p('admin_widget_key_help') ?></p>
            </div>

            <!-- Definition -->
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_widget_definition') ?></label>
                <select name="definition_id" class="form-control w-full" <?= $widget ? 'disabled' : '' ?>>
                    <?php foreach ($definitions as $def): ?>
                    <option value="<?= $e((string) $def['id']) ?>"
                            <?= ($widget && (int)$widget['definition_id'] === (int)$def['id']) ? 'selected' : '' ?>>
                        <?= $e($def['definition_key']) ?>
                    </option>
                    <?php endforeach; ?>
                </select>
                <?php if ($widget): ?>
                <input type="hidden" name="definition_id" value="<?= $e((string) $widget['definition_id']) ?>">
                <?php endif; ?>
            </div>

            <!-- Position -->
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_widget_position') ?></label>
                <select name="position_id" class="form-control w-full">
                    <?php foreach ($positions as $pos): ?>
                    <option value="<?= $e((string) $pos['id']) ?>"
                            <?= ($widget && (int)$widget['position_id'] === (int)$pos['id']) ? 'selected' : '' ?>>
                        <?= $e($pos['position_key']) ?> — <?= $e($pos['description'] ?? '') ?>
                    </option>
                    <?php endforeach; ?>
                </select>
            </div>

            <!-- Custom Title -->
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_widget_custom_title') ?></label>
                <input type="text" name="title" 
                       value="<?= $e($widget ? ($widget['title'] ?? '') : '') ?>"
                       class="form-control w-full"
                       placeholder="<?= $p('admin_widget_custom_title_help') ?>">
            </div>

            <!-- Display Order -->
            <div class="flex gap-4">
                <div class="flex-1">
                    <label class="block text-sm font-medium mb-1"><?= $p('admin_widget_order') ?></label>
                    <input type="number" name="display_order" 
                           value="<?= $e((string) ($widget ? $widget['display_order'] : 10)) ?>"
                           class="form-control w-full" min="0" max="9999">
                </div>
                <div class="flex-1">
                    <label class="block text-sm font-medium mb-1"><?= $p('admin_widget_condition') ?></label>
                    <select name="display_condition" class="form-control w-full">
                        <option value="" <?= ($widget && empty($widget['display_condition'])) ? 'selected' : '' ?>><?= $p('admin_widget_condition_always') ?></option>
                        <option value="logged_in" <?= ($widget && ($widget['display_condition'] ?? '') === 'logged_in') ? 'selected' : '' ?>><?= $p('admin_widget_condition_logged_in') ?></option>
                        <option value="guest" <?= ($widget && ($widget['display_condition'] ?? '') === 'guest') ? 'selected' : '' ?>><?= $p('admin_widget_condition_guest') ?></option>
                    </select>
                </div>
            </div>

            <!-- Display Pages -->
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_widget_display_pages') ?></label>
                <select name="display_pages" class="form-control w-full">
                    <option value="all" <?= ($widget && ($widget['display_pages'] ?? 'all') === 'all') ? 'selected' : '' ?>><?= $p('admin_widget_pages_all') ?></option>
                    <option value="home" <?= ($widget && ($widget['display_pages'] ?? '') === 'home') ? 'selected' : '' ?>><?= $p('admin_widget_pages_home') ?></option>
                    <option value="forum" <?= ($widget && ($widget['display_pages'] ?? '') === 'forum') ? 'selected' : '' ?>><?= $p('admin_widget_pages_forum') ?></option>
                    <option value="thread" <?= ($widget && ($widget['display_pages'] ?? '') === 'thread') ? 'selected' : '' ?>><?= $p('admin_widget_pages_thread') ?></option>
                    <option value="members" <?= ($widget && ($widget['display_pages'] ?? '') === 'members') ? 'selected' : '' ?>><?= $p('admin_widget_pages_members') ?></option>
                </select>
                <p class="text-xs text-dim mt-1"><?= $p('admin_widget_display_pages_help') ?></p>
            </div>

            <!-- Active -->
            <div class="flex items-center gap-2">
                <input type="hidden" name="active" value="0">
                <input type="checkbox" name="active" value="1" id="active"
                       <?= (!$widget || $widget['active']) ? 'checked' : '' ?>
                       class="accent-[var(--color-primary-500)]">
                <label for="active" class="text-sm font-medium cursor-pointer"><?= $p('admin_widget_active') ?></label>
            </div>
        </div>

        <!-- Right column: Options JSON -->
        <div>
            <label class="block text-sm font-medium mb-1">
                <i class="fas fa-sliders mr-1 text-[var(--color-primary-500)]"></i>
                <?= $p('admin_widget_options') ?>
            </label>
            <textarea name="options" rows="16" 
                      class="form-control w-full font-mono text-xs"
                      placeholder='{"limit": 5}'><?= $e($widget ? ($widget['options'] ?? '{}') : '{}') ?></textarea>
            <p class="text-xs text-dim mt-1"><?= $p('admin_widget_options_help') ?></p>
        </div>
    </div>

    <div class="flex items-center justify-end gap-3 mt-6 pt-4 border-t border-[var(--color-border)] dark:border-[var(--color-border-dark)]">
        <a href="/admin/widgets" class="btn btn-ghost btn-sm"><?= $p('cancel') ?></a>
        <button type="submit" class="btn btn-primary btn-sm">
            <i class="fas fa-save mr-1"></i> <?= $p('save') ?>
        </button>
    </div>
</form>
</rax:section>
