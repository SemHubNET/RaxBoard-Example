<rax:extends template="admin/layout" />

<rax:php>
$isEdit = !empty($entry);
$pageTitle = $isEdit ? $p('admin_cron_form_edit_title') : $p('admin_cron_form_add_title');
$adminPage = 'cron';

$runRules = [];
if ($isEdit) {
$runRules = is_string($entry['run_rules'] ?? null) ? json_decode($entry['run_rules'], true) : ($entry['run_rules'] ??
[]);
}
$dayType = $runRules['day_type'] ?? 'dom';
$dom = $runRules['dom'] ?? [-1];
$dow = $runRules['dow'] ?? [];
$hours = $runRules['hours'] ?? [-1];
$minutes = $runRules['minutes'] ?? [-1];
</rax:php>

<!-- Alerts -->
<rax:if is="isset($_GET['error'])">
<div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($_GET['error']) ?>
</div>
</rax:if>
<?php if (!empty($errors)): ?>
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i>
        <?php foreach ($errors as $err): ?>
            <div><?= htmlspecialchars($err) ?></div>
        <?php endforeach; ?>
    </div>
<?php endif; ?>

<form method="POST" action="/admin/cron/save">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
    <?php if ($isEdit): ?>
        <input type="hidden" name="id" value="<?= (int) $entry['id'] ?>">
    <?php endif; ?>

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-4">

        <!-- Left Column: Basic Info -->
        <div class="card p-4 space-y-4">
            <h3 class="text-sm font-semibold mb-2"><i class="fas fa-info-circle mr-1"></i>
                <?= $p('admin_cron_form_title') ?></h3>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_task_key') ?></label>
                <input type="text" name="task_key" value="<?= htmlspecialchars($isEdit ? $entry['task_key'] : '') ?>"
                    class="form-control text-sm mt-1" placeholder="e.g. core_session_cleanup" <?= $isEdit ? 'readonly' : 'required' ?>>
                <p class="text-[0.65rem] text-dim mt-0.5"><?= $p('admin_cron_form_task_key_help') ?></p>
            </div>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_title_label') ?></label>
                <input type="text" name="title" value="<?= htmlspecialchars($isEdit ? $entry['title'] : '') ?>"
                    class="form-control text-sm mt-1" required>
            </div>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_description') ?></label>
                <input type="text" name="description"
                    value="<?= htmlspecialchars($isEdit ? ($entry['description'] ?? '') : '') ?>"
                    class="form-control text-sm mt-1">
            </div>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_handler_class') ?></label>
                <input type="text" name="handler_class"
                    value="<?= htmlspecialchars($isEdit ? $entry['handler_class'] : '') ?>"
                    class="form-control text-sm mt-1" required>
                <p class="text-[0.65rem] text-dim mt-0.5"><?= $p('admin_cron_form_handler_class_help') ?></p>
            </div>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_method') ?></label>
                <input type="text" name="cron_method"
                    value="<?= htmlspecialchars($isEdit ? ($entry['cron_method'] ?? 'run') : 'run') ?>"
                    class="form-control text-sm mt-1">
                <p class="text-[0.65rem] text-dim mt-0.5"><?= $p('admin_cron_form_method_help') ?></p>
            </div>

            <div class="flex items-center gap-2">
                <label class="toggle">
                    <input type="checkbox" name="active" value="1" <?= (!$isEdit || ($isEdit && $entry['active'])) ? 'checked' : '' ?>>
                    <span class="toggle-slider"></span>
                </label>
                <span class="text-xs font-medium"><?= $p('admin_cron_form_active') ?></span>
            </div>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_addon_id') ?></label>
                <input type="text" name="addon_id"
                    value="<?= htmlspecialchars($isEdit ? ($entry['addon_id'] ?? '') : '') ?>"
                    class="form-control text-sm mt-1">
            </div>
        </div>

        <!-- Right Column: Run Schedule -->
        <div class="card p-4 space-y-4">
            <h3 class="text-sm font-semibold mb-2"><i class="fas fa-calendar-alt mr-1"></i>
                <?= $p('admin_cron_form_run_rules') ?></h3>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_day_type') ?></label>
                <select name="day_type" class="form-control text-sm mt-1">
                    <option value="dom" <?= $dayType === 'dom' ? 'selected' : '' ?>>
                        <?= $p('admin_cron_form_day_type_dom') ?></option>
                    <option value="dow" <?= $dayType === 'dow' ? 'selected' : '' ?>>
                        <?= $p('admin_cron_form_day_type_dow') ?></option>
                </select>
            </div>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_dom') ?></label>
                <div class="flex flex-wrap gap-1 mt-1">
                    <label class="inline-flex items-center gap-0.5 text-[0.65rem]">
                        <input type="checkbox" name="dom[]" value="-1" <?= in_array(-1, $dom) ? 'checked' : '' ?>>
                        <?= $p('admin_cron_form_any') ?>
                    </label>
                    <?php for ($d = 1; $d <= 31; $d++): ?>
                        <label class="inline-flex items-center gap-0.5 text-[0.65rem]">
                            <input type="checkbox" name="dom[]" value="<?= $d ?>" <?= in_array($d, $dom) ? 'checked' : '' ?>>
                            <?= $d ?>
                        </label>
                    <?php endfor; ?>
                </div>
            </div>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_dow') ?></label>
                <div class="flex flex-wrap gap-2 mt-1">
                    <?php $dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']; ?>
                    <label class="inline-flex items-center gap-0.5 text-[0.65rem]">
                        <input type="checkbox" name="dow[]" value="-1" <?= in_array(-1, $dow) ? 'checked' : '' ?>>
                        <?= $p('admin_cron_form_any') ?>
                    </label>
                    <?php for ($dw = 0; $dw <= 6; $dw++): ?>
                        <label class="inline-flex items-center gap-0.5 text-[0.65rem]">
                            <input type="checkbox" name="dow[]" value="<?= $dw ?>" <?= in_array($dw, $dow) ? 'checked' : '' ?>> <?= $dayNames[$dw] ?>
                        </label>
                    <?php endfor; ?>
                </div>
            </div>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_hours') ?></label>
                <div class="flex flex-wrap gap-1 mt-1">
                    <label class="inline-flex items-center gap-0.5 text-[0.65rem]">
                        <input type="checkbox" name="hours[]" value="-1" <?= in_array(-1, $hours) ? 'checked' : '' ?>>
                        <?= $p('admin_cron_form_any') ?>
                    </label>
                    <?php for ($h = 0; $h <= 23; $h++): ?>
                        <label class="inline-flex items-center gap-0.5 text-[0.65rem]">
                            <input type="checkbox" name="hours[]" value="<?= $h ?>" <?= in_array($h, $hours) ? 'checked' : '' ?>> <?= sprintf('%02d', $h) ?>
                        </label>
                    <?php endfor; ?>
                </div>
            </div>

            <div>
                <label class="text-xs font-medium text-dim"><?= $p('admin_cron_form_minutes') ?></label>
                <div class="flex flex-wrap gap-1 mt-1">
                    <label class="inline-flex items-center gap-0.5 text-[0.65rem]">
                        <input type="checkbox" name="minutes[]" value="-1" <?= in_array(-1, $minutes) ? 'checked' : '' ?>> <?= $p('admin_cron_form_any') ?>
                    </label>
                    <?php for ($m = 0; $m <= 59; $m += 5): ?>
                        <label class="inline-flex items-center gap-0.5 text-[0.65rem]">
                            <input type="checkbox" name="minutes[]" value="<?= $m ?>" <?= in_array($m, $minutes) ? 'checked' : '' ?>> <?= sprintf('%02d', $m) ?>
                        </label>
                    <?php endfor; ?>
                </div>
            </div>
        </div>
    </div>

    <!-- Save/Cancel -->
    <div class="flex justify-end gap-2 mt-4">
        <a href="/admin/cron" class="btn btn-sm btn-ghost"><?= $p('admin_cron_form_cancel') ?></a>
        <button type="submit" class="btn btn-sm btn-primary"><i class="fas fa-save mr-1"></i>
            <?= $p('admin_cron_form_save') ?></button>
    </div>
</form>