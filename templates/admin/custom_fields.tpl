<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_custom_field_title'); $adminPage = 'custom_fields'; </rax:php>

<!-- Alerts -->
<rax:if is="isset($_GET['saved'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_custom_field_saved') ?>
    </div>
</rax:if>
<rax:if is="isset($_GET['deleted'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_custom_field_deleted') ?>
    </div>
</rax:if>
<rax:if is="isset($_GET['imported'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_custom_field_imported') ?>:
        <?= (int) ($_GET['created'] ?? 0) ?> <?= $p('admin_custom_field_stat_created') ?>,
        <?= (int) ($_GET['updated'] ?? 0) ?> <?= $p('admin_custom_field_stat_updated') ?>
        <rax:if is="($_GET['errors'] ?? 0) > 0">
            ,
            <?= (int) $_GET['errors'] ?> <?= $p('admin_custom_field_stat_errors') ?>
        </rax:if>
    </div>
</rax:if>
<rax:if is="isset($_GET['batch_deleted'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= (int) $_GET['batch_deleted'] ?> <?= $p('admin_custom_field_batch_deleted') ?? 'fields deleted' ?>
    </div>
</rax:if>

<!-- Header + Actions -->
<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <div>
        <p class="text-xs text-dim">
            <?= $p('admin_custom_field_subtitle') ?>
            —
            <?= $counts['user'] ?? 0 ?>
            <?= $p('admin_custom_field_user_fields') ?>,
            <?= $counts['thread'] ?? 0 ?>
            <?= $p('admin_custom_field_thread_fields') ?>
        </p>
    </div>
    <div class="flex flex-wrap gap-2">
        <a href="/admin/custom-fields/create?target=user" class="btn btn-sm btn-primary"><i
                class="fas fa-user-plus mr-1"></i>
            <?= $p('admin_custom_field_add_user') ?>
        </a>
        <a href="/admin/custom-fields/create?target=thread" class="btn btn-sm btn-primary"><i
                class="fas fa-comments mr-1"></i>
            <?= $p('admin_custom_field_add_thread') ?>
        </a>
        <a href="/admin/custom-fields/export" class="btn btn-sm btn-ghost" target="_blank"><i
                class="fas fa-file-export mr-1"></i>
            <?= $p('admin_custom_field_export') ?>
        </a>
    </div>
</div>

<!-- Search + Filter -->
<form method="GET" action="/admin/custom-fields" class="mb-4">
    <div class="flex gap-2">
        <input type="text" name="search" value="<?= htmlspecialchars($search ?? '') ?>"
            placeholder="<?= $p('admin_custom_field_search_placeholder') ?>" class="form-control text-sm flex-1">
        <select name="target" class="form-control text-sm w-auto">
            <option value="">
                <?= $p('admin_custom_field_all_targets') ?>
            </option>
            <option value="user" <?= ($targetFilter ?? '') === 'user' ? 'selected' : '' ?>>
                <?= $p('admin_custom_field_user_fields') ?>
            </option>
            <option value="thread" <?= ($targetFilter ?? '') === 'thread' ? 'selected' : '' ?>>
                <?= $p('admin_custom_field_thread_fields') ?>
            </option>
        </select>
        <button type="submit" class="btn btn-sm btn-ghost"><i class="fas fa-search"></i></button>
        <rax:if is="!empty($search) || !empty($targetFilter)">
            <a href="/admin/custom-fields" class="btn btn-sm btn-ghost"><i class="fas fa-times"></i></a>
        </rax:if>
    </div>
</form>

<!-- Import JSON (collapsible) -->
<details class="mb-4">
    <summary class="text-xs text-dim cursor-pointer hover:text-[var(--color-text)]">
        <i class="fas fa-file-import mr-1"></i>
        <?= $p('admin_custom_field_import') ?>
    </summary>
    <form method="POST" action="/admin/custom-fields/import" class="mt-2">
        <textarea name="import_json" rows="4" class="form-control text-xs font-mono w-full mb-2"
            placeholder="<?= $p('admin_custom_field_import_placeholder') ?>"></textarea>
        <button type="submit" class="btn btn-sm btn-primary"><i class="fas fa-upload mr-1"></i>
            <?= $p('admin_custom_field_import_btn') ?>
        </button>
    </form>
