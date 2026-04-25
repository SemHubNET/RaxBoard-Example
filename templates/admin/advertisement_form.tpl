<rax:extends template="admin/layout" />

<rax:section name="content">
<div class="flex items-center justify-between mb-6">
    <h1 class="text-2xl font-bold">
        <?= $ad ? $p('admin_ad_edit') : $p('admin_ad_add') ?>
    </h1>
    <a href="/admin/advertisements" class="btn btn-ghost btn-sm">
        <i class="fas fa-arrow-left mr-1"></i>
        <?= $p('back') ?>
    </a>
</div>

<?php if (!empty($error)): ?>
    <div class="alert alert-danger mb-4">
        <i class="fas fa-exclamation-circle mr-1"></i>
        <?= $e($error) ?>
    </div>
<?php endif; ?>

<form method="post" action="/admin/advertisements/save" class="card p-6" id="adForm">
    <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
    <?php if ($ad): ?>
        <input type="hidden" name="id" value="<?= $e((string) $ad->id) ?>">
    <?php endif; ?>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <!-- Left column -->
        <div class="space-y-4">
            <div>
                <label class="block text-sm font-medium mb-1">
                    <?= $p('admin_ad_name') ?>
                </label>
                <input type="text" name="title" value="<?= $e($ad ? $ad->title : '') ?>" class="form-control w-full"
                    required>
            </div>

            <div>
                <label class="block text-sm font-medium mb-1">
                    <?= $p('admin_ad_position') ?>
                </label>
                <select name="position" class="form-control w-full">
                    <?php foreach ($positions as $posKey => $posPhrase): ?>
                        <option value="<?= $e($posKey) ?>" <?= ($ad && $ad->position === $posKey) ? 'selected' : '' ?>>
                            <?= $p($posPhrase) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>

            <!-- Date Range -->
            <div class="flex gap-4">
                <div class="flex-1">
                    <label class="block text-sm font-medium mb-1">
                        <i class="fas fa-calendar-plus mr-1 text-blue-400"></i>
                        <?= $p('admin_ad_start_date') ?>
                    </label>
                    <input type="datetime-local" name="start_date"
                        value="<?= ($ad && $ad->startDate > 0) ? date('Y-m-d\TH:i', $ad->startDate) : '' ?>"
                        class="form-control w-full">
                    <p class="text-xs text-dim mt-1"><?= $p('admin_ad_start_date_help') ?></p>
                </div>
                <div class="flex-1">
                    <label class="block text-sm font-medium mb-1">
                        <i class="fas fa-calendar-minus mr-1 text-red-400"></i>
                        <?= $p('admin_ad_end_date') ?>
                    </label>
                    <input type="datetime-local" name="end_date"
                        value="<?= ($ad && $ad->endDate > 0) ? date('Y-m-d\TH:i', $ad->endDate) : '' ?>"
                        class="form-control w-full">
                    <p class="text-xs text-dim mt-1"><?= $p('admin_ad_end_date_help') ?></p>
                </div>
            </div>

            <!-- Status Badge (edit only) -->
            <?php if ($ad): ?>
                <div>
                    <?php
                    $status = $ad->getStatus();
                    $statusColors = [
                        'active' => 'text-green-400 bg-green-500/10 border-green-500/20',
                        'expired' => 'text-red-400 bg-red-500/10 border-red-500/20',
                        'scheduled' => 'text-blue-400 bg-blue-500/10 border-blue-500/20',
                        'disabled' => 'text-gray-400 bg-gray-500/10 border-gray-500/20',
                    ];
                    ?>
                    <div
                        class="inline-flex items-center gap-2 px-3 py-1.5 rounded-lg border <?= $statusColors[$status] ?? '' ?>">
                        <i
                            class="fas fa-<?= $status === 'active' ? 'check-circle' : ($status === 'expired' ? 'clock' : ($status === 'scheduled' ? 'calendar-alt' : 'ban')) ?>"></i>
                        <span class="text-sm font-medium"><?= $p('admin_ad_status_' . $status) ?></span>
                    </div>
                </div>
            <?php endif; ?>

            <div class="flex gap-4">
                <div class="flex-1">
                    <label class="block text-sm font-medium mb-1">
                        <?= $p('admin_ad_order') ?>
                    </label>
                    <input type="number" name="display_order" value="<?= $e((string) ($ad ? $ad->displayOrder : 10)) ?>"
                        class="form-control w-full" min="0" max="9999">
                </div>
                <div class="flex items-end pb-1">
                    <div class="flex items-center gap-2">
                        <input type="hidden" name="active" value="0">
                        <input type="checkbox" name="active" value="1" id="active" <?= (!$ad || $ad->active) ? 'checked' : '' ?> class="accent-[var(--color-primary-500)]">
                        <label for="active" class="text-sm font-medium cursor-pointer">
                            <?= $p('admin_ad_active') ?>
                        </label>
                    </div>
                </div>
            </div>

            <div>
                <label class="block text-sm font-medium mb-1">
                    <?= $p('admin_ad_groups_allowed') ?>
                </label>
                <input type="text" name="allowed_group_ids" value="<?= $e($ad ? $ad->allowedGroupIds : '') ?>"
                    class="form-control w-full" placeholder="1,2,3">
                <p class="text-xs text-dim mt-1">
                    <?= $p('admin_ad_groups_allowed_help') ?>
                </p>
            </div>

            <div>
                <label class="block text-sm font-medium mb-1">
                    <?= $p('admin_ad_groups_excluded') ?>
                </label>
                <input type="text" name="excluded_group_ids" value="<?= $e($ad ? $ad->excludedGroupIds : '') ?>"
                    class="form-control w-full" placeholder="3">
                <p class="text-xs text-dim mt-1">
                    <?= $p('admin_ad_groups_excluded_help') ?>
                </p>
            </div>
        </div>

        <!-- Right column: HTML Content + Preview -->
        <div class="space-y-4">
            <div>
                <label class="block text-sm font-medium mb-1">
                    <i class="fas fa-code mr-1 text-[var(--color-primary-500)]"></i>
                    <?= $p('admin_ad_html') ?>
                </label>
                <textarea name="html_content" rows="12" id="htmlContentArea"
                    class="form-control w-full font-mono text-xs"
                    required><?= $e($ad ? $ad->htmlContent : '') ?></textarea>
                <p class="text-xs text-dim mt-1">
                    <?= $p('admin_ad_html_help') ?>
                </p>
            </div>

            <!-- Preview -->
            <div class="border border-[var(--color-border)] dark:border-[var(--color-border-dark)] rounded-lg p-4 rbs7-1544917c"
               >
                <div class="flex items-center justify-between mb-3">
                    <label class="block text-sm font-medium">
                        <i class="fas fa-eye mr-1 text-[var(--color-primary-400)]"></i>
                        <?= $p('admin_ad_preview') ?>
                    </label>
                    <button type="button" id="previewBtn" class="btn btn-ghost btn-sm text-[var(--color-primary-400)]">
                        <i class="fas fa-refresh mr-1"></i> Refresh
                    </button>
                </div>
                <div id="previewArea"
                    class="p-4 rounded border border-dashed border-[var(--color-border)] dark:border-[var(--color-border-dark)] min-h-[80px] overflow-hidden rbs7-f453420a"
                   >
                    <p class="text-xs text-dim text-center opacity-50">HTML preview will appear here</p>
                </div>
            </div>
        </div>
    </div>

    <div
        class="flex items-center justify-end gap-3 mt-6 pt-4 border-t border-[var(--color-border)] dark:border-[var(--color-border-dark)]">
        <a href="/admin/advertisements" class="btn btn-ghost btn-sm">
            <?= $p('cancel') ?>
        </a>
        <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-save mr-1"></i>
            <?= $p('save') ?>
        </button>
    </div>
</form>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const htmlArea = document.getElementById('htmlContentArea');
        const previewArea = document.getElementById('previewArea');
        const previewBtn = document.getElementById('previewBtn');

        function updatePreview() {
            const code = htmlArea.value.trim();
            if (code) {
                previewArea.innerHTML = code;
            } else {
                previewArea.innerHTML = '<p class="text-xs text-dim text-center opacity-50">HTML preview will appear here</p>';
            }
        }

        previewBtn.addEventListener('click', updatePreview);

        // Auto-preview on load if editing
        <?php if ($ad && $ad->htmlContent): ?>
            updatePreview();
        <?php endif; ?>
    });
</script>
</rax:section>