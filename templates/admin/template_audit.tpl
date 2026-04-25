<rax:extends template="admin/layout" />

<rax:php>
    $styleId = (int) ($style['id'] ?? 0);
    $pageTitle = ($p('admin.tmpl_audit_title') ?? 'Template audit log') . ' — ' . htmlspecialchars($style['title'] ?? '');
    $adminPage = 'styles';

    $actionIcons = [
        'create'         => ['fa-plus', '#22c55e'],
        'update'         => ['fa-pen', 'var(--color-primary-400)'],
        'delete'         => ['fa-trash', '#ef4444'],
        'revert'         => ['fa-rotate-left', '#fbbf24'],
        'revert_to_core' => ['fa-arrow-up-right-dots', '#fbbf24'],
        'duplicate'      => ['fa-copy', '#6366f1'],
        'import'         => ['fa-file-import', '#0ea5e9'],
        'import_json'    => ['fa-file-code', '#0ea5e9'],
        'bulk_replace'   => ['fa-right-left', '#ec4899'],
    ];
</rax:php>

<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-clipboard-list mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_audit_title') ?? 'Template audit log' ?>
    </h2>
    <div class="flex flex-wrap gap-2">
        <form action="/admin/styles/<?= $styleId ?>/templates/audit" method="GET" class="flex gap-1">
            <select name="action" class="form-control form-control-sm w-40">
                <option value=""><?= $p('admin.tmpl_audit_all_actions') ?? 'All actions' ?></option>
                <?php foreach ($distinctActions as $act): ?>
                <option value="<?= htmlspecialchars($act) ?>" <?= ($actionFilter ?? '') === $act ? 'selected' : '' ?>>
                    <?= htmlspecialchars($act) ?>
                </option>
                <?php endforeach; ?>
            </select>
            <select name="limit" class="form-control form-control-sm w-20">
                <?php foreach ([50, 100, 200] as $lim): ?>
                <option value="<?= $lim ?>" <?= ($limit ?? 50) === $lim ? 'selected' : '' ?>><?= $lim ?></option>
                <?php endforeach; ?>
            </select>
            <button type="submit" class="btn btn-sm btn-ghost"><i class="fas fa-filter"></i></button>
        </form>
        <a href="/admin/styles/<?= $styleId ?>/templates" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i>
            <?= $p('admin_back') ?? 'Back' ?>
        </a>
    </div>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <?php if (empty($rows)): ?>
        <div class="py-10 text-center text-sm text-dim">
            <i class="fas fa-clipboard text-2xl mb-2 block"></i>
            <?= $p('admin.tmpl_audit_empty') ?? 'No template audit entries yet.' ?>
        </div>
    <?php else: ?>
        <table class="w-full text-sm">
            <thead class="bg-[rgba(255,87,34,0.04)] text-xs text-dim uppercase">
                <tr>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_audit_when') ?? 'When' ?></th>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_audit_action') ?? 'Action' ?></th>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_audit_user') ?? 'User' ?></th>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_audit_template') ?? 'Template' ?></th>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_audit_ip') ?? 'IP' ?></th>
                    <th class="text-left py-2 px-3"><?= $p('admin.tmpl_audit_data') ?? 'Details' ?></th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($rows as $r): ?>
                    <?php
                        $action = (string) ($r['action'] ?? '');
                        [$icon, $color] = $actionIcons[$action] ?? ['fa-circle', '#94a3b8'];
                        $tmplTitle = (string) ($r['template_title'] ?? '');
                        $tmplType = (string) ($r['template_type'] ?? '');
                        $data = [];
                        if (!empty($r['data'])) {
                            $d = json_decode((string) $r['data'], true);
                            if (is_array($d)) $data = $d;
                        }
                    ?>
                    <tr class="border-t border-[var(--color-border-dark)] hover:bg-[rgba(255,87,34,0.02)]">
                        <td class="py-2 px-3 font-mono text-xs whitespace-nowrap"><?= htmlspecialchars((string) $r['created_at']) ?></td>
                        <td class="py-2 px-3">
                            <span class="inline-flex items-center gap-1.5">
                                <i class="fas <?= $icon ?> text-xs" style="color:<?= $color ?>;"></i>
                                <code class="text-xs"><?= htmlspecialchars($action) ?></code>
                            </span>
                        </td>
                        <td class="py-2 px-3">
                            <?php if (!empty($r['username'])): ?>
                                <span class="font-medium"><?= htmlspecialchars((string) $r['username']) ?></span>
                                <span class="text-[0.65rem] text-dim">#<?= (int) $r['user_id'] ?></span>
                            <?php else: ?>
                                <span class="text-dim">#<?= (int) $r['user_id'] ?></span>
                            <?php endif; ?>
                        </td>
                        <td class="py-2 px-3">
                            <?php if ($tmplTitle !== ''): ?>
                                <a href="/admin/styles/templates/<?= (int) $r['content_id'] ?>/edit" class="font-mono text-xs hover:underline rbs7-6fb3ea64">
                                    <?= htmlspecialchars($tmplTitle) ?>
                                </a>
                                <?php if ($tmplType): ?>
                                    <span class="badge text-[0.55rem] rbs7-a375076a"><?= htmlspecialchars($tmplType) ?></span>
                                <?php endif; ?>
                            <?php else: ?>
                                <span class="text-dim text-xs">#<?= (int) $r['content_id'] ?> <em>(deleted)</em></span>
                            <?php endif; ?>
                        </td>
                        <td class="py-2 px-3 font-mono text-[0.65rem] text-dim"><?= htmlspecialchars((string) ($r['ip_address'] ?? '')) ?></td>
                        <td class="py-2 px-3 text-xs">
                            <?php foreach ($data as $k => $v): if ($k === 'style_id') continue; ?>
                                <span class="inline-block mr-2 text-[0.7rem]"><code class="text-dim"><?= htmlspecialchars((string) $k) ?></code>=<?= htmlspecialchars(is_scalar($v) ? (string) $v : json_encode($v)) ?></span>
                            <?php endforeach; ?>
                        </td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php endif; ?>
</div>

<p class="text-xs text-dim mt-3">
    <?= $p('admin.tmpl_audit_showing') ?? 'Showing latest' ?> <?= count($rows) ?> <?= $p('admin.tmpl_audit_entries') ?? 'entries' ?> ·
    <?= $p('admin.tmpl_audit_note') ?? 'Data sourced from moderator_log — permanent record.' ?>
</p>
