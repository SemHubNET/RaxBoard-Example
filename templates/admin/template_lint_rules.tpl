<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.tmpl_lint_rules_title') ?? 'Template lint rules';
    $adminPage = 'styles';
</rax:php>

<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-circle-check"></i> <?= $p('admin.saved_success') ?? 'Saved successfully.' ?></div>
</rax:if>
<rax:if is="isset($error) && $error">
    <div class="alert alert-danger mb-4"><i class="fas fa-circle-exclamation"></i> <?= htmlspecialchars($error) ?></div>
</rax:if>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-shield-halved mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_lint_rules_title') ?? 'Template lint rules' ?>
    </h2>
    <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
</div>

<p class="text-xs text-dim mb-3"><?= $p('admin.tmpl_lint_rules_desc') ?? 'Regex rules applied at save time. Block-severity rules reject the save; warn-severity rules are logged but allow the save.' ?></p>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden mb-4">
    <table class="w-full text-sm">
        <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
            <tr>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_lint_rule_name') ?? 'Name' ?></th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_lint_rule_pattern') ?? 'Pattern' ?></th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_lint_rule_severity') ?? 'Severity' ?></th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_lint_rule_applies') ?? 'Applies to' ?></th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_lint_rule_active') ?? 'Active' ?></th>
                <th class="text-right py-2 px-3"></th>
            </tr>
        </thead>
        <tbody id="lintRulesBody">
            <?php if (empty($rules)): ?>
                <tr><td colspan="6" class="py-8 text-center text-dim text-sm"><?= $p('admin.tmpl_lint_empty') ?? 'No rules defined.' ?></td></tr>
            <?php else: ?>
                <?php foreach ($rules as $r): ?>
                    <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]" data-rule-id="<?= (int) $r['id'] ?>">
                        <td class="py-2 px-3 font-semibold"><?= htmlspecialchars((string) $r['name']) ?></td>
                        <td class="py-2 px-3 font-mono text-xs rbs7-f5293d41" title="<?= htmlspecialchars((string) $r['pattern']) ?>"><?= htmlspecialchars((string) $r['pattern']) ?></td>
                        <td class="py-2 px-3">
                            <span class="badge text-[0.6rem]" style="<?= $r['severity'] === 'block' ? 'background:rgba(239,68,68,0.15);color:#ef4444;' : 'background:rgba(251,191,36,0.15);color:#fbbf24;' ?>"><?= htmlspecialchars((string) $r['severity']) ?></span>
                        </td>
                        <td class="py-2 px-3 text-xs"><?= htmlspecialchars((string) $r['applies_to']) ?></td>
                        <td class="py-2 px-3">
                            <?php if ((int) $r['is_active'] === 1): ?>
                                <i class="fas fa-circle-check rbs7-ec9caee1"></i>
                            <?php else: ?>
                                <i class="fas fa-circle-pause rbs7-8cd4ae71"></i>
                            <?php endif; ?>
                        </td>
                        <td class="py-2 px-3 text-right">
                            <button type="button" class="btn btn-icon btn-ghost btn-sm lint-edit-btn" data-rule='<?= htmlspecialchars(json_encode($r)) ?>' title="Edit">
                                <i class="fas fa-pen text-xs"></i>
                            </button>
                            <form method="POST" action="/admin/template-lint-rules/<?= (int) $r['id'] ?>/delete" class="inline"
                                  onsubmit="return confirm('Delete this lint rule?');">
                                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]"><i class="fas fa-trash text-xs"></i></button>
                            </form>
                        </td>
                    </tr>
                <?php endforeach; ?>
            <?php endif; ?>
        </tbody>
    </table>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
    <h3 class="text-sm font-semibold mb-3">
        <i class="fas fa-plus mr-1 rbs7-6fb3ea64"></i>
        <span id="lintFormTitle"><?= $p('admin.tmpl_lint_rule_add') ?? 'Add rule' ?></span>
    </h3>
    <form method="POST" action="/admin/template-lint-rules/save" id="lintForm">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <input type="hidden" name="id" id="lintRuleId" value="">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_lint_rule_name') ?? 'Name' ?></label>
                <input type="text" name="name" id="lintName" class="form-control form-control-sm" required maxlength="80">
            </div>
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_lint_rule_severity') ?? 'Severity' ?></label>
                <select name="severity" id="lintSeverity" class="form-control form-control-sm">
                    <option value="warn">warn</option>
                    <option value="block">block</option>
                </select>
            </div>
            <div class="md:col-span-2">
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_lint_rule_pattern') ?? 'Pattern (regex, use /.../ delimiters)' ?></label>
                <input type="text" name="pattern" id="lintPattern" class="form-control form-control-sm font-mono" required maxlength="500" placeholder="/example\b/i">
            </div>
            <div class="md:col-span-2">
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_lint_rule_message') ?? 'Message' ?></label>
                <input type="text" name="message" id="lintMessage" class="form-control form-control-sm" required maxlength="255">
            </div>
            <div>
                <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_lint_rule_applies') ?? 'Applies to' ?></label>
                <select name="applies_to" id="lintApplies" class="form-control form-control-sm">
                    <option value="all">all</option>
                    <option value="public">public</option>
                    <option value="admin">admin</option>
                    <option value="email">email</option>
                    <option value="install">install</option>
                </select>
            </div>
            <div class="flex items-center">
                <label class="inline-flex items-center gap-2 text-sm cursor-pointer mt-5">
                    <input type="checkbox" name="is_active" id="lintActive" value="1" checked>
                    <?= $p('admin.tmpl_lint_rule_active') ?? 'Active' ?>
                </label>
            </div>
        </div>
        <div class="flex gap-2 mt-4">
            <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i> <?= $p('admin_save') ?? 'Save' ?></button>
            <button type="button" id="lintCancelBtn" class="btn btn-ghost hidden"><?= $p('admin_cancel') ?? 'Cancel' ?></button>
        </div>
    </form>
</div>

<script>
(function () {
    var form = document.getElementById('lintForm');
    var title = document.getElementById('lintFormTitle');
    var cancel = document.getElementById('lintCancelBtn');

    function clearForm() {
        document.getElementById('lintRuleId').value = '';
        document.getElementById('lintName').value = '';
        document.getElementById('lintPattern').value = '';
        document.getElementById('lintMessage').value = '';
        document.getElementById('lintSeverity').value = 'warn';
        document.getElementById('lintApplies').value = 'all';
        document.getElementById('lintActive').checked = true;
        title.textContent = 'Add rule';
        cancel.classList.add('hidden');
    }

    document.querySelectorAll('.lint-edit-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            try {
                var r = JSON.parse(btn.dataset.rule);
                document.getElementById('lintRuleId').value = r.id;
                document.getElementById('lintName').value = r.name;
                document.getElementById('lintPattern').value = r.pattern;
                document.getElementById('lintMessage').value = r.message;
                document.getElementById('lintSeverity').value = r.severity;
                document.getElementById('lintApplies').value = r.applies_to;
                document.getElementById('lintActive').checked = (parseInt(r.is_active, 10) === 1);
                title.textContent = 'Edit rule #' + r.id;
                cancel.classList.remove('hidden');
                form.scrollIntoView({ behavior: 'smooth' });
            } catch (e) {}
        });
    });
    cancel.addEventListener('click', clearForm);
})();
</script>