</details>

<!-- Fields Table -->
<div class="card" x-data="customFieldsList()">
    <!-- Batch Actions Bar -->
    <div x-show="selectedIds.length > 0" x-transition
        class="px-4 py-2 flex items-center gap-3 border-b border-[var(--color-border)] rbs7-b12caa7c"
       >
        <span class="text-xs font-medium rbs7-6fb3ea64">
            <span x-text="selectedIds.length"></span> <?= $p('admin_custom_field_selected') ?? 'selected' ?>
        </span>
        <button @click="batchDelete()" class="btn btn-xs btn-ghost text-red-400">
            <i class="fas fa-trash mr-1"></i> <?= $p('admin_custom_field_batch_delete') ?? 'Delete Selected' ?>
        </button>
        <button @click="selectedIds = []" class="btn btn-xs btn-ghost">
            <i class="fas fa-times mr-1"></i> <?= $p('admin_cancel') ?? 'Cancel' ?>
        </button>
    </div>

    <div class="overflow-x-auto">
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border)]">
                    <th class="w-8 px-2 py-2 text-center">
                        <input type="checkbox" class="form-checkbox" @change="toggleAll($event)"
                            :checked="selectedIds.length === fieldIds.length && fieldIds.length > 0">
                    </th>
                    <th class="w-8 px-1 py-2 text-center text-dim">
                        <i class="fas fa-grip-vertical text-xs"></i>
                    </th>
                    <th class="text-left px-4 py-2 font-medium text-dim">
                        <?= $p('admin_custom_field_col_id') ?>
                    </th>
                    <th class="text-left px-4 py-2 font-medium text-dim">
                        <?= $p('admin_custom_field_col_title') ?>
                    </th>
                    <th class="text-left px-4 py-2 font-medium text-dim">
                        <?= $p('admin_custom_field_col_type') ?>
                    </th>
                    <th class="text-left px-4 py-2 font-medium text-dim">
                        <?= $p('admin_custom_field_col_target') ?>
                    </th>
                    <th class="text-left px-4 py-2 font-medium text-dim">
                        <?= $p('admin_custom_field_col_group') ?>
                    </th>
                    <th class="text-center px-4 py-2 font-medium text-dim">
                        <?= $p('admin_custom_field_col_required') ?>
                    </th>
                    <th class="text-center px-4 py-2 font-medium text-dim">
                        <?= $p('admin_custom_field_col_visibility') ?>
                    </th>
                    <th class="text-right px-4 py-2 font-medium text-dim">
                        <?= $p('admin_custom_field_col_actions') ?>
                    </th>
                </tr>
            </thead>
            <tbody id="sortable-fields">
                <rax:if is="empty($fields)">
                    <tr>
                        <td colspan="10" class="px-4 py-8 text-center text-dim">
                            <i class="fas fa-inbox text-2xl mb-2 block"></i>
                            <?= $p('admin_custom_field_no_fields') ?>
                        </td>
                    </tr>
                    <rax:else />
                    <rax:foreach loop="$fields as $field">
                        <tr class="border-b border-[var(--color-border)] hover:bg-[var(--color-surface-raised)] transition-colors sortable-row"
                            data-field-id="<?= htmlspecialchars($field->field_id) ?>">
                            <td class="px-2 py-2 text-center">
                                <input type="checkbox" class="form-checkbox"
                                    value="<?= htmlspecialchars($field->field_id) ?>"
                                    @change="toggleSelect($event, '<?= htmlspecialchars($field->field_id) ?>')"
                                    :checked="selectedIds.includes('<?= htmlspecialchars($field->field_id) ?>')">
                            </td>
                            <td class="px-1 py-2 text-center drag-handle cursor-grab active:cursor-grabbing">
                                <i class="fas fa-grip-vertical text-xs text-dim"></i>
                            </td>
                            <td class="px-4 py-2">
                                <code
                                    class="text-xs bg-[var(--color-muted)] px-1.5 py-0.5 rounded"><?= htmlspecialchars($field->field_id) ?></code>
                            </td>
                            <td class="px-4 py-2">
                                <div class="font-medium">
                                    <?= htmlspecialchars($field->title) ?>
                                </div>
                                <rax:if is="$field->description">
                                    <div class="text-xs text-dim">
                                        <?= htmlspecialchars($field->description) ?>
                                    </div>
                                </rax:if>
                            </td>
                            <td class="px-4 py-2">
                                <?php
                                $typeIcons = [
                                    'textbox' => 'fas fa-font',
                                    'textarea' => 'fas fa-align-left',
                                    'bbcode' => 'fas fa-code',
                                    'select' => 'fas fa-list',
                                    'radio' => 'fas fa-circle-dot',
                                    'checkbox' => 'fas fa-square-check',
                                    'multiselect' => 'fas fa-list-check',
                                    'stars' => 'fas fa-star',
                                ];
                                $icon = $typeIcons[$field->field_type] ?? 'fas fa-question';
                                ?>
                                <span class="inline-flex items-center gap-1 text-xs">
                                    <i class="<?= $icon ?> text-[var(--color-primary-500)]"></i>
                                    <?= htmlspecialchars($field->field_type) ?>
                                </span>
                            </td>
                            <td class="px-4 py-2">
                                <span class="badge <?= $field->target === 'user' ? 'badge-primary' : 'badge-info' ?>">
                                    <i
                                        class="<?= $field->target === 'user' ? 'fas fa-user' : 'fas fa-comments' ?> mr-0.5"></i>
                                    <?= $field->target ?>
                                </span>
                            </td>
                            <td class="px-4 py-2 text-xs text-dim">
                                <?= htmlspecialchars($field->display_group) ?>
                            </td>
                            <td class="px-4 py-2 text-center">
                                <rax:if is="$field->required">
                                    <i class="fas fa-asterisk text-red-400 text-xs"></i>
                                    <rax:else />
                                    <span class="text-dim">—</span>
                                </rax:if>
                            </td>
                            <td class="px-4 py-2">
                                <div class="flex flex-wrap items-center gap-1">
                                    <rax:if is="$field->target === 'user'">
                                        <?php if ($field->show_registration): ?>
                                            <span
                                                class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded text-[10px] font-semibold rbs7-ac451204"
                                               
                                                title="<?= $p('admin_custom_field_show_registration') ?>">
                                                <i class="fas fa-user-plus rbs7-a3420541"></i>
                                                <?= $p('admin_custom_field_badge_reg') ?>
                                            </span>
                                        <?php endif; ?>
                                        <?php if ($field->viewable_profile): ?>
                                            <span
                                                class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded text-[10px] font-semibold rbs7-75aa69f6"
                                               
                                                title="<?= $p('admin_custom_field_viewable_profile') ?>">
                                                <i class="fas fa-id-card rbs7-a3420541"></i>
                                                <?= $p('admin_custom_field_badge_profile') ?>
                                            </span>
                                        <?php endif; ?>
                                        <?php if ($field->viewable_message): ?>
                                            <span
                                                class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded text-[10px] font-semibold rbs7-75b55304"
                                               
                                                title="<?= $p('admin_custom_field_viewable_message') ?>">
                                                <i class="fas fa-message rbs7-a3420541"></i>
                                                <?= $p('admin_custom_field_badge_postbit') ?>
                                            </span>
                                        <?php endif; ?>
                                        <?php if ($field->moderator_editable): ?>
                                            <span
                                                class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded text-[10px] font-semibold rbs7-5fce0d04"
                                               
                                                title="<?= $p('admin_custom_field_moderator_editable') ?>">
                                                <i class="fas fa-shield-halved rbs7-a3420541"></i>
                                                <?= $p('admin_custom_field_badge_mod') ?>
                                            </span>
                                        <?php endif; ?>
                                        <?php if (!$field->show_registration && !$field->viewable_profile && !$field->viewable_message && !$field->moderator_editable): ?>
                                            <span class="text-xs text-dim">—</span>
                                        <?php endif; ?>
                                        <rax:else />
                                        <?php if ($field->viewable_message): ?>
                                            <span
                                                class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded text-[10px] font-semibold rbs7-75b55304"
                                               
                                                title="<?= $p('admin_custom_field_viewable_message') ?>">
                                                <i class="fas fa-message rbs7-a3420541"></i>
                                                <?= $p('admin_custom_field_badge_postbit') ?>
                                            </span>
                                        <?php else: ?>
                                            <span
                                                class="text-xs text-dim"><?= htmlspecialchars($field->display_group) ?></span>
                                        <?php endif; ?>
                                    </rax:if>
                                </div>
                            </td>
                            <td class="px-4 py-2 text-right">
                                <div class="flex items-center justify-end gap-1">
                                    <a href="/admin/custom-fields/<?= htmlspecialchars($field->field_id) ?>/edit"
                                        class="btn btn-xs btn-ghost" title="<?= $p('admin_custom_field_edit') ?>"><i
                                            class="fas fa-pen-to-square"></i></a>
                                    <button type="button" class="btn btn-xs btn-ghost text-red-400"
                                        @click="confirmDelete('<?= htmlspecialchars($field->field_id) ?>', '<?= htmlspecialchars(addslashes($field->title)) ?>')"
                                        title="<?= $p('admin_custom_field_delete') ?>">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </rax:foreach>
                </rax:if>
            </tbody>
        </table>
    </div>
