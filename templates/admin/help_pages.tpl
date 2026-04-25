<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('help_pages'); $adminPage = 'help-pages'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-xl font-bold"><?= $p('help_pages') ?></h1>
</div>

<!-- Add / Edit Form -->
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-5 mb-6"
    id="helpPageForm">
    <h3 class="text-sm font-semibold mb-3" id="formTitle"><?= $p('admin_help_page_add') ?></h3>
    <form method="post" action="/admin/help-pages/save" id="helpForm">
        <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />
        <input type="hidden" name="id" value="0" id="formId" />
        <input type="hidden" name="advanced_mode" value="0" id="formAdvancedMode" />
        <div class="grid grid-cols-1 md:grid-cols-2 gap-3 mb-3">
            <div>
                <label class="text-xs text-dim"><?= $p('admin_help_page_name') ?></label>
                <input type="text" name="page_name" id="formPageName" required
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
            <div>
                <label class="text-xs text-dim"><?= $p('admin_help_page_title') ?></label>
                <input type="text" name="title" id="formPageTitle" required
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>
        </div>
        <div class="mb-3">
            <label class="text-xs text-dim"><?= $p('admin_help_page_content') ?></label>
            <textarea name="content" rows="6" id="formContent"
                class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]"></textarea>
        </div>
        <div class="flex gap-3 items-end flex-wrap">
            <div>
                <label class="text-xs text-dim"><?= $p('admin_help_page_order') ?></label>
                <input type="number" name="display_order" value="0" id="formOrder"
                    class="w-20 bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-3 py-2 text-sm" />
            </div>
            <label class="flex items-center gap-2 text-sm">
                <input type="checkbox" name="active" value="1" checked id="formActive" />
                <?= $p('admin_help_page_active') ?>
            </label>
            <label class="flex items-center gap-2 text-sm">
                <input type="checkbox" value="1" id="formCustomHtml"
                    onchange="document.getElementById('formAdvancedMode').value = this.checked ? '1' : '0'" />
                <?= $p('admin_help_page_custom_html') ?>
            </label>
            <div class="ml-auto flex gap-2">
                <button type="button" onclick="resetForm()" class="btn btn-ghost text-sm px-4 py-2 rounded-lg rbs7-cb458930"
                    id="cancelBtn">
                    <i class="fas fa-xmark mr-1"></i> <?= $p('system_cancel') ?>
                </button>
                <button type="submit" class="btn btn-primary text-sm px-4 py-2 rounded-lg">
                    <i class="fas fa-save mr-1"></i> <span id="submitLabel"><?= $p('system_save') ?></span>
                </button>
            </div>
        </div>
    </form>
</div>

