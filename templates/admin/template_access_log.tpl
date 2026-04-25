<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.tmpl_access_log_title') ?? 'Template access log';
    $adminPage = 'styles';
</rax:php>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-user-clock mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_access_log_title') ?? 'Template access log' ?>
    </h2>
    <div class="flex gap-2">
        <form method="GET" class="flex gap-1 items-center">
            <input type="number" name="template_id" value="<?= (int) ($templateId ?? 0) ?>" placeholder="Filter by template_id" class="form-control form-control-sm rbs7-1dfda96a">
            <select name="limit" class="form-control form-control-sm">
                <?php foreach ([50, 100, 200, 500] as $l): ?>
                    <option value="<?= $l ?>" <?= ((int) ($limit ?? 100) === $l) ? 'selected' : '' ?>><?= $l ?></option>
                <?php endforeach; ?>
            </select>
            <button type="submit" class="btn btn-sm btn-ghost"><i class="fas fa-filter"></i></button>
        </form>
        <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> Back</a>
    </div>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <?php if (empty($rows)): ?>
        <div class="py-8 text-center text-sm text-dim">
            <i class="fas fa-clipboard text-2xl mb-2 block"></i>
            <?= $p('admin.tmpl_access_log_empty') ?? 'No edit-form access recorded yet.' ?>
        </div>
    <?php else: ?>
        <table class="w-full text-sm">
            <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
                <tr>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_access_log_when') ?? 'When' ?></th>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_access_log_user') ?? 'User' ?></th>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_access_log_template') ?? 'Template' ?></th>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_access_log_ip') ?? 'IP' ?></th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($rows as $r): ?>
                    <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]">
                        <td class="py-2 px-3 font-mono text-xs"><?= htmlspecialchars((string) $r['opened_at']) ?></td>
                        <td class="py-2 px-3">
                            <?= htmlspecialchars((string) ($r['username'] ?? '#' . $r['user_id'])) ?>
                        </td>
                        <td class="py-2 px-3">
                            <?php if (!empty($r['template_title'])): ?>
                                <a href="/admin/styles/templates/<?= (int) $r['template_id'] ?>/edit" class="font-mono text-xs hover:underline rbs7-6fb3ea64">
                                    <?= htmlspecialchars((string) $r['template_title']) ?>
                                </a>
                                <span class="text-[0.65rem] text-dim">style #<?= (int) $r['style_id'] ?></span>
                            <?php else: ?>
                                <span class="text-dim">#<?= (int) $r['template_id'] ?> <em>(deleted)</em></span>
                            <?php endif; ?>
                        </td>
                        <td class="py-2 px-3 font-mono text-[0.7rem] text-dim"><?= htmlspecialchars((string) ($r['ip_address'] ?? '')) ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php endif; ?>
</div>

<p class="text-xs text-dim mt-3">
    <i class="fas fa-info-circle"></i> Entries throttled to 1 per minute per user+template to avoid noise. Older than 90 days can be pruned manually.
</p>
