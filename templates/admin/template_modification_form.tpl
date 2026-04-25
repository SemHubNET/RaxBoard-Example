<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = $mod ? $p('admin_tpl_mod_edit') : $p('admin_tpl_mod_add');
$adminPage = 'styles';
</rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-2xl font-bold"><?= $mod ? $p('admin_tpl_mod_edit') : $p('admin_tpl_mod_add') ?></h1>
    <a href="/admin/template-modifications" class="btn btn-ghost btn-sm">
        <i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?>
    </a>
</div>

<rax:if is="!empty($error)">
<div class="alert alert-danger mb-4">
    <i class="fas fa-exclamation-circle mr-1"></i> <?= $e($error) ?>
</div>
</rax:if>

<form method="post" action="/admin/template-modifications/save" class="card p-6" id="modForm">
    <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>">
    <rax:if is="$mod">
    <input type="hidden" name="id" value="<?= $e((string) $mod->id) ?>">
    </rax:if>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <!-- Left column -->
        <div class="space-y-4">
            <!-- Modification Key -->
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_tpl_mod_key') ?></label>
                <input type="text" name="modification_key" 
                       value="<?= $e($mod ? $mod->modificationKey : '') ?>"
                       <?= $mod ? 'readonly' : '' ?>
                       class="form-control w-full <?= $mod ? 'opacity-60' : '' ?>"
                       placeholder="my_modification_key" required>
                <p class="text-xs text-dim mt-1"><?= $p('admin_tpl_mod_key_help') ?></p>
            </div>

            <!-- Template Name with Autocomplete -->
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_tpl_mod_template') ?></label>
                <input type="text" name="template_name" id="templateNameInput"
                       value="<?= $e($mod ? $mod->templateName : '') ?>"
                       class="form-control w-full"
                       list="templateSuggestions"
                       placeholder="thread/show" required
                       autocomplete="off">
                <datalist id="templateSuggestions">
                    <rax:foreach loop="($templateList ?? []) as $tpl">
                    <option value="<?= $e($tpl) ?>">
                    </rax:foreach>
                </datalist>
                <p class="text-xs text-dim mt-1">
                    <i class="fas fa-info-circle mr-1"></i>
                    <?= $p('admin_tpl_mod_template_help') ?>
                    <span class="text-[var(--color-primary-400)]">— <?= count($templateList ?? []) ?> <?= $p('admin.tpl_mod_available_count') ?></span>
                </p>
            </div>

            <!-- Description -->
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_tpl_mod_description') ?></label>
                <input type="text" name="description" 
                       value="<?= $e($mod ? $mod->description : '') ?>"
                       class="form-control w-full"
                       placeholder="<?= $p('admin.tpl_mod_desc_placeholder') ?>">
                <p class="text-xs text-dim mt-1"><?= $p('admin_tpl_mod_description_help') ?></p>
            </div>

            <!-- Search Type -->
            <div>
                <label class="block text-sm font-medium mb-1"><?= $p('admin_tpl_mod_search_type') ?></label>
                <div class="flex flex-wrap gap-4">
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="radio" name="search_type" value="simple" 
                               <?= (!$mod || $mod->searchType === 'simple') ? 'checked' : '' ?>
                               class="accent-[var(--color-primary-500)]">
                        <span class="text-sm"><?= $p('admin_tpl_mod_search_simple') ?></span>
                    </label>
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="radio" name="search_type" value="regex"
                               <?= ($mod && $mod->searchType === 'regex') ? 'checked' : '' ?>
                               class="accent-[var(--color-primary-500)]">
                        <span class="text-sm"><?= $p('admin_tpl_mod_search_regex') ?></span>
                    </label>
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="radio" name="search_type" value="insert_before"
                               <?= ($mod && $mod->searchType === 'insert_before') ? 'checked' : '' ?>
                               class="accent-[var(--color-primary-500)]">
                        <span class="text-sm"><?= $p('admin_tpl_mod_search_insert_before') ?></span>
                    </label>
                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="radio" name="search_type" value="insert_after"
                               <?= ($mod && $mod->searchType === 'insert_after') ? 'checked' : '' ?>
                               class="accent-[var(--color-primary-500)]">
                        <span class="text-sm"><?= $p('admin_tpl_mod_search_insert_after') ?></span>
                    </label>
                </div>
            </div>

            <!-- Execution Order + Add-on -->
            <div class="flex gap-4">
                <div class="flex-1">
                    <label class="block text-sm font-medium mb-1"><?= $p('admin_tpl_mod_order') ?></label>
                    <input type="number" name="execution_order" 
                           value="<?= $e((string) ($mod ? $mod->executionOrder : 10)) ?>"
                           class="form-control w-full" min="0" max="9999">
                    <p class="text-xs text-dim mt-1"><?= $p('admin_tpl_mod_order_help') ?></p>
                </div>
                <div class="flex-1">
                    <label class="block text-sm font-medium mb-1"><?= $p('admin_tpl_mod_addon') ?></label>
                    <input type="text" name="add_on_id" 
                           value="<?= $e($mod ? $mod->addOnId : '_core') ?>"
                           class="form-control w-full">
                </div>
            </div>

            <!-- Enabled -->
            <div class="flex items-center gap-2">
                <input type="hidden" name="enabled" value="0">
                <input type="checkbox" name="enabled" value="1" id="enabled"
                       <?= (!$mod || $mod->enabled) ? 'checked' : '' ?>
                       class="accent-[var(--color-primary-500)]">
                <label for="enabled" class="text-sm font-medium cursor-pointer"><?= $p('admin_tpl_mod_enabled') ?></label>
            </div>
        </div>

        <!-- Right column: Find / Replace -->
        <div class="space-y-4">
            <div>
                <label class="block text-sm font-medium mb-1">
                    <i class="fas fa-search mr-1 text-[var(--color-primary-500)]"></i>
                    <?= $p('admin_tpl_mod_find') ?>
                </label>
                <textarea name="find_text" rows="8" id="findTextArea"
                          class="form-control w-full font-mono text-xs"
                          placeholder="<!-- target text -->" required><?= $e($mod ? $mod->findText : '') ?></textarea>
                <p class="text-xs text-dim mt-1"><?= $p('admin_tpl_mod_find_help') ?></p>
            </div>

            <div>
                <label class="block text-sm font-medium mb-1">
                    <i class="fas fa-exchange-alt mr-1 text-green-400"></i>
                    <?= $p('admin_tpl_mod_replace') ?>
                </label>
                <textarea name="replace_text" rows="8" id="replaceTextArea"
                          class="form-control w-full font-mono text-xs"
                          placeholder="<!-- replacement text -->"><?= $e($mod ? $mod->replaceText : '') ?></textarea>
                <p class="text-xs text-dim mt-1"><?= $p('admin_tpl_mod_replace_help') ?></p>
            </div>

            <!-- Test Section -->
            <div class="border border-[var(--color-border)] dark:border-[var(--color-border-dark)] rounded-lg p-4 rbs7-1544917c">
                <div class="flex items-center justify-between mb-3">
                    <label class="block text-sm font-medium">
                        <i class="fas fa-flask mr-1 text-[var(--color-primary-400)]"></i>
                        <?= $p('admin_tpl_mod_test') ?>
                    </label>
                    <button type="button" id="testBtn" class="btn btn-ghost btn-sm text-[var(--color-primary-400)]">
                        <i class="fas fa-play mr-1"></i> <?= $p('admin.tpl_mod_run_test') ?>
                    </button>
                </div>
                <textarea id="sampleContent" rows="4"
                          class="form-control w-full font-mono text-xs mb-2"
                          placeholder="<?= $p('admin.tpl_mod_sample_placeholder') ?>"></textarea>
                <div id="testResult" class="mt-2 rbs7-cb458930">
                    <div id="testStatus" class="text-xs font-medium mb-1"></div>
                    <pre id="testOutput" class="text-xs font-mono p-3 rounded overflow-x-auto rbs7-70ffc5f8" 
                        ></pre>
                </div>
            </div>
        </div>
    </div>

    <!-- Actions -->
    <div class="flex items-center justify-end gap-3 mt-6 pt-4 border-t border-[var(--color-border)] dark:border-[var(--color-border-dark)]">
        <a href="/admin/template-modifications" class="btn btn-ghost btn-sm"><?= $p('admin_cancel') ?></a>
        <button type="submit" class="btn btn-primary btn-sm">
            <i class="fas fa-save mr-1"></i> <?= $p('admin_save') ?>
        </button>
    </div>