<!-- List -->
<rax:if is="empty($pages)">
    <p class="text-dim text-sm"><?= $p('admin_help_page_empty') ?></p>
    <rax:else />
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
        <table class="w-full text-sm">
            <thead>
                <tr class="border-b border-[var(--color-border-dark)] text-left text-dim text-xs uppercase">
                    <th class="px-4 py-3"><?= $p('admin_column_id') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_help_page_name_col') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_column_title') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_help_page_order') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_column_active') ?></th>
                    <th class="px-4 py-3"><?= $p('admin_help_page_custom_html') ?></th>
                    <th class="px-4 py-3 text-right"><?= $p('admin_actions') ?></th>
                </tr>
            </thead>
            <tbody>
                <rax:foreach loop="$pages as $pg">
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-[var(--color-dark-hover)]"
                        id="row-<?= (int) $pg['help_page_id'] ?>">
                        <td class="px-4 py-3 text-dim"><?= (int) $pg['help_page_id'] ?></td>
                        <td class="px-4 py-3 font-mono text-xs"><?= $e($pg['page_name']) ?></td>
                        <td class="px-4 py-3 font-medium"><?= $e($pg['title']) ?></td>
                        <td class="px-4 py-3 text-dim"><?= (int) $pg['display_order'] ?></td>
                        <td class="px-4 py-3">
                            <?php if ($pg['active']): ?>
                                <span class="text-green-400 text-xs"><i class="fas fa-check"></i></span>
                            <?php else: ?>
                                <span class="text-red-400 text-xs"><i class="fas fa-xmark"></i></span>
                            <?php endif; ?>
                        </td>
                        <td class="px-4 py-3">
                            <?php if (!empty($pg['advanced_mode'])): ?>
                                <span class="text-amber-400 text-xs"><i class="fas fa-code"></i></span>
                            <?php else: ?>
                                <span class="text-dim text-xs">—</span>
                            <?php endif; ?>
                        </td>
                        <td class="px-4 py-3 text-right">
                            <button type="button"
                                onclick="editPage(<?= (int) $pg['help_page_id'] ?>, <?= $e(json_encode($pg['page_name'])) ?>, <?= $e(json_encode($pg['title'])) ?>, <?= $e(json_encode($pg['content'])) ?>, <?= (int) $pg['display_order'] ?>, <?= $pg['active'] ? 1 : 0 ?>, <?= !empty($pg['advanced_mode']) ? 1 : 0 ?>)"
                                class="text-blue-400 hover:text-blue-300 text-xs mr-2 cursor-pointer">
                                <i class="fas fa-pen"></i> <?= $p('admin_edit') ?>
                            </button>
                            <form method="post" action="/admin/help-pages/delete" class="inline"
                                onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_help_page_delete_confirm') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                <input type="hidden" name="_csrf_token" value="<?= $e($csrf_token ?? '') ?>" />
                                <input type="hidden" name="id" value="<?= (int) $pg['help_page_id'] ?>" />
                                <button type="submit" class="text-red-400 hover:text-red-300 text-xs cursor-pointer"><i
                                        class="fas fa-trash"></i> <?= $p('admin_delete') ?></button>
                            </form>
                        </td>
                    </tr>
                </rax:foreach>
            </tbody>
        </table>
    </div>
</rax:if>

<script>
    const PHRASES = {
        add: <?= json_encode($p('admin_help_page_add')) ?>,
        edit: <?= json_encode($p('admin_help_page_edit')) ?>,
        save: <?= json_encode($p('system_save')) ?>,
        update: <?= json_encode($p('admin_update')) ?>
    };

    function editPage(id, pageName, title, content, order, active, advancedMode) {
        document.getElementById('formId').value = id;
        document.getElementById('formPageName').value = pageName;
        document.getElementById('formPageTitle').value = title;
        document.getElementById('formContent').value = content;
        document.getElementById('formOrder').value = order;
        document.getElementById('formActive').checked = !!active;
        document.getElementById('formCustomHtml').checked = !!advancedMode;
        document.getElementById('formAdvancedMode').value = advancedMode ? '1' : '0';
        document.getElementById('formTitle').textContent = PHRASES.edit + ': ' + title;
        document.getElementById('submitLabel').textContent = PHRASES.update;
        document.getElementById('cancelBtn').style.display = '';
        document.getElementById('formPageName').readOnly = true;
        document.getElementById('formPageName').classList.add('opacity-50');
        document.getElementById('helpPageForm').scrollIntoView({ behavior: 'smooth', block: 'start' });
    }

    function resetForm() {
        document.getElementById('formId').value = '0';
        document.getElementById('formPageName').value = '';
        document.getElementById('formPageTitle').value = '';
        document.getElementById('formContent').value = '';
        document.getElementById('formOrder').value = '0';
        document.getElementById('formActive').checked = true;
        document.getElementById('formCustomHtml').checked = false;
        document.getElementById('formAdvancedMode').value = '0';
        document.getElementById('formTitle').textContent = PHRASES.add;
        document.getElementById('submitLabel').textContent = PHRASES.save;
        document.getElementById('cancelBtn').style.display = 'none';
        document.getElementById('formPageName').readOnly = false;
        document.getElementById('formPageName').classList.remove('opacity-50');
    }
</script>