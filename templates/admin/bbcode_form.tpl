<rax:extends template="admin/layout" />

<rax:php>
    $isEdit = isset($bbCode) && $bbCode !== null;
    $pageTitle = $isEdit ? $p('admin_bbcode_edit') : $p('admin_bbcode_add');
    $adminPage = 'bbcodes';
</rax:php>

<rax:if is="!empty($flash_error)">
<div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i>
    <?= htmlspecialchars($flash_error) ?></div>
</rax:if>

<div class="mb-4">
    <a href="/admin/bb-codes" class="text-xs text-dim hover:text-[var(--color-primary-400)]">
        <i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_bbcode_back_to_list') ?>
    </a>
</div>

<form method="POST" action="<?= $isEdit ? '/admin/bb-codes/' . $bbCode->id . '/update' : '/admin/bb-codes/store' ?>">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">

        <!-- Left Column: Basic Info -->
        <div class="card p-5">
            <h3 class="text-sm font-bold mb-4"><i class="fas fa-info-circle mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_bbcode_basic_info') ?></h3>

            <div class="space-y-4">
                <!-- Tag Name -->
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_tag_name') ?></label>
                    <input type="text" name="tag_name" value="<?= htmlspecialchars($isEdit ? $bbCode->tagName : '') ?>"
                           class="form-control" required pattern="[a-z][a-z0-9_]{0,24}"
                           placeholder="e.g. accordion" <?= ($isEdit && !$bbCode->isCustom) ? 'readonly' : '' ?>>
                    <p class="text-[0.65rem] text-dim mt-1"><?= $p('admin_bbcode_tag_name_help') ?></p>
                </div>

                <!-- Title -->
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_field_title') ?></label>
                    <input type="text" name="title" value="<?= htmlspecialchars($isEdit ? $bbCode->title : '') ?>"
                           class="form-control" required>
                </div>

                <!-- Description -->
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_field_description') ?></label>
                    <input type="text" name="description" value="<?= htmlspecialchars($isEdit ? $bbCode->description : '') ?>"
                           class="form-control">
                </div>

                <!-- Display Order -->
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_display_order') ?></label>
                    <input type="number" name="display_order" value="<?= $isEdit ? $bbCode->displayOrder : 0 ?>"
                           class="form-control" min="0">
                </div>

                <!-- Active -->
                <rax:if is="$isEdit">
                <div class="flex items-center gap-2">
                    <input type="hidden" name="active" value="0">
                    <input type="checkbox" name="active" value="1" id="active"
                           class="w-4 h-4 rounded" <?= $bbCode->active ? 'checked' : '' ?>>
                    <label for="active" class="text-sm"><?= $p('admin_active') ?></label>
                </div>
                </rax:if>
            </div>
        </div>

        <!-- Right Column: Rendering -->
        <div class="card p-5">
            <h3 class="text-sm font-bold mb-4"><i class="fas fa-wand-magic-sparkles mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_bbcode_rendering') ?></h3>

            <div class="space-y-4">
                <!-- Mode -->
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_mode') ?></label>
                    <select name="bb_code_mode" class="form-control" id="bbCodeMode">
                        <option value="replace" <?= ($isEdit && $bbCode->bbCodeMode === 'replace') ? 'selected' : '' ?>><?= $p('admin_bbcode_mode_replace') ?></option>
                        <option value="callback" <?= ($isEdit && $bbCode->bbCodeMode === 'callback') ? 'selected' : '' ?>><?= $p('admin_bbcode_mode_callback') ?></option>
                    </select>
                </div>

                <!-- Has Option -->
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_has_option') ?></label>
                    <select name="has_option" class="form-control">
                        <option value="no" <?= ($isEdit && $bbCode->hasOption === 'no') ? 'selected' : '' ?>><?= $p('admin_bbcode_option_no') ?></option>
                        <option value="yes" <?= ($isEdit && $bbCode->hasOption === 'yes') ? 'selected' : '' ?>><?= $p('admin_bbcode_option_yes') ?></option>
                        <option value="optional" <?= ($isEdit && $bbCode->hasOption === 'optional') ? 'selected' : '' ?>><?= $p('admin_bbcode_option_optional') ?></option>
                    </select>
                </div>

                <!-- Replace HTML -->
                <div id="replaceSection">
                    <label class="form-label"><?= $p('admin_bbcode_replace_html') ?></label>
                    <textarea name="replace_html" rows="3" class="form-control font-mono text-xs"
                              placeholder='<div class="my-tag">{text}</div>'><?= htmlspecialchars($isEdit ? ($bbCode->replaceHtml ?? '') : '') ?></textarea>
                    <p class="text-[0.65rem] text-dim mt-1"><?= $p('admin_bbcode_replace_html_help') ?></p>
                </div>

                <!-- Replace HTML Email -->
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_replace_email') ?></label>
                    <textarea name="replace_html_email" rows="2" class="form-control font-mono text-xs"><?= htmlspecialchars($isEdit ? ($bbCode->replaceHtmlEmail ?? '') : '') ?></textarea>
                </div>

                <!-- Replace Text -->
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_replace_text') ?></label>
                    <textarea name="replace_text" rows="2" class="form-control font-mono text-xs"><?= htmlspecialchars($isEdit ? ($bbCode->replaceText ?? '') : '') ?></textarea>
                </div>

                <!-- Callback Class + Method -->
                <div class="rbs7-cb458930" id="callbackSection">
                    <div class="grid grid-cols-2 gap-3">
                        <div>
                            <label class="form-label"><?= $p('admin_bbcode_callback_class') ?></label>
                            <input type="text" name="callback_class" value="<?= htmlspecialchars($isEdit ? $bbCode->callbackClass : '') ?>"
                                   class="form-control font-mono text-xs">
                        </div>
                        <div>
                            <label class="form-label"><?= $p('admin_bbcode_callback_method') ?></label>
                            <input type="text" name="callback_method" value="<?= htmlspecialchars($isEdit ? $bbCode->callbackMethod : '') ?>"
                                   class="form-control font-mono text-xs">
                        </div>
                    </div>
                </div>

                <!-- Option Regex -->
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_option_regex') ?></label>
                    <input type="text" name="option_regex" value="<?= htmlspecialchars($isEdit ? $bbCode->optionRegex : '') ?>"
                           class="form-control font-mono text-xs" placeholder="/^[a-z0-9]+$/i">
                </div>
            </div>
        </div>

        <!-- Advanced Options -->
        <div class="card p-5">
            <h3 class="text-sm font-bold mb-4"><i class="fas fa-cog mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_bbcode_advanced') ?></h3>

            <div class="grid grid-cols-2 gap-3">
                <label class="flex items-center gap-2 text-sm">
                    <input type="hidden" name="plain_children" value="0">
                    <input type="checkbox" name="plain_children" value="1" class="w-4 h-4 rounded"
                           <?= ($isEdit && $bbCode->plainChildren) ? 'checked' : '' ?>>
                    <?= $p('admin_bbcode_plain_children') ?>
                </label>
                <label class="flex items-center gap-2 text-sm">
                    <input type="hidden" name="disable_smilies" value="0">
                    <input type="checkbox" name="disable_smilies" value="1" class="w-4 h-4 rounded"
                           <?= ($isEdit && $bbCode->disableSmilies) ? 'checked' : '' ?>>
                    <?= $p('admin_bbcode_disable_smilies') ?>
                </label>
                <label class="flex items-center gap-2 text-sm">
                    <input type="hidden" name="disable_autolink" value="0">
                    <input type="checkbox" name="disable_autolink" value="1" class="w-4 h-4 rounded"
                           <?= ($isEdit && $bbCode->disableAutolink) ? 'checked' : '' ?>>
                    <?= $p('admin_bbcode_disable_autolink') ?>
                </label>
                <label class="flex items-center gap-2 text-sm">
                    <input type="hidden" name="disable_nl2br" value="0">
                    <input type="checkbox" name="disable_nl2br" value="1" class="w-4 h-4 rounded"
                           <?= ($isEdit && $bbCode->disableNl2br) ? 'checked' : '' ?>>
                    <?= $p('admin_bbcode_disable_nl2br') ?>
                </label>
                <label class="flex items-center gap-2 text-sm">
                    <input type="hidden" name="allow_empty" value="0">
                    <input type="checkbox" name="allow_empty" value="1" class="w-4 h-4 rounded"
                           <?= ($isEdit && $bbCode->allowEmpty) ? 'checked' : '' ?>>
                    <?= $p('admin_bbcode_allow_empty') ?>
                </label>
                <label class="flex items-center gap-2 text-sm">
                    <input type="hidden" name="allow_signature" value="0">
                    <input type="checkbox" name="allow_signature" value="1" class="w-4 h-4 rounded"
                           <?= ($isEdit && $bbCode->allowSignature) ? 'checked' : '' ?>>
                    <?= $p('admin_bbcode_allow_signature') ?>
                </label>
            </div>

            <div class="mt-4">
                <label class="form-label"><?= $p('admin_bbcode_trim_lines') ?></label>
                <input type="number" name="trim_lines_after" value="<?= $isEdit ? $bbCode->trimLinesAfter : 0 ?>"
                       class="form-control w-24" min="0">
            </div>
        </div>

        <!-- Editor Icon + Example -->
        <div class="card p-5">
            <h3 class="text-sm font-bold mb-4"><i class="fas fa-icons mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_bbcode_editor_icon') ?></h3>

            <div class="space-y-4">
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_icon_type') ?></label>
                    <select name="editor_icon_type" class="form-control">
                        <option value="none" <?= ($isEdit && $bbCode->editorIconType === 'none') ? 'selected' : '' ?>><?= $p('admin_bbcode_icon_none') ?></option>
                        <option value="fa" <?= ($isEdit && $bbCode->editorIconType === 'fa') ? 'selected' : '' ?>><?= $p('admin_bbcode_icon_fa') ?></option>
                        <option value="image" <?= ($isEdit && $bbCode->editorIconType === 'image') ? 'selected' : '' ?>><?= $p('admin_bbcode_icon_image') ?></option>
                    </select>
                </div>
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_icon_value') ?></label>
                    <input type="text" name="editor_icon_value" value="<?= htmlspecialchars($isEdit ? $bbCode->editorIconValue : '') ?>"
                           class="form-control" placeholder="fa-magic or https://...">
                </div>

                <hr class="border-[var(--color-border-dark)]">

                <div>
                    <label class="form-label"><?= $p('admin_bbcode_example_usage') ?></label>
                    <textarea name="example_usage" rows="2" class="form-control font-mono text-xs"
                              placeholder="[tag]Example content[/tag]"><?= htmlspecialchars($isEdit ? ($bbCode->exampleUsage ?? '') : '') ?></textarea>
                </div>
                <div>
                    <label class="form-label"><?= $p('admin_bbcode_example_output') ?></label>
                    <textarea name="example_output" rows="2" class="form-control font-mono text-xs"><?= htmlspecialchars($isEdit ? ($bbCode->exampleOutput ?? '') : '') ?></textarea>
                </div>
            </div>
        </div>
    </div>

    <!-- Live Preview -->
    <div class="card mt-4 rbs7-cb458930" id="previewCard">
        <div class="card-header flex items-center justify-between">
            <h3 class="text-sm font-semibold"><i class="fas fa-eye mr-1 text-[var(--color-primary-400)]"></i> <?= $p('admin_bbcode_preview') ?></h3>
        </div>
        <div class="card-body rbs7-a27b4581" id="previewOutput">
            <span class="text-dim text-xs"><?= $p('admin_bbcode_preview_hint') ?></span>
        </div>
    </div>

    <!-- Submit -->
    <div class="flex items-center justify-end gap-3 mt-6">
        <button type="button" class="btn btn-ghost" onclick="runPreview()"><i class="fas fa-eye mr-1"></i>
            <?= $p('admin_bbcode_preview') ?></button>
        <a href="/admin/bb-codes" class="btn btn-ghost"><?= $p('admin_cancel') ?></a>
        <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i>
            <?= $p('admin_save') ?></button>
    </div>