</form>

<script>
var PHRASES = {
    provideBoth: '<?= addslashes($p('admin.tpl_mod_provide_both')) ?>',
    testing: '<?= addslashes($p('admin.tpl_mod_testing')) ?>',
    matchResult: '<?= addslashes($p('admin.tpl_mod_match_result')) ?>',
    noMatch: '<?= addslashes($p('admin.tpl_mod_no_match')) ?>',
    requestFailed: '<?= addslashes($p('admin.tpl_mod_request_failed')) ?>',
    runTest: '<?= addslashes($p('admin.tpl_mod_run_test')) ?>'
};

document.addEventListener('DOMContentLoaded', function() {
    const testBtn = document.getElementById('testBtn');
    const sampleContent = document.getElementById('sampleContent');
    const findText = document.getElementById('findTextArea');
    const replaceText = document.getElementById('replaceTextArea');
    const testResult = document.getElementById('testResult');
    const testStatus = document.getElementById('testStatus');
    const testOutput = document.getElementById('testOutput');
    const csrfToken = document.querySelector('input[name="_csrf_token"]').value;

    testBtn.addEventListener('click', async function() {
        const searchType = document.querySelector('input[name="search_type"]:checked')?.value || 'simple';
        const sample = sampleContent.value;
        
        if (!sample.trim() || !findText.value.trim()) {
            testStatus.innerHTML = '<span class="rbs7-124741b6"><i class="fas fa-exclamation-triangle mr-1"></i>' + PHRASES.provideBoth + '</span>';
            testResult.style.display = 'block';
            testOutput.style.display = 'none';
            return;
        }

        testBtn.disabled = true;
        testBtn.innerHTML = '<i class="fas fa-spinner fa-spin mr-1"></i>' + PHRASES.testing;

        try {
            const formData = new FormData();
            formData.append('_csrf_token', csrfToken);
            formData.append('search_type', searchType);
            formData.append('find_text', findText.value);
            formData.append('replace_text', replaceText.value);
            formData.append('sample_content', sample);

            const res = await fetch('/admin/template-modifications/test', {
                method: 'POST',
                body: formData,
            });
            const data = await res.json();

            testResult.style.display = 'block';
            testOutput.style.display = 'block';

            if (data.error) {
                testStatus.innerHTML = '<span class="rbs7-124741b6"><i class="fas fa-times-circle mr-1"></i>' + data.error + '</span>';
                testOutput.textContent = sample;
            } else if (data.matched) {
                testStatus.innerHTML = '<span class="rbs7-73272816"><i class="fas fa-check-circle mr-1"></i>' + PHRASES.matchResult + '</span>';
                testOutput.textContent = data.result;
            } else {
                testStatus.innerHTML = '<span class="rbs7-38288887"><i class="fas fa-info-circle mr-1"></i>' + PHRASES.noMatch + '</span>';
                testOutput.textContent = sample;
            }
        } catch (err) {
            testStatus.innerHTML = '<span class="rbs7-124741b6"><i class="fas fa-times-circle mr-1"></i>' + PHRASES.requestFailed + ': ' + err.message + '</span>';
        } finally {
            testBtn.disabled = false;
            testBtn.innerHTML = '<i class="fas fa-play mr-1"></i>' + PHRASES.runTest;
        }
    });
});
</script>
