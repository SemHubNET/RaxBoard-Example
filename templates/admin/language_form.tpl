<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = ($mode === 'edit' ? $p('admin.lang_edit_title') : $p('admin.lang_create_title'));
$adminPage = 'languages';
</rax:php>

<div class="flex flex-col gap-6">
    <div class="flex items-center justify-between">
        <div>
            <h2 class="text-lg font-bold">
                <?= $mode === 'edit' ? $p('admin.lang_edit_title') : $p('admin.lang_create_title') ?></h2>
            <p class="text-xs text-dim mt-0.5"><?= $p('admin.lang_form_subtitle') ?></p>
        </div>
        <a href="/admin/languages" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left mr-1"></i>
            <?= $p('admin.btn_back') ?></a>
    </div>

    <rax:if is="isset($error)">
    <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($error) ?></div>
    </rax:if>

    <div class="card">
        <div class="card-body p-6">
            <form method="POST"
                action="<?= $mode === 'edit' ? '/admin/languages/' . (int) $language['id'] . '/update' : '/admin/languages/store' ?>">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_lang_name') ?> *</label>
                        <input type="text" name="title" required class="form-control"
                            value="<?= htmlspecialchars($language['title'] ?? '') ?>">
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_lang_code') ?> *</label>
                        <input type="text" name="language_code" required class="form-control"
                            value="<?= htmlspecialchars($language['language_code'] ?? '') ?>"
                            pattern="[a-z]{2}(-[A-Z]{2})?">
                        <span class="text-xs text-dim"><?= $p('admin.label_lang_code_hint') ?></span>
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_parent_lang') ?></label>
                        <select name="parent_id" class="form-control">
                            <option value=""><?= $p('admin.label_parent_none') ?></option>
                            <rax:foreach loop="$languages as $l">
                            <rax:if is="($mode !== 'edit') || ($l['id'] ?? 0) !== ($language['id'] ?? 0)">
                            <option value="<?= (int) $l['id'] ?>" <?= ($l['id'] ?? 0) == ($language['parent_id'] ?? 0) ? 'selected' : '' ?>>
                                <?= htmlspecialchars($l['title'] ?? '') ?>
                            </option>
                            </rax:if>
                            </rax:foreach>
                        </select>
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_text_direction') ?></label>
                        <select name="text_direction" class="form-control">
                            <option value="ltr" <?= ($language['text_direction'] ?? 'ltr') === 'ltr' ? 'selected' : '' ?>>
                                <?= $p('admin.label_ltr') ?></option>
                            <option value="rtl" <?= ($language['text_direction'] ?? '') === 'rtl' ? 'selected' : '' ?>>
                                <?= $p('admin.label_rtl') ?></option>
                        </select>
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_date_format') ?></label>
                        <input type="text" name="date_format" class="form-control"
                            value="<?= htmlspecialchars($language['date_format'] ?? 'd.m.Y H:i') ?>">
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_time_format') ?></label>
                        <input type="text" name="time_format" class="form-control"
                            value="<?= htmlspecialchars($language['time_format'] ?? 'H:i') ?>">
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_decimal_sep') ?></label>
                        <input type="text" name="number_format_decimal" class="form-control" maxlength="5"
                            value="<?= htmlspecialchars($language['number_format_decimal'] ?? ',') ?>">
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_thousands_sep') ?></label>
                        <input type="text" name="number_format_thousands" class="form-control" maxlength="5"
                            value="<?= htmlspecialchars($language['number_format_thousands'] ?? '.') ?>">
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_currency_format') ?></label>
                        <input type="text" name="currency_format" class="form-control"
                            value="<?= htmlspecialchars($language['currency_format'] ?? '{amount} ₺') ?>">
                        <span class="text-xs text-dim"><?= $p('admin.label_currency_hint') ?></span>
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_week_start') ?></label>
                        <select name="week_start" class="form-control">
                            <option value="1" <?= ((int) ($language['week_start'] ?? 1)) === 1 ? 'selected' : '' ?>>
                                <?= $p('admin.label_monday') ?></option>
                            <option value="0" <?= ((int) ($language['week_start'] ?? 1)) === 0 ? 'selected' : '' ?>>
                                <?= $p('admin.label_sunday') ?></option>
                        </select>
                    </div>
                </div>

                <div class="flex items-center gap-4 mt-6">
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="hidden" name="user_selectable" value="0">
                        <input type="checkbox" name="user_selectable" value="1" <?= ($language['user_selectable'] ?? 1) ? 'checked' : '' ?> class="form-checkbox">
                        <span class="text-sm"><?= $p('admin.label_user_selectable') ?></span>
                    </label>
                </div>

                <div class="flex items-center gap-3 mt-6 pt-4 border-t border-[var(--color-border-dark)]">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save mr-1"></i>
                        <?= $mode === 'edit' ? $p('admin.btn_update') : $p('admin.btn_create') ?>
                    </button>
                    <a href="/admin/languages" class="btn btn-ghost"><?= $p('admin.btn_cancel') ?></a>
                </div>
            </form>
        </div>
    </div>
</div>