</form>

<script>
document.getElementById('bbCodeMode')?.addEventListener('change', function() {
    const isCallback = this.value === 'callback';
    document.getElementById('replaceSection').style.display = isCallback ? 'none' : '';
    document.getElementById('callbackSection').style.display = isCallback ? '' : 'none';
});
// Fire on load
document.getElementById('bbCodeMode')?.dispatchEvent(new Event('change'));

// Live preview
async function runPreview() {
    const form = document.querySelector('form');
    const data = new URLSearchParams();
    data.append('_csrf_token', form.querySelector('[name=_csrf_token]')?.value || '');
    data.append('tag_name', form.querySelector('[name=tag_name]')?.value || 'tag');
    data.append('replace_html', form.querySelector('[name=replace_html]')?.value || '');
    data.append('example_usage', form.querySelector('[name=example_usage]')?.value || '');

    const card = document.getElementById('previewCard');
    const output = document.getElementById('previewOutput');
    card.style.display = '';
    output.innerHTML = '<span class="text-dim text-xs"><i class="fas fa-spinner fa-spin mr-1"></i> Loading...</span>';

    try {
        const res = await fetch('/admin/bb-codes/preview', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest' },
            body: data.toString(),
        });
        const json = await res.json();
        output.innerHTML = json.html || '<span class="text-dim text-xs">No output</span>';
    } catch (e) {
        output.innerHTML = '<span class="text-red-400 text-xs">Preview failed</span>';
    }
}
</script>
