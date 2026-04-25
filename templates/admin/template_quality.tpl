<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.tmpl_quality_title') ?? 'Template quality gate';
    $adminPage = 'styles';
</rax:php>

<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-circle-check"></i> <?= $p('admin.saved_success') ?? 'Saved.' ?></div>
</rax:if>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-shield-check mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_quality_title') ?? 'Template quality gate' ?>
    </h2>
    <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
</div>

<div class="grid grid-cols-1 md:grid-cols-3 gap-3 mb-4">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1">Total</div>
        <div class="text-xl font-bold"><?= (int) ($summary['total'] ?? 0) ?></div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1"><?= $p('admin.tmpl_quality_passing') ?? 'Passing' ?></div>
        <div class="text-xl font-bold rbs7-ec9caee1"><?= (int) ($summary['passing'] ?? 0) ?></div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="text-xs text-dim mb-1"><?= $p('admin.tmpl_quality_failing') ?? 'Failing' ?></div>
        <div class="text-xl font-bold" style="color:<?= ((int) ($summary['failing'] ?? 0)) > 0 ? '#ef4444' : '#94a3b8' ?>;"><?= (int) ($summary['failing'] ?? 0) ?></div>
    </div>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 mb-4">
    <h3 class="text-sm font-semibold mb-3"><i class="fas fa-sliders mr-1 rbs7-6fb3ea64"></i> Gate configuration</h3>
    <form method="GET" action="/admin/template-quality" class="grid grid-cols-1 md:grid-cols-3 gap-3">
        <input type="hidden" name="save" value="1">
        <div>
            <label class="text-xs text-dim mb-1 block"><?= $p('admin.tmpl_quality_min_score') ?? 'Min health score' ?></label>
            <input type="number" name="min_score" min="0" max="100" value="<?= (int) $cfg['min_score'] ?>" class="form-control form-control-sm">
        </div>
        <div class="md:col-span-2 flex gap-4 flex-wrap items-center">
            <label class="inline-flex items-center gap-1 text-xs cursor-pointer">
                <input type="checkbox" name="require_docs" value="1" <?= $cfg['require_docs'] ? 'checked' : '' ?>>
                <?= $p('admin.tmpl_quality_require_docs') ?? 'Require docs' ?>
            </label>
            <label class="inline-flex items-center gap-1 text-xs cursor-pointer">
                <input type="checkbox" name="require_snap" value="1" <?= $cfg['require_snap'] ? 'checked' : '' ?>>
                <?= $p('admin.tmpl_quality_require_snap') ?? 'Require at least 1 snapshot' ?>
            </label>
            <label class="inline-flex items-center gap-1 text-xs cursor-pointer">
                <input type="checkbox" name="no_lint" value="1" <?= $cfg['no_lint'] ? 'checked' : '' ?>>
                <?= $p('admin.tmpl_quality_no_lint') ?? 'No lint warnings' ?>
            </label>
            <label class="inline-flex items-center gap-1 text-xs cursor-pointer">
                <input type="checkbox" name="no_drift" value="1" <?= $cfg['no_drift'] ? 'checked' : '' ?>>
                <?= $p('admin.tmpl_quality_no_drift') ?? 'No core drift' ?>
            </label>
            <label class="inline-flex items-center gap-1 text-xs cursor-pointer ml-auto rbs7-38288887">
                <input type="checkbox" name="enforce" value="1" <?= $cfg['enforce'] ? 'checked' : '' ?>>
                <strong><?= $p('admin.tmpl_quality_enforce') ?? 'Block save on failing gate' ?></strong>
            </label>
        </div>
        <div class="md:col-span-3">
            <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-save mr-1"></i> Save config</button>
        </div>
    </form>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <table class="w-full text-sm">
        <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
            <tr>
                <th class="text-left py-2 px-3 w-24">Status</th>
                <th class="text-left py-2 px-3">Template</th>
                <th class="text-left py-2 px-3">Type</th>
                <th class="text-right py-2 px-3">Score</th>
                <th class="text-left py-2 px-3"><?= $p('admin.tmpl_quality_reasons') ?? 'Reasons' ?></th>
            </tr>
        </thead>
        <tbody>
            <?php foreach ($items as $it): ?>
                <?php $c = $it['passing'] ? '#22c55e' : '#ef4444'; ?>
                <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]">
                    <td class="py-2 px-3">
                        <span class="badge" style="background:<?= $c ?>22;color:<?= $c ?>;font-weight:700;">
                            <?= $it['passing'] ? ($p('admin.tmpl_quality_passing') ?? 'PASS') : ($p('admin.tmpl_quality_failing') ?? 'FAIL') ?>
                        </span>
                    </td>
                    <td class="py-2 px-3">
                        <a href="/admin/styles/templates/<?= $it['template_id'] ?>/edit" class="font-mono text-xs hover:underline rbs7-6fb3ea64">
                            <?= htmlspecialchars($it['title']) ?>
                        </a>
                        <span class="text-[0.6rem] text-dim">style #<?= $it['style_id'] ?></span>
                    </td>
                    <td class="py-2 px-3">
                        <span class="badge text-[0.6rem] rbs7-a375076a"><?= htmlspecialchars($it['type']) ?></span>
                    </td>
                    <td class="py-2 px-3 text-right font-mono"><?= $it['score'] ?></td>
                    <td class="py-2 px-3 text-xs">
                        <?php if (!empty($it['reasons'])): ?>
                            <ul class="list-disc ml-4 rbs7-578c7579">
                                <?php foreach ($it['reasons'] as $r): ?><li><?= htmlspecialchars($r) ?></li><?php endforeach; ?>
                            </ul>
                        <?php else: ?>
                            <span class="rbs7-ec9caee1">✓ all checks passed</span>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>
</div>
