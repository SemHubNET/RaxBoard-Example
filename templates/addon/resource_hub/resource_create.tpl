<rax:extends template="layouts/main" />

<rax:php>
    $pageTitle = $p('resource_create_title');
    $categories = $categories ?? [];
    $errors = $errors ?? [];
    $old = $old ?? [];
</rax:php>

<div class="rh-create-container" x-data="{
    step: 1,
    totalSteps: 3,
    type: '<?= htmlspecialchars($old['resource_type'] ?? 'download', ENT_QUOTES, 'UTF-8') ?>',
    iconPreview: null,
    fileInfo: null,
    dragFile: false,
    dragIcon: false,

    nextStep() { if (this.step < this.totalSteps) this.step++ },
    prevStep() { if (this.step > 1) this.step-- },

    handleFileDrop(e) {
        e.preventDefault();
        this.dragFile = false;
        const f = e.dataTransfer?.files?.[0];
        if (f) { this.$refs.fileInput.files = e.dataTransfer.files; this.fileInfo = { name: f.name, size: (f.size / 1024).toFixed(1) + ' KB' }; }
    },
    handleFileSelect(e) {
        const f = e.target.files?.[0];
        if (f) this.fileInfo = { name: f.name, size: (f.size / 1024).toFixed(1) + ' KB' };
    },
    handleIconDrop(e) {
        e.preventDefault();
        this.dragIcon = false;
        const f = e.dataTransfer?.files?.[0];
        if (f && f.type.startsWith('image/')) {
            this.$refs.iconInput.files = e.dataTransfer.files;
            const r = new FileReader(); r.onload = (ev) => this.iconPreview = ev.target.result; r.readAsDataURL(f);
        }
    },
    handleIconSelect(e) {
        const f = e.target.files?.[0];
        if (f && f.type.startsWith('image/')) {
            const r = new FileReader(); r.onload = (ev) => this.iconPreview = ev.target.result; r.readAsDataURL(f);
        }
    }
}">

    <!-- Breadcrumb -->
    <div class="rh-breadcrumb">
        <a href="/resources" class="rh-breadcrumb-link"><?= $p('resource_resources') ?></a>
        <span class="separator"><i class="fas fa-chevron-right"></i></span>
        <span class="rh-breadcrumb-current"><?= $p('resource_add_resource') ?></span>
    </div>

    <!-- Header -->
    <div class="rh-create-header">
        <div class="rh-create-header-icon">
            <i class="fas fa-plus-circle"></i>
        </div>
        <h1 class="rh-create-header-title"><?= $p('resource_create_title') ?></h1>
        <p class="rh-create-header-desc"><?= $p('resource_hub_desc') ?></p>
    </div>

    <!-- Step Indicator -->
    <div class="rh-step-indicator">
        <template x-for="s in totalSteps" :key="s">
            <div class="rh-step-group">
                <div @click="step = s" class="rh-step-dot" :class="s <= step ? 'rh-step-dot--active' : ''" x-text="s"></div>
                <template x-if="s < totalSteps">
                    <div class="rh-step-line" :class="s < step ? 'rh-step-line--active' : ''"></div>
                </template>
            </div>
        </template>
    </div>

    <!-- Step Labels -->
    <div class="rh-step-labels">
        <span :class="step === 1 ? 'rh-step-label--active' : 'rh-step-label'"><?= $p('resource_step_basic_info') ?></span>
        <span :class="step === 2 ? 'rh-step-label--active' : 'rh-step-label'"><?= $p('resource_step_content') ?></span>
        <span :class="step === 3 ? 'rh-step-label--active' : 'rh-step-label'"><?= $p('resource_step_files_details') ?></span>
    </div>

    <form method="POST" action="/resources/store" enctype="multipart/form-data">

        <!-- ═══════════════════════════════════════════════ -->
        <!-- STEP 1: Basic Information                       -->
        <!-- ═══════════════════════════════════════════════ -->
        <div x-show="step === 1" x-transition:enter="transition ease-out duration-200" x-transition:enter-start="opacity-0 transform translate-x-4" x-transition:enter-end="opacity-100 transform translate-x-0">
            <div class="rh-form-card">

                <!-- Title -->
                <div class="rh-form-group">
                    <label class="rh-form-label">
                        <i class="fas fa-heading rh-form-label-icon"></i>
                        <?= $p('resource_field_title') ?> <span class="rh-required">*</span>
                    </label>
                    <input type="text" name="title" value="<?= htmlspecialchars($old['title'] ?? '', ENT_QUOTES, 'UTF-8') ?>" maxlength="150" required
                        class="rh-form-input <?= !empty($errors['title']) ? 'rh-form-input--error' : '' ?>"
                        placeholder="<?= $p('resource_field_title_hint') ?>">
                    <?php if (!empty($errors['title'])): ?>
                    <p class="rh-form-error"><i class="fas fa-exclamation-circle"></i> <?= $p($errors['title']) ?></p>
                    <?php endif; ?>
                </div>

                <!-- Tag Line -->
                <div class="rh-form-group">
                    <label class="rh-form-label">
                        <i class="fas fa-tag rh-form-label-icon"></i>
                        <?= $p('resource_field_tag_line') ?>
                    </label>
                    <input type="text" name="tag_line" value="<?= htmlspecialchars($old['tag_line'] ?? '', ENT_QUOTES, 'UTF-8') ?>" maxlength="200"
                        class="rh-form-input"
                        placeholder="<?= $p('resource_field_tag_line_hint') ?>">
                </div>

                <!-- Category -->
                <div class="rh-form-group">
                    <label class="rh-form-label">
                        <i class="fas fa-folder rh-form-label-icon"></i>
                        <?= $p('resource_field_category') ?> <span class="rh-required">*</span>
                    </label>
                    <select name="category_id" required class="rh-form-input rh-form-select <?= !empty($errors['category_id']) ? 'rh-form-input--error' : '' ?>">
                        <option value="">— <?= $p('resource_field_category') ?> —</option>
                        <?php foreach ($categories as $cat): ?>
                        <option value="<?= (int) $cat['category_id'] ?>" <?= ($old['category_id'] ?? '') == $cat['category_id'] ? 'selected' : '' ?>><?= htmlspecialchars($cat['title'], ENT_QUOTES, 'UTF-8') ?></option>
                        <?php endforeach; ?>
                    </select>
                    <?php if (!empty($errors['category_id'])): ?>
                    <p class="rh-form-error"><i class="fas fa-exclamation-circle"></i> <?= $p($errors['category_id']) ?></p>
                    <?php endif; ?>
                </div>

                <!-- Resource Type -->
                <div class="rh-form-group rbs7-e7ec5403">
                    <label class="rh-form-label rbs7-fa3e1c7d">
                        <i class="fas fa-cube rh-form-label-icon"></i>
                        <?= $p('resource_field_type') ?> <span class="rh-required">*</span>
                    </label>
                    <div class="rh-type-grid">
                        <?php
                        $types = [
                            'download' => ['icon' => 'fas fa-file-arrow-down', 'label' => $p('resource_type_download'), 'desc' => $p('resource_type_download_desc'), 'color' => '#3b82f6'],
                            'external' => ['icon' => 'fas fa-link', 'label' => $p('resource_type_external'), 'desc' => $p('resource_type_external_desc'), 'color' => '#8b5cf6'],
                            'fileless' => ['icon' => 'fas fa-file-lines', 'label' => $p('resource_type_fileless'), 'desc' => $p('resource_type_fileless_desc'), 'color' => '#10b981'],
                            'commercial' => ['icon' => 'fas fa-cart-shopping', 'label' => $p('resource_type_commercial'), 'desc' => $p('resource_type_commercial_desc'), 'color' => '#f59e0b'],
                        ];
                        foreach ($types as $key => $info):
                        ?>
                        <label @click="type='<?= $key ?>'" class="rh-type-card"
                            :class="type==='<?= $key ?>' ? 'rh-type-card--active' : ''"
                            :style="type==='<?= $key ?>' ? 'border-color:<?= $info['color'] ?>; background:color-mix(in srgb, <?= $info['color'] ?> 8%, transparent);' : ''">
                            <input class="rbs7-cb458930" type="radio" name="resource_type" value="<?= $key ?>" :checked="type==='<?= $key ?>'">
                            <div class="rh-type-icon" :style="type==='<?= $key ?>' ? 'background:<?= $info['color'] ?>; color:#fff;' : ''">
                                <i class="<?= $info['icon'] ?>"></i>
                            </div>
                            <div class="rh-type-text">
                                <div class="rh-type-label" :style="type==='<?= $key ?>' ? 'color:<?= $info['color'] ?>' : ''"><?= $info['label'] ?></div>
                                <div class="rh-type-desc"><?= $info['desc'] ?></div>
                            </div>
                            <div x-show="type==='<?= $key ?>'" x-transition class="rh-type-check" style="background:<?= $info['color'] ?>;">
                                <i class="fas fa-check"></i>
                            </div>
                        </label>
                        <?php endforeach; ?>
                    </div>
                </div>
            </div>

            <!-- Step Navigation -->
            <div class="rh-step-nav rh-step-nav--end">
                <button type="button" @click="nextStep()" class="rh-btn rh-btn--primary">
                    <?= $p('resource_step_next') ?> <i class="fas fa-arrow-right"></i>
                </button>
            </div>
        </div>

        <!-- ═══════════════════════════════════════════════ -->
        <!-- STEP 2: Content                                 -->
        <!-- ═══════════════════════════════════════════════ -->
        <div x-show="step === 2" x-cloak x-transition:enter="transition ease-out duration-200" x-transition:enter-start="opacity-0 transform translate-x-4" x-transition:enter-end="opacity-100 transform translate-x-0">
            <div class="rh-form-card">

                <!-- Description (BBCode WYSIWYG) -->
                <div class="rh-form-group">
                    <label class="rh-form-label">
                        <i class="fas fa-align-left rh-form-label-icon"></i>
                        <?= $p('resource_field_description') ?> <span class="rh-required">*</span>
                    </label>
                    <p class="rh-form-hint"><?= $p('resource_field_description_hint') ?></p>

                    <textarea class="rbs7-cb458930" name="description" id="resourceDescription" required><?= htmlspecialchars($old['description'] ?? '', ENT_QUOTES, 'UTF-8') ?></textarea>
                    <?php $bbcodeTextareaId = 'resourceDescription'; ?>
                    <rax:include template="partials/bbcode_toolbar" />

                    <?php if (!empty($errors['description'])): ?>
                    <p class="rh-form-error"><i class="fas fa-exclamation-circle"></i> <?= $p($errors['description']) ?></p>
                    <?php endif; ?>
                </div>

                <!-- Changelog -->
                <div class="rh-form-group rbs7-e7ec5403">
                    <label class="rh-form-label">
                        <i class="fas fa-list-check rh-form-label-icon"></i>
                        <?= $p('resource_field_changelog') ?>
                    </label>
                    <p class="rh-form-hint"><?= $p('resource_field_changelog_hint') ?></p>
                    <textarea name="changelog" rows="4" class="rh-form-input rh-form-textarea"
                        placeholder="- Initial release&#10;- Feature A added&#10;- Bug fix for..."><?= htmlspecialchars($old['changelog'] ?? '', ENT_QUOTES, 'UTF-8') ?></textarea>
                </div>
            </div>

            <!-- Step Navigation -->
            <div class="rh-step-nav rh-step-nav--between">
                <button type="button" @click="prevStep()" class="rh-btn rh-btn--secondary">
                    <i class="fas fa-arrow-left"></i> <?= $p('resource_step_prev') ?>
                </button>
                <button type="button" @click="nextStep()" class="rh-btn rh-btn--primary">
                    <?= $p('resource_step_next') ?> <i class="fas fa-arrow-right"></i>
                </button>
            </div>
        </div>

        <!-- ═══════════════════════════════════════════════ -->
        <!-- STEP 3: Files & Details                         -->
        <!-- ═══════════════════════════════════════════════ -->
        <div x-show="step === 3" x-cloak x-transition:enter="transition ease-out duration-200" x-transition:enter-start="opacity-0 transform translate-x-4" x-transition:enter-end="opacity-100 transform translate-x-0">

            <!-- File / URL Section -->
            <div class="rh-form-card rbs7-fa3e1c7d">
                <h3 class="rh-form-section-title">
                    <i class="fas fa-cloud-arrow-up"></i>
                    <?= $p('resource_field_file') ?>
                </h3>

                <!-- File Upload (download type) — Drag & Drop -->
                <div x-show="type==='download'" class="rh-form-group">
                    <div @drop="handleFileDrop($event)" @dragover.prevent="dragFile = true" @dragleave="dragFile = false" @click="$refs.fileInput.click()"
                        class="rh-dropzone" :class="dragFile ? 'rh-dropzone--active' : ''">
                        <template x-if="!fileInfo">
                            <div>
                                <i class="fas fa-cloud-arrow-up rh-dropzone-icon"></i>
                                <p class="rh-dropzone-title"><?= $p('resource_drag_drop_file') ?></p>
                                <p class="rh-dropzone-hint"><?= $p('resource_max_file_size') ?>: 50MB</p>
                            </div>
                        </template>
                        <template x-if="fileInfo">
                            <div class="rh-dropzone-file">
                                <i class="fas fa-file-zipper rh-dropzone-file-icon"></i>
                                <div>
                                    <p class="rh-dropzone-file-name" x-text="fileInfo.name"></p>
                                    <p class="rh-dropzone-file-size" x-text="fileInfo.size"></p>
                                </div>
                                <i class="fas fa-check-circle rbs7-ec9caee1"></i>
                            </div>
                        </template>
                    </div>
                    <input class="rbs7-cb458930" type="file" name="resource_file" x-ref="fileInput" @change="handleFileSelect($event)">
                    <?php if (!empty($errors['file'])): ?>
                    <p class="rh-form-error"><i class="fas fa-exclamation-circle"></i> <?= $p($errors['file']) ?></p>
                    <?php endif; ?>
                </div>

                <!-- External URL -->
                <div x-show="type==='external' || type==='download'" class="rh-form-group">
                    <label class="rh-form-label">
                        <i class="fas fa-link rh-form-label-icon"></i>
                        <?= $p('resource_field_external_url') ?>
                    </label>
                    <input type="url" name="external_url" value="<?= htmlspecialchars($old['external_url'] ?? '', ENT_QUOTES, 'UTF-8') ?>"
                        class="rh-form-input <?= !empty($errors['external_url']) ? 'rh-form-input--error' : '' ?>"
                        placeholder="<?= $p('resource_field_external_url_hint') ?>">
                </div>

                <!-- Commercial Fields -->
                <div x-show="type==='commercial'" x-cloak>
                    <div class="rh-commercial-grid">
                        <div class="rh-form-group">
                            <label class="rh-form-label">
                                <i class="fas fa-dollar-sign rh-form-label-icon rbs7-2a4cda41"></i>
                                <?= $p('resource_field_price') ?>
                            </label>
                            <input type="number" name="price" step="0.01" min="0" value="<?= htmlspecialchars($old['price'] ?? '', ENT_QUOTES, 'UTF-8') ?>"
                                class="rh-form-input" placeholder="29.99">
                        </div>
                        <div class="rh-form-group">
                            <label class="rh-form-label"><?= $p('resource_field_currency') ?></label>
                            <select name="currency" class="rh-form-input rh-form-select">
                                <option value="USD" <?= ($old['currency'] ?? '') === 'USD' ? 'selected' : '' ?>>USD</option>
                                <option value="EUR" <?= ($old['currency'] ?? '') === 'EUR' ? 'selected' : '' ?>>EUR</option>
                                <option value="GBP" <?= ($old['currency'] ?? '') === 'GBP' ? 'selected' : '' ?>>GBP</option>
                                <option value="TRY" <?= ($old['currency'] ?? '') === 'TRY' ? 'selected' : '' ?>>TRY</option>
                            </select>
                        </div>
                    </div>
                    <div class="rh-form-group">
                        <label class="rh-form-label">
                            <i class="fas fa-cart-shopping rh-form-label-icon rbs7-2a4cda41"></i>
                            <?= $p('resource_field_purchase_url') ?>
                        </label>
                        <input type="url" name="external_purchase_url" value="<?= htmlspecialchars($old['external_purchase_url'] ?? '', ENT_QUOTES, 'UTF-8') ?>"
                            class="rh-form-input" placeholder="https://store.example.com/product">
                    </div>
                </div>

                <!-- Version String -->
                <div class="rh-form-group rbs7-e7ec5403">
                    <label class="rh-form-label">
                        <i class="fas fa-code-branch rh-form-label-icon"></i>
                        <?= $p('resource_field_version') ?>
                    </label>
                    <input type="text" name="version_string" value="<?= htmlspecialchars($old['version_string'] ?? '1.0.0', ENT_QUOTES, 'UTF-8') ?>" maxlength="50"
                        class="rh-form-input rh-form-input--mono <?= !empty($errors['version_string']) ? 'rh-form-input--error' : '' ?>"
                        placeholder="<?= $p('resource_field_version_hint') ?>">
                    <?php if (!empty($errors['version_string'])): ?>
                    <p class="rh-form-error"><i class="fas fa-exclamation-circle"></i> <?= $p($errors['version_string']) ?></p>
                    <?php endif; ?>
                </div>
            </div>

            <!-- Additional Details -->
            <div class="rh-form-card rbs7-fa3e1c7d">
                <h3 class="rh-form-section-title">
                    <i class="fas fa-sliders"></i>
                    <?= $p('resource_step_files_details') ?>
                </h3>

                <!-- Resource Icon Upload -->
                <div class="rh-form-group">
                    <label class="rh-form-label">
                        <i class="fas fa-image rh-form-label-icon"></i>
                        <?= $p('resource_field_icon') ?>
                    </label>
                    <p class="rh-form-hint"><?= $p('resource_field_icon_hint') ?></p>
                    <div class="rh-icon-upload">
                        <div class="rh-icon-preview" :class="dragIcon ? 'rh-icon-preview--active' : ''"
                            @drop="handleIconDrop($event)" @dragover.prevent="dragIcon = true" @dragleave="dragIcon = false"
                            @click="$refs.iconInput.click()">
                            <template x-if="iconPreview">
                                <img :src="iconPreview" class="rh-icon-img">
                            </template>
                            <template x-if="!iconPreview">
                                <i class="fas fa-camera rh-icon-placeholder"></i>
                            </template>
                        </div>
                        <div>
                            <p class="rh-form-hint rbs7-1386d503"><?= $p('resource_drag_drop_icon') ?></p>
                            <p class="rh-form-sub-hint">PNG, JPG, WebP — 96×96px min</p>
                        </div>
                    </div>
                    <input class="rbs7-cb458930" type="file" name="resource_icon" accept="image/*" x-ref="iconInput" @change="handleIconSelect($event)">
                </div>

                <!-- Support URL -->
                <div class="rh-form-group">
                    <label class="rh-form-label">
                        <i class="fas fa-life-ring rh-form-label-icon"></i>
                        <?= $p('resource_field_support_url') ?>
                    </label>
                    <input type="url" name="support_url" value="<?= htmlspecialchars($old['support_url'] ?? '', ENT_QUOTES, 'UTF-8') ?>"
                        class="rh-form-input"
                        placeholder="<?= $p('resource_field_support_url_hint') ?>">
                </div>

                <!-- Tags -->
                <div class="rh-form-group rbs7-e7ec5403">
                    <label class="rh-form-label">
                        <i class="fas fa-tags rh-form-label-icon"></i>
                        <?= $p('resource_field_tags') ?>
                    </label>
                    <input type="text" name="tags" value="<?= htmlspecialchars($old['tags'] ?? '', ENT_QUOTES, 'UTF-8') ?>"
                        class="rh-form-input"
                        placeholder="<?= $p('resource_field_tags_hint') ?>">
                    <p class="rh-form-sub-hint"><?= $p('resource_field_tags_hint') ?></p>
                </div>
            </div>

            <!-- Step Navigation + Submit -->
            <div class="rh-step-nav rh-step-nav--between">
                <button type="button" @click="prevStep()" class="rh-btn rh-btn--secondary">
                    <i class="fas fa-arrow-left"></i> <?= $p('resource_step_prev') ?>
                </button>
                <button type="submit" class="rh-btn rh-btn--submit">
                    <i class="fas fa-rocket"></i> <?= $p('resource_create_submit') ?>
                </button>
            </div>
        </div>
    </form>
</div>
