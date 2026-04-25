<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $isEdit ? $p('admin_custom_field_edit_title') : $p('admin_custom_field_add_title');
    $adminPage = 'custom_fields';
    $old = $old ?? [];
    $val = function($key, $default = '') use ($field, $old) {
    if (isset($old[$key])) return htmlspecialchars((string) $old[$key]);
    if ($field && isset($field->$key)) return htmlspecialchars((string) $field->$key);
    return htmlspecialchars((string) $default);
    };
    $checked = function($key) use ($field, $old) {
    if (!empty($old)) return isset($old[$key]);
    if ($field) return (bool) $field->$key;
    return false;
    };
</rax:php>

<rax:if is="!empty($error)">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle mr-1"></i>
        <?= htmlspecialchars($error) ?>
    </div>
</rax:if>

<form method="POST"
    action="<?= $isEdit ? '/admin/custom-fields/' . htmlspecialchars($field->field_id) : '/admin/custom-fields' ?>"
    x-data="customFieldForm(<?= htmlspecialchars(json_encode([
        'fieldType' => $val('field_type', 'textbox'),
        'matchType' => $val('match_type', 'none'),
        'target' => $target ?? 'user',
        'choices' => $field?->field_choices ?? [],
        'isEdit' => $isEdit,
    ])) ?>)" class="space-y-6">

    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
    <input type="hidden" name="target" value="<?= htmlspecialchars($target) ?>">

    <!-- ── Section 1: Basic Info ──────────────────────────────── -->
    <div class="card">
        <div class="card-header"><i class="fas fa-info-circle mr-1"></i>
            <?= $p('admin_custom_field_basic_info') ?>
        </div>
        <div class="card-body space-y-4">
            <!-- Field ID -->
            <div class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_field_id') ?>
                </label>
                <div class="relative">
                    <input type="text" name="field_id" value="<?= $val('field_id') ?>" class="form-control text-sm"
                        maxlength="25" pattern="[a-zA-Z][a-zA-Z0-9_]*" placeholder="e.g. location, favorite_color"
                        <?= $isEdit ? 'disabled' : 'required' ?>
                        @input.debounce.400ms="checkFieldId($event.target.value)">
                    <div x-show="fieldIdStatus !== ''" class="absolute right-3 top-1/2 -translate-y-1/2">
                        <i x-show="fieldIdStatus === 'checking'" class="fas fa-spinner fa-spin text-xs text-dim"></i>
                        <i x-show="fieldIdStatus === 'available'"
                            class="fas fa-check-circle text-xs text-green-400"></i>
                        <i x-show="fieldIdStatus === 'taken'" class="fas fa-times-circle text-xs text-red-400"></i>
                    </div>
                </div>
                <p class="text-xs mt-1" :class="fieldIdStatus === 'taken' ? 'text-red-400' : 'text-dim'">
                    <span x-show="fieldIdStatus !== 'taken'"><?= $p('admin_custom_field_field_id_help') ?></span>
                    <span
                        x-show="fieldIdStatus === 'taken'"><?= $p('admin_custom_field_field_id_taken') ?? 'This Field ID is already in use. Please choose another.' ?></span>
                </p>
            </div>

            <!-- Title -->
            <div class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_col_title') ?>
                </label>
                <input type="text" name="title" value="<?= $val('title') ?>" class="form-control text-sm"
                    maxlength="100" required>
            </div>

            <!-- Description -->
            <div class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_description') ?>
                </label>
                <input type="text" name="description" value="<?= $val('description') ?>" class="form-control text-sm"
                    maxlength="255">
            </div>

            <!-- Display Order -->
            <div class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_display_order') ?>
                </label>
                <input type="number" name="display_order" value="<?= $val('display_order', '0') ?>"
                    class="form-control text-sm w-32" min="0">
            </div>
        </div>
    </div>

    <!-- ── Section 2: Field Type & Options ────────────────────── -->
    <div class="card">
        <div class="card-header"><i class="fas fa-sliders mr-1"></i>
            <?= $p('admin_custom_field_type_options') ?>
        </div>
        <div class="card-body space-y-4">
            <!-- Field Type -->
            <div class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_col_type') ?>
                </label>
                <select name="field_type" x-model="fieldType" class="form-control text-sm">
                    <option value="textbox">
                        <?= $p('admin_custom_field_type_textbox') ?>
                    </option>
                    <option value="textarea">
                        <?= $p('admin_custom_field_type_textarea') ?>
                    </option>
                    <option value="bbcode">
                        <?= $p('admin_custom_field_type_bbcode') ?>
                    </option>
                    <option value="select">
                        <?= $p('admin_custom_field_type_select') ?>
                    </option>
                    <option value="radio">
                        <?= $p('admin_custom_field_type_radio') ?>
                    </option>
                    <option value="checkbox">
                        <?= $p('admin_custom_field_type_checkbox') ?>
                    </option>
                    <option value="multiselect">
                        <?= $p('admin_custom_field_type_multiselect') ?>
                    </option>
                    <option value="stars">
                        <?= $p('admin_custom_field_type_stars') ?>
                    </option>
                </select>
            </div>

            <!-- Choices (shown for select/radio/checkbox/multiselect) -->
            <div x-show="isChoiceType()" x-transition class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_choices') ?>
                </label>
                <div class="space-y-2" x-ref="choiceList">
                    <template x-for="(choice, index) in choices" :key="index">
                        <div class="flex gap-2 items-center">
                            <input type="text" :name="'choice_values['+index+']'" x-model="choice.value"
                                class="form-control text-sm flex-1" placeholder="value">
                            <input type="text" :name="'choice_labels['+index+']'" x-model="choice.label"
                                class="form-control text-sm flex-1" placeholder="label">
                            <button type="button" @click="removeChoice(index)"
                                class="btn btn-xs btn-ghost text-red-400">
                                <i class="fas fa-times"></i>
                            </button>
                        </div>
                    </template>
                </div>
                <button type="button" @click="addChoice()" class="btn btn-xs btn-ghost mt-2">
                    <i class="fas fa-plus mr-1"></i>
                    <?= $p('admin_custom_field_add_choice') ?>
                </button>
            </div>

            <!-- Max Length (text fields only) -->
            <div x-show="isTextType()" x-transition class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_max_length') ?>
                </label>
                <input type="number" name="max_length" value="<?= $val('max_length', '0') ?>"
                    class="form-control text-sm w-32" min="0">
                <p class="text-xs text-dim mt-1">
                    <?= $p('admin_custom_field_max_length_help') ?>
                </p>
            </div>

            <!-- Match Type (text fields only) -->
            <div x-show="isTextType()" x-transition class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_match_type') ?>
                </label>
                <select name="match_type" x-model="matchType" class="form-control text-sm">
                    <option value="none">
                        <?= $p('admin_custom_field_match_none') ?>
                    </option>
                    <option value="number">
                        <?= $p('admin_custom_field_match_number') ?>
                    </option>
                    <option value="alphanumeric">
                        <?= $p('admin_custom_field_match_alphanumeric') ?>
                    </option>
                    <option value="email">
                        <?= $p('admin_custom_field_match_email') ?>
                    </option>
                    <option value="url">
                        <?= $p('admin_custom_field_match_url') ?>
                    </option>
                    <option value="color">
                        <?= $p('admin_custom_field_match_color') ?>
                    </option>
                    <option value="date">
                        <?= $p('admin_custom_field_match_date') ?>
                    </option>
                    <option value="regex">
                        <?= $p('admin_custom_field_match_regex') ?>
                    </option>
                </select>
            </div>

            <!-- Regex Pattern (when match_type=regex) -->
            <div x-show="matchType === 'regex'" x-transition class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_regex_pattern') ?>
                </label>
                <input type="text" name="match_regex"
                    value="<?= htmlspecialchars($field?->match_params['regex'] ?? $old['match_regex'] ?? '') ?>"
                    class="form-control text-sm font-mono" placeholder="/^[A-Z]{2,3}$/">
            </div>

            <!-- Required -->
            <label class="flex items-center gap-2 cursor-pointer">
                <input type="checkbox" name="required" class="form-checkbox" <?= $checked('required') ? 'checked' : '' ?>>
                <span class="text-sm">
                    <?= $p('admin_custom_field_required') ?>
                </span>
            </label>
        </div>
    </div>

    <!-- ── Section 3: Display Group ───────────────────────────── -->
    <div class="card">
        <div class="card-header"><i class="fas fa-layer-group mr-1"></i>
            <?= $p('admin_custom_field_display_settings') ?>
        </div>
        <div class="card-body space-y-4">
            <div class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_col_group') ?>
                </label>
                <select name="display_group" class="form-control text-sm">
                    <rax:if is="$target === 'user'">
                        <option value="personal" <?= $val('display_group') === 'personal' ? 'selected' : '' ?>>
                            <?= $p('admin_custom_field_group_personal') ?>
                        </option>
                        <option value="contact" <?= $val('display_group') === 'contact' ? 'selected' : '' ?>>
                            <?= $p('admin_custom_field_group_contact') ?>
                        </option>
                        <option value="preferences" <?= $val('display_group') === 'preferences' ? 'selected' : '' ?>>
                            <?= $p('admin_custom_field_group_preferences') ?>
                        </option>
                        <rax:else />
                        <option value="before" <?= $val('display_group') === 'before' ? 'selected' : '' ?>>
                            <?= $p('admin_custom_field_group_before') ?>
                        </option>
                        <option value="after" <?= $val('display_group') === 'after' ? 'selected' : '' ?>>
                            <?= $p('admin_custom_field_group_after') ?>
                        </option>
                        <option value="thread_status" <?= $val('display_group') === 'thread_status' ? 'selected' : '' ?>>
                            <?= $p('admin_custom_field_group_thread_status') ?>
                        </option>
                    </rax:if>
                </select>
            </div>
        </div>
    </div>

    <!-- ── Section 4: Visibility & Permissions ────────────────── -->
    <div class="card">
        <div class="card-header"><i class="fas fa-eye mr-1"></i>
            <?= $p('admin_custom_field_visibility') ?>
        </div>
        <div class="card-body space-y-4">
            <rax:if is="$target === 'user'">
                <!-- User Editable -->
                <div class="form-group">
                    <label class="form-label">
                        <?= $p('admin_custom_field_user_editable') ?>
                    </label>
                    <select name="user_editable" class="form-control text-sm">
                        <option value="yes" <?= $val('user_editable', 'yes') === 'yes' ? 'selected' : '' ?>>
                            <?= $p('admin_custom_field_editable_yes') ?>
                        </option>
                        <option value="once" <?= $val('user_editable') === 'once' ? 'selected' : '' ?>>
                            <?= $p('admin_custom_field_editable_once') ?>
                        </option>
                        <option value="never" <?= $val('user_editable') === 'never' ? 'selected' : '' ?>>
                            <?= $p('admin_custom_field_editable_never') ?>
                        </option>
                    </select>
                </div>

                <div class="space-y-2">
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="checkbox" name="show_registration" class="form-checkbox"
                            <?= $checked('show_registration') ? 'checked' : '' ?>>
                        <span class="text-sm">
                            <?= $p('admin_custom_field_show_registration') ?>
                        </span>
                    </label>
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="checkbox" name="viewable_profile" class="form-checkbox"
                            <?= $checked('viewable_profile') ? 'checked' : '' ?>>
                        <span class="text-sm">
                            <?= $p('admin_custom_field_viewable_profile') ?>
                        </span>
                    </label>
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="checkbox" name="viewable_message" class="form-checkbox"
                            <?= $checked('viewable_message') ? 'checked' : '' ?>>
                        <span class="text-sm">
                            <?= $p('admin_custom_field_viewable_message') ?>
                        </span>
                    </label>
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="checkbox" name="moderator_editable" class="form-checkbox"
                            <?= $checked('moderator_editable') ? 'checked' : '' ?>>
                        <span class="text-sm">
                            <?= $p('admin_custom_field_moderator_editable') ?>
                        </span>
                    </label>
                </div>
                <rax:else />
                <!-- Thread field: Forum associations -->
                <div class="form-group">
                    <label class="form-label">
                        <?= $p('admin_custom_field_forum_associations') ?>
                    </label>
                    <div class="border border-[var(--color-border)] rounded-lg p-3 max-h-48 overflow-y-auto space-y-1">
                        <rax:if is="!empty($forums)">
                            <rax:foreach loop="$forums as $nodeId => $forumTitle">
                                <label class="flex items-center gap-2 cursor-pointer text-sm">
                                    <input type="checkbox" name="forum_ids[]" value="<?= $nodeId ?>"
                                        class="form-checkbox" <?= in_array($nodeId, $forumAssociations ?? []) ? 'checked' : '' ?>>
                                    <?= htmlspecialchars($forumTitle) ?>
                                </label>
                            </rax:foreach>
                            <rax:else />
                            <p class="text-xs text-dim">
                                <?= $p('admin_custom_field_no_forums') ?>
                            </p>
                        </rax:if>
                    </div>
                    <p class="text-xs text-dim mt-1">
                        <?= $p('admin_custom_field_forum_associations_help') ?>
                    </p>
                </div>
            </rax:if>
        </div>
    </div>

    <!-- ── Section 5: Advanced Templates ────────────────────── -->
    <details class="card">
        <summary class="card-header cursor-pointer">
            <i class="fas fa-code mr-1"></i>
            <?= $p('admin_custom_field_advanced') ?? 'Advanced Settings' ?>
        </summary>
        <div class="card-body space-y-4">
            <div class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_display_template') ?? 'Display Template' ?>
                </label>
                <input type="text" name="display_template"
                    value="<?= htmlspecialchars($field?->display_template ?? $old['display_template'] ?? '') ?>"
                    class="form-control text-sm font-mono" placeholder="e.g. custom_field_location">
                <p class="text-xs text-dim mt-1">
                    <?= $p('admin_custom_field_display_template_help') ?? 'Optional. Custom template name for rendering this field.' ?>
                </p>
            </div>
            <div class="form-group">
                <label class="form-label">
                    <?= $p('admin_custom_field_wrapper_template') ?? 'Wrapper Template' ?>
                </label>
                <input type="text" name="wrapper_template"
                    value="<?= htmlspecialchars($field?->wrapper_template ?? $old['wrapper_template'] ?? '') ?>"
                    class="form-control text-sm font-mono" placeholder="e.g. custom_field_wrapper">
                <p class="text-xs text-dim mt-1">
                    <?= $p('admin_custom_field_wrapper_template_help') ?? 'Optional. Custom wrapper template for the field container.' ?>
                </p>
            </div>
        </div>
    </details>

    <!-- ── Submit ─────────────────────────────────────────────── -->
    <div class="flex items-center justify-between">
        <a href="/admin/custom-fields" class="btn btn-sm btn-ghost">
            <?= $p('admin_custom_field_cancel') ?>
        </a>
        <button type="submit" class="btn btn-sm btn-primary" :disabled="fieldIdStatus === 'taken'">
            <i class="fas fa-save mr-1"></i>
            <?= $isEdit ? $p('admin_custom_field_update') : $p('admin_custom_field_create') ?>
        </button>
    </div>
