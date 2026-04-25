<rax:extends template="admin/layout" />

<rax:php>
    $isEdit = $isEdit ?? false;
    $pageTitle = $isEdit ? ($p('admin.nav_edit') ?? 'Edit Navigation') : ($p('admin.nav_add') ?? 'Add Navigation');
    $adminPage = 'navigation';
</rax:php>

<div class="mb-4 flex items-center justify-between">
    <h2 class="text-xl font-bold">
        <?= $pageTitle ?>
    </h2>
    <a href="/admin/navigation" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin.btn_back') ?? 'Back' ?>
    </a>
</div>

<div class="card">
    <div class="card-body p-6">
        <form method="POST" action="/admin/navigation/save">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
            <input type="hidden" name="is_edit" value="<?= $isEdit ? '1' : '0' ?>">

            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <!-- Nav ID -->
                <div class="form-group mb-0">
                    <label for="nav_id"><i class="fas fa-fingerprint text-dim text-xs mr-0.5"></i>
                        <?= $p('admin.nav_field_id') ?? 'Navigation ID' ?>
                    </label>
                    <input type="text" id="nav_id" name="nav_id" class="form-control text-sm font-mono"
                        value="<?= htmlspecialchars($entry->navId ?? '') ?>" placeholder="my_nav_entry"
                        pattern="[a-z0-9_.\-]{1,50}" <?= $isEdit ? 'readonly' : 'required' ?>>
                    <rax:if is="!$isEdit">
                        <p class="text-[0.6rem] text-dim mt-1">a-z, 0-9, _, -, . only. Max 50 chars.</p>
                    </rax:if>
                </div>

                <!-- Title -->
                <div class="form-group mb-0">
                    <label for="title"><i class="fas fa-heading text-dim text-xs mr-0.5"></i>
                        <?= $p('admin.nav_field_title') ?? 'Title' ?>
                    </label>
                    <input type="text" id="title" name="title" class="form-control text-sm"
                        value="<?= htmlspecialchars($entry->titlePhrase ?? '') ?>"
                        placeholder="<?= $p('admin_nav_title_placeholder') ?>" required>
                </div>

                <!-- Link / URL -->
                <div class="form-group mb-0">
                    <label for="link"><i class="fas fa-link text-dim text-xs mr-0.5"></i>
                        <?= $p('admin.nav_field_link') ?? 'URL / Route' ?>
                    </label>
                    <input type="text" id="link" name="link" class="form-control text-sm"
                        value="<?= htmlspecialchars($entry->link ?? '') ?>" placeholder="/forums or https://...">
                </div>

                <!-- Target -->
                <div class="form-group mb-0">
                    <label for="target"><i class="fas fa-up-right-from-square text-dim text-xs mr-0.5"></i>
                        <?= $p('admin.nav_field_target') ?? 'Link Target' ?>
                    </label>
                    <select id="target" name="target" class="form-control text-sm">
                        <option value="_self" <?= ($entry->target ?? '_self') === '_self' ? 'selected' : '' ?>>Same Window
                            (_self)</option>
                        <option value="_blank" <?= ($entry->target ?? '_self') === '_blank' ? 'selected' : '' ?>>New Tab
                            (_blank)</option>
                    </select>
                </div>

                <!-- Parent -->
                <div class="form-group mb-0">
                    <label for="parent_nav_id"><i class="fas fa-sitemap text-dim text-xs mr-0.5"></i>
                        <?= $p('admin.nav_field_parent') ?? 'Parent Entry' ?>
                    </label>
                    <select id="parent_nav_id" name="parent_nav_id" class="form-control text-sm">
                        <option value="">—
                            <?= $p('admin.nav_root') ?? 'Root (top level)' ?> —
                        </option>
                        <rax:if is="isset($allItems)">
                            <rax:foreach loop="$allItems as $navItem">
                                <?php if (($navItem['nav_id'] ?? '') !== ($entry->navId ?? '___')): ?>
                                    <option value="<?= htmlspecialchars($navItem['nav_id'] ?? '') ?>"
                                        <?= ($entry->parentNavId ?? '') === ($navItem['nav_id'] ?? '') ? 'selected' : '' ?>>
                                        <?= htmlspecialchars($navItem['title_phrase'] ?? $navItem['nav_id'] ?? '') ?>
                                    </option>
                                <?php endif; ?>
                            </rax:foreach>
                        </rax:if>
                    </select>
                </div>

                <!-- Nav Type -->
                <div class="form-group mb-0">
                    <label for="nav_type"><i class="fas fa-layer-group text-dim text-xs mr-0.5"></i>
                        <?= $p('admin.nav_field_type') ?? 'Type' ?>
                    </label>
                    <select id="nav_type" name="nav_type" class="form-control text-sm">
                        <option value="basic" <?= ($entry->navType ?? 'basic') === 'basic' ? 'selected' : '' ?>>Basic
                            (URL)</option>
                        <option value="node" <?= ($entry->navType ?? '') === 'node' ? 'selected' : '' ?>>Node (Forum)
                        </option>
                        <option value="callback" <?= ($entry->navType ?? '') === 'callback' ? 'selected' : '' ?>>Callback
                        </option>
                    </select>
                </div>

                <!-- Display Order -->
                <div class="form-group mb-0">
                    <label for="display_order"><i class="fas fa-sort text-dim text-xs mr-0.5"></i>
                        <?= $p('admin.nav_field_order') ?? 'Display Order' ?>
                    </label>
                    <input type="number" id="display_order" name="display_order" class="form-control text-sm"
                        value="<?= (int) ($entry->displayOrder ?? 10) ?>" min="0">
                </div>

                <!-- Icon Class -->
                <div class="form-group mb-0">
                    <label for="icon_class"><i class="fas fa-icons text-dim text-xs mr-0.5"></i>
                        <?= $p('admin.nav_field_icon') ?? 'Icon Class' ?>
                    </label>
                    <input type="text" id="icon_class" name="icon_class" class="form-control text-sm"
                        value="<?= htmlspecialchars($entry->iconClass ?? '') ?>" placeholder="fa-home or fas fa-cog">
                </div>

                <!-- Enabled -->
                <div class="form-group mb-0">
                    <label class="flex items-center gap-2 cursor-pointer mt-5">
                        <input type="hidden" name="enabled" value="0">
                        <input type="checkbox" name="enabled" value="1" <?= ($entry->enabled ?? true) ? 'checked' : '' ?>
                            class="w-4 h-4 rounded accent-[var(--color-primary-500)]">
                        <span class="text-sm">
                            <?= $p('admin.nav_field_enabled') ?? 'Enabled' ?>
                        </span>
                    </label>
                </div>
            </div>

            <!-- Condition Expression -->
            <div class="form-group mt-4">
                <label for="condition_expression"><i class="fas fa-shield-halved text-dim text-xs mr-0.5"></i>
                    <?= $p('admin.nav_field_condition') ?? 'Visibility Condition' ?>
                </label>
                <input type="text" id="condition_expression" name="condition_expression"
                    class="form-control text-sm font-mono"
                    value="<?= htmlspecialchars($entry->conditionExpression ?? '') ?>"
                    placeholder="is_admin, user_group:3, !guest (leave empty = visible to all)">
                <p class="text-[0.6rem] text-dim mt-1">
                    Examples: <code>is_admin</code> (admin only), <code>!guest</code> (logged-in only),
                    <code>user_group:3</code> (specific group)
                </p>
            </div>

            <div class="flex items-center justify-end gap-2 pt-4 border-t border-[var(--color-border-dark)]">
                <a href="/admin/navigation" class="btn btn-ghost">
                    <?= $p('admin.btn_cancel') ?? 'Cancel' ?>
                </a>
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save mr-1"></i>
                    <?= $isEdit ? ($p('admin.btn_update') ?? 'Update') : ($p('admin.btn_create') ?? 'Create') ?>
                </button>
            </div>
        </form>
    </div>
</div>