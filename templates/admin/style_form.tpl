<rax:extends template="admin/layout" />

<rax:php> $pageTitle = ($isEdit ? $p('admin.style_edit') : $p('admin.style_add')); $adminPage = 'styles'; </rax:php>

<div class="flex items-center justify-between mb-4">
    <div></div>
    <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_back') ?></a>
</div>

<div class="card p-5">
    <form method="POST" action="/admin/styles/save">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <rax:if is="$isEdit">
        <input type="hidden" name="is_edit" value="1">
        <input type="hidden" name="style_id" value="<?= (int) ($entry['id'] ?? 0) ?>">
        </rax:if>

        <!-- Title -->
        <div class="form-group mb-4">
            <label for="title" class="text-xs font-medium text-dim mb-1 block"><?= $p('admin.style_name') ?></label>
            <input type="text" id="title" name="title" class="form-control"
                   value="<?= htmlspecialchars($entry['title'] ?? '') ?>" required maxlength="100"
                   placeholder="<?= $p('admin.style_name_placeholder') ?>">
        </div>

        <!-- Description -->
        <div class="form-group mb-4">
            <label for="description" class="text-xs font-medium text-dim mb-1 block"><?= $p('admin_description') ?></label>
            <input type="text" id="description" name="description" class="form-control"
                   value="<?= htmlspecialchars($entry['description'] ?? '') ?>" maxlength="255"
                   placeholder="<?= $p('admin.style_desc_placeholder') ?>">
        </div>

        <!-- Parent -->
        <div class="form-group mb-4">
            <label for="parent_id" class="text-xs font-medium text-dim mb-1 block"><?= $p('admin.style_parent') ?></label>
            <select id="parent_id" name="parent_id" class="form-control">
                <option value="0">(<?= $p('admin.style_no_parent') ?>)</option>
                <rax:foreach loop="$allStyles as $s">
                    <rax:if is="$isEdit && (int) $s['id'] === (int) ($entry['id'] ?? 0)">
                    <rax:else />
                    <option value="<?= (int) $s['id'] ?>"
                        <?= ($isEdit && (int) ($entry['parent_id'] ?? 0) === (int) $s['id']) ? 'selected' : '' ?>>
                        <?= htmlspecialchars($s['title']) ?>
                    </option>
                    </rax:if>
                </rax:foreach>
            </select>
        </div>

        <!-- Checkboxes -->
        <div class="flex gap-6 mb-5">
            <label class="flex items-center gap-2 text-sm">
                <input type="checkbox" name="user_selectable" value="1" class="w-4 h-4 rounded"
                    <?= (!$isEdit || !empty($entry['user_selectable'])) ? 'checked' : '' ?>>
                <span><?= $p('admin.style_user_selectable') ?></span>
            </label>
            <label class="flex items-center gap-2 text-sm">
                <input type="checkbox" name="enable_variations" value="1" class="w-4 h-4 rounded"
                    <?= (!$isEdit || !empty($entry['enable_variations'])) ? 'checked' : '' ?>>
                <span><?= $p('admin.style_enable_variations') ?></span>
            </label>
        </div>

        <!-- Buttons -->
        <div class="flex gap-2">
            <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i>
                <?= $p('admin_save') ?></button>
            <a href="/admin/styles" class="btn btn-ghost"><?= $p('admin_cancel') ?></a>
        </div>
    </form>
</div>