</form>

<!-- Alpine.js component for dynamic form -->
<script>
    function customFieldForm(config) {
        return {
            fieldType: config.fieldType || 'textbox',
            matchType: config.matchType || 'none',
            target: config.target || 'user',
            choices: Object.entries(config.choices || {}).map(([v, l]) => ({ value: v, label: l })),
            isEdit: config.isEdit || false,
            fieldIdStatus: '', // '', 'checking', 'available', 'taken'
            _checkTimer: null,

            isChoiceType() {
                return ['select', 'radio', 'checkbox', 'multiselect'].includes(this.fieldType);
            },
            isTextType() {
                return ['textbox', 'textarea', 'bbcode'].includes(this.fieldType);
            },
            addChoice() {
                this.choices.push({ value: '', label: '' });
            },
            removeChoice(index) {
                this.choices.splice(index, 1);
            },

            checkFieldId(value) {
                if (this.isEdit || !value || value.length < 2) {
                    this.fieldIdStatus = '';
                    return;
                }
                this.fieldIdStatus = 'checking';
                fetch('/admin/custom-fields/check-field-id?field_id=' + encodeURIComponent(value), {
                    headers: { 'X-Requested-With': 'XMLHttpRequest' }
                })
                    .then(r => r.json())
                    .then(data => {
                        this.fieldIdStatus = data.exists ? 'taken' : 'available';
                    })
                    .catch(() => {
                        this.fieldIdStatus = '';
                    });
            },

            init() {
                if (this.choices.length === 0 && this.isChoiceType()) {
                    this.addChoice();
                }
            }
        };
    }
</script>