</div>

<!-- Delete Confirmation Modal -->
<div x-data="{ show: false, fieldId: '', fieldTitle: '', isBatch: false, batchCount: 0 }" x-show="show"
    x-transition:enter="transition ease-out duration-200" x-transition:enter-start="opacity-0"
    x-transition:enter-end="opacity-100" x-transition:leave="transition ease-in duration-100"
    x-transition:leave-start="opacity-100" x-transition:leave-end="opacity-0"
    x-on:open-delete-modal.window="show = true; fieldId = $event.detail.fieldId; fieldTitle = $event.detail.fieldTitle; isBatch = $event.detail.isBatch || false; batchCount = $event.detail.batchCount || 0"
    x-on:keydown.escape.window="show = false" class="fixed inset-0 z-50 flex items-center justify-center p-4 rbs7-cb458930"
   >
    <!-- Backdrop -->
    <div class="absolute inset-0 bg-black/60 backdrop-blur-sm" @click="show = false"></div>
    <!-- Modal -->
    <div class="relative rounded-xl p-6 w-full max-w-sm shadow-2xl rbs7-6c930793"
       >
        <div class="text-center mb-4">
            <div class="w-14 h-14 rounded-full mx-auto mb-3 flex items-center justify-center rbs7-1dd457b2"
               >
                <i class="fas fa-exclamation-triangle text-2xl text-red-400"></i>
            </div>
            <h3 class="text-lg font-semibold mb-1 rbs7-34cc8f70">
                <?= $p('admin_custom_field_delete_confirm_title') ?? 'Delete Custom Field' ?>
            </h3>
            <p class="text-sm text-dim">
                <template x-if="!isBatch">
                    <span><?= $p('admin_custom_field_delete_confirm') ?? 'Are you sure you want to delete' ?> <strong class="rbs7-34cc8f70"
                            x-text="fieldTitle"></strong>?</span>
                </template>
                <template x-if="isBatch">
                    <span><?= $p('admin_custom_field_batch_delete_confirm') ?? 'Are you sure you want to delete' ?>
                        <strong class="rbs7-34cc8f70" x-text="batchCount"></strong>
                        <?= $p('admin_custom_field_fields') ?? 'fields' ?>?</span>
                </template>
            </p>
            <p class="text-xs text-red-300 mt-2">
                <i class="fas fa-info-circle mr-1"></i>
                <?= $p('admin_custom_field_delete_warning') ?? 'This will also remove all saved values for this field. This action cannot be undone.' ?>
            </p>
        </div>
        <div class="flex gap-2">
            <button @click="show = false" class="btn btn-sm btn-ghost flex-1">
                <?= $p('admin_cancel') ?? 'Cancel' ?>
            </button>
            <template x-if="!isBatch">
                <form :action="'/admin/custom-fields/' + fieldId + '/delete'" method="POST" class="flex-1">
                    <button type="submit" class="btn btn-sm w-full rbs7-0b5dc52f">
                        <i class="fas fa-trash mr-1"></i> <?= $p('admin_custom_field_delete') ?? 'Delete' ?>
                    </button>
                </form>
            </template>
            <template x-if="isBatch">
                <form action="/admin/custom-fields/batch-delete" method="POST" class="flex-1" x-ref="batchDeleteForm">
                    <input type="hidden" name="field_ids" :value="fieldId">
                    <button type="submit" class="btn btn-sm w-full rbs7-0b5dc52f">
                        <i class="fas fa-trash mr-1"></i> <?= $p('admin_custom_field_delete') ?? 'Delete' ?>
                    </button>
                </form>
            </template>
        </div>
    </div>
