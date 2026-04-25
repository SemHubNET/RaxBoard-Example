<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.tmpl_global_search_title') ?? 'Global template search';
    $adminPage = 'styles';
</rax:php>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-magnifying-glass mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_global_search_title') ?? 'Global template search' ?>
    </h2>
    <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
</div>

<form method="GET" action="/admin/templates/global-search" class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4 mb-4">
    <div class="flex gap-2 items-end flex-wrap">
        <div class="rbs7-57f68680">
            <label class="text-xs text-dim mb-1 block">Search (regex delimited if regex mode on)</label>
            <input type="text" name="q" value="<?= htmlspecialchars((string) ($find ?? '')) ?>" class="form-control form-control-sm font-mono" placeholder="e.g. partials/header or /\\bTODO\\b/i" required>
        </div>
        <div>
            <label class="text-xs text-dim mb-1 block">Type</label>
            <select name="type" class="form-control form-control-sm">
                <option value="">all</option>
                <?php foreach (['public','admin','email','install'] as $t): ?>
                    <option value="<?= $t ?>" <?= ($typeFilter ?? '') === $t ? 'selected' : '' ?>><?= $t ?></option>
                <?php endforeach; ?>
            </select>
        </div>
        <label class="inline-flex items-center gap-1 text-xs cursor-pointer rbs7-a58b070e">
            <input type="checkbox" name="regex" value="1" <?= !empty($useRegex) ? 'checked' : '' ?>> Regex
        </label>
        <label class="inline-flex items-center gap-1 text-xs cursor-pointer rbs7-a58b070e">
            <input type="checkbox" name="ci" value="1" <?= !empty($caseInsensitive) ? 'checked' : '' ?>> Case insensitive
        </label>
        <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-magnifying-glass mr-1"></i> Search</button>
    </div>
</form>

<?php if (!empty($error)): ?>
<div class="alert alert-danger mb-4"><i class="fas fa-circle-exclamation"></i> <?= htmlspecialchars((string) $error) ?></div>
<?php endif; ?>

<?php if (!empty($find)): ?>
<p class="text-xs text-dim mb-3">
    <strong><?= (int) count($matches ?? []) ?></strong> templates · <strong><?= (int) ($total_occurrences ?? 0) ?></strong> occurrences · scanned <?= (int) ($scanned ?? 0) ?>
</p>
<?php endif; ?>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <?php if (empty($matches ?? [])): ?>
        <div class="py-8 text-center text-dim text-sm">
            <?php if (empty($find)): ?>
                <i class="fas fa-magnifying-glass text-2xl mb-2 block"></i>
                Enter a pattern to search across all templates in all styles.
            <?php else: ?>
                <i class="fas fa-circle-info text-2xl mb-2 block"></i>
                No matches.
            <?php endif; ?>
        </div>
    <?php else: ?>
        <table class="w-full text-sm">
            <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
                <tr>
                    <th class="text-left py-2 px-3">Template</th>
                    <th class="text-left py-2 px-3">Style</th>
                    <th class="text-left py-2 px-3">Type</th>
                    <th class="text-right py-2 px-3">Hits</th>
                    <th class="text-right py-2 px-3">Line</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($matches as $m): ?>
                    <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]">
                        <td class="py-2 px-3">
                            <a href="/admin/styles/templates/<?= $m['template_id'] ?>/edit" class="font-mono text-xs hover:underline rbs7-6fb3ea64">
                                <?= htmlspecialchars($m['title']) ?>
                            </a>
                        </td>
                        <td class="py-2 px-3 text-xs">
                            <a href="/admin/styles/<?= $m['style_id'] ?>/templates" class="hover:underline">
                                <?= htmlspecialchars($m['style_title']) ?>
                            </a>
                            <span class="text-dim">#<?= $m['style_id'] ?></span>
                        </td>
                        <td class="py-2 px-3">
                            <span class="badge text-[0.6rem] rbs7-a375076a"><?= htmlspecialchars($m['type']) ?></span>
                        </td>
                        <td class="py-2 px-3 text-right font-mono text-xs"><?= $m['count'] ?></td>
                        <td class="py-2 px-3 text-right font-mono text-xs text-dim">L<?= $m['first_line'] ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php endif; ?>
</div>
