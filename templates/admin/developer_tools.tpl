<rax:extends template="admin/layout" />

<rax:php>
    $adminPage = 'developer-tools';
    $hooks = $hooks ?? [];
    $macros = $macros ?? [];
    $activeTab = $activeTab ?? 'hooks';
    $hookCount = $hookCount ?? count($hooks);
    $macroCount = $macroCount ?? count($macros);
</rax:php>

<div class="space-y-6">
    <!-- Header -->
    <div class="flex items-center justify-between">
        <div>
            <h1 class="text-2xl font-bold">
                <?= $p('admin_developer_tools') ?>
            </h1>
            <p class="text-sm text-[var(--muted-foreground)] mt-1">
                <?= $p('admin_developer_tools_desc') ?>
            </p>
        </div>
    </div>

    <!-- Tabs -->
    <div class="flex gap-2 border-b border-[var(--border)] pb-0">
        <a href="/admin/developer-tools/hooks"
            class="px-4 py-2 text-sm font-medium rounded-t-lg transition-colors <?= $activeTab === 'hooks' ? 'bg-[var(--surface)] text-[var(--foreground)] border border-b-0 border-[var(--border)]' : 'text-[var(--muted-foreground)] hover:text-[var(--foreground)]' ?>">
            <i class="fas fa-plug mr-1"></i>
            <?= $p('admin_hooks') ?> (<?= $hookCount ?>)
        </a>
        <a href="/admin/developer-tools/macros"
            class="px-4 py-2 text-sm font-medium rounded-t-lg transition-colors <?= $activeTab === 'macros' ? 'bg-[var(--surface)] text-[var(--foreground)] border border-b-0 border-[var(--border)]' : 'text-[var(--muted-foreground)] hover:text-[var(--foreground)]' ?>">
            <i class="fas fa-puzzle-piece mr-1"></i>
            <?= $p('admin_macros') ?> (<?= $macroCount ?>)
        </a>
    </div>

    <rax:if is="$activeTab === 'hooks'">
        <!-- Hook Registry -->
        <div class="rounded-xl border border-[var(--border)] bg-[var(--surface)] overflow-hidden">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--border)] bg-[var(--muted)]/30">
                        <th class="text-left px-4 py-3 font-semibold">
                            <?= $p('admin_hook_name') ?>
                        </th>
                        <th class="text-left px-4 py-3 font-semibold">
                            <?= $p('admin_hook_category') ?>
                        </th>
                        <th class="text-left px-4 py-3 font-semibold">
                            <?= $p('admin_hook_template') ?>
                        </th>
                        <th class="text-left px-4 py-3 font-semibold">
                            <?= $p('admin_hook_line') ?>
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <rax:foreach loop="$hooks as $hook">
                        <tr class="border-b border-[var(--border)] last:border-b-0 hover:bg-[var(--muted)]/20 transition-colors">
                            <td class="px-4 py-3">
                                <code class="text-xs px-2 py-1 rounded bg-[var(--muted)] font-mono"><?= htmlspecialchars($hook['name']) ?></code>
                            </td>
                            <td class="px-4 py-3">
                                <span class="text-xs px-2 py-0.5 rounded-full bg-[var(--primary)]/10 text-[var(--primary)]">
                                    <?= htmlspecialchars($hook['category']) ?>
                                </span>
                            </td>
                            <td class="px-4 py-3 font-mono text-xs text-[var(--muted-foreground)]">
                                <?= htmlspecialchars($hook['template']) ?>
                            </td>
                            <td class="px-4 py-3 text-[var(--muted-foreground)]">
                                <?= $hook['line'] ?>
                            </td>
                        </tr>
                    </rax:foreach>
                </tbody>
            </table>
        </div>
    </rax:if>

    <rax:if is="$activeTab === 'macros'">
        <!-- Macro Browser -->
        <div class="rounded-xl border border-[var(--border)] bg-[var(--surface)] overflow-hidden">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--border)] bg-[var(--muted)]/30">
                        <th class="text-left px-4 py-3 font-semibold">
                            <?= $p('admin_macro_name') ?>
                        </th>
                        <th class="text-left px-4 py-3 font-semibold">
                            <?= $p('admin_macro_template') ?>
                        </th>
                        <th class="text-left px-4 py-3 font-semibold">
                            <?= $p('admin_macro_line') ?>
                        </th>
                        <th class="text-left px-4 py-3 font-semibold">
                            <?= $p('admin_macro_arguments') ?>
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <rax:foreach loop="$macros as $macro">
                        <tr class="border-b border-[var(--border)] last:border-b-0 hover:bg-[var(--muted)]/20 transition-colors">
                            <td class="px-4 py-3">
                                <code class="text-xs px-2 py-1 rounded bg-[var(--muted)] font-mono"><?= htmlspecialchars($macro['name']) ?></code>
                            </td>
                            <td class="px-4 py-3 font-mono text-xs text-[var(--muted-foreground)]">
                                <?= htmlspecialchars($macro['template']) ?>
                            </td>
                            <td class="px-4 py-3 text-[var(--muted-foreground)]">
                                <?= $macro['line'] ?>
                            </td>
                            <td class="px-4 py-3">
                                <rax:if is="!empty($macro['arguments'])">
                                    <?php foreach ($macro['arguments'] as $argKey => $argVal): ?>
                                        <span class="inline-block text-xs px-1.5 py-0.5 rounded bg-[var(--muted)] mr-1 mb-1 font-mono">
                                            <?= htmlspecialchars($argKey) ?>
                                        </span>
                                    <?php endforeach; ?>
                                </rax:if>
                                <rax:if is="empty($macro['arguments'])">
                                    <span class="text-xs text-[var(--muted-foreground)]">—</span>
                                </rax:if>
                            </td>
                        </tr>
                    </rax:foreach>
                </tbody>
            </table>
        </div>
    </rax:if>

    <!-- Usage Info -->
    <div class="rounded-xl border border-[var(--border)] bg-[var(--muted)]/20 p-4">
        <h3 class="text-sm font-semibold mb-2"><i class="fas fa-info-circle mr-1 text-[var(--primary)]"></i>
            <?= $p('admin_developer_usage_title') ?>
        </h3>
        <rax:if is="$activeTab === 'hooks'">
            <div class="text-xs text-[var(--muted-foreground)] space-y-1">
                <p><?= $p('admin_hook_usage_1') ?></p>
                <code class="block bg-[var(--surface)] p-2 rounded mt-1 font-mono">&lt;rax:hook name="hook_name"&gt;...content...&lt;/rax:hook&gt;</code>
            </div>
        </rax:if>
        <rax:if is="$activeTab === 'macros'">
            <div class="text-xs text-[var(--muted-foreground)] space-y-1">
                <p><?= $p('admin_macro_usage_1') ?></p>
                <code class="block bg-[var(--surface)] p-2 rounded mt-1 font-mono">&lt;rax:call macro="macro_name" arg1="value" /&gt;</code>
            </div>
        </rax:if>
    </div>
</div>