</div>

<!-- SortableJS CDN -->
<script src="https://cdn.jsdelivr.net/npm/sortablejs@1.15.6/Sortable.min.js"></script>

<script>
    function customFieldsList() {
        return {
            selectedIds: [],
            fieldIds: [<?php if (!empty($fields)): ?><?php echo implode(',', array_map(fn($f) => "'" . htmlspecialchars($f->field_id) . "'", $fields)); ?><?php endif; ?>],

            init() {
                // Initialize SortableJS on table tbody
                const tbody = document.getElementById('sortable-fields');
                if (tbody && tbody.querySelectorAll('.sortable-row').length > 0) {
                    new Sortable(tbody, {
                        handle: '.drag-handle',
                        animation: 200,
                        ghostClass: 'sortable-ghost',
                        chosenClass: 'sortable-chosen',
                        onEnd: (evt) => {
                            this.saveOrder();
                        }
                    });
                }
            },

            toggleAll(event) {
                if (event.target.checked) {
                    this.selectedIds = [...this.fieldIds];
                } else {
                    this.selectedIds = [];
                }
            },

            toggleSelect(event, fieldId) {
                if (event.target.checked) {
                    if (!this.selectedIds.includes(fieldId)) {
                        this.selectedIds.push(fieldId);
                    }
                } else {
                    this.selectedIds = this.selectedIds.filter(id => id !== fieldId);
                }
            },

            confirmDelete(fieldId, fieldTitle) {
                window.dispatchEvent(new CustomEvent('open-delete-modal', {
                    detail: { fieldId, fieldTitle, isBatch: false }
                }));
            },

            batchDelete() {
                window.dispatchEvent(new CustomEvent('open-delete-modal', {
                    detail: {
                        fieldId: this.selectedIds.join(','),
                        fieldTitle: '',
                        isBatch: true,
                        batchCount: this.selectedIds.length
                    }
                }));
            },

            saveOrder() {
                const rows = document.querySelectorAll('#sortable-fields .sortable-row');
                const order = {};
                rows.forEach((row, index) => {
                    order[row.dataset.fieldId] = index;
                });

                fetch('/admin/custom-fields/reorder', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'X-Requested-With': 'XMLHttpRequest'
                    },
                    body: JSON.stringify({ order })
                }).then(r => r.json()).then(data => {
                    // Brief success flash
                    const tbody = document.getElementById('sortable-fields');
                    tbody.style.outline = '2px solid var(--color-primary-500)';
                    tbody.style.outlineOffset = '-2px';
                    setTimeout(() => {
                        tbody.style.outline = 'none';
                    }, 600);
                }).catch(err => console.error('Reorder failed:', err));
            }
        };
    }
</script>

<style>
    .sortable-ghost {
        opacity: 0.3;
        background: color-mix(in srgb, var(--color-primary-500) 15%, transparent) !important;
    }

    .sortable-chosen {
        background: color-mix(in srgb, var(--color-primary-500) 8%, transparent) !important;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
    }

    .drag-handle:hover i {
        color: var(--color-primary-400) !important;
    }
</style>