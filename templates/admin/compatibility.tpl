<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_compatibility_title'); $adminPage = 'compatibility'; </rax:php>

<div class="flex flex-col gap-6">
    <!-- Breadcrumbs -->
    <nav class="text-xs text-dim">
        <a href="/admin/" class="hover:text-[var(--color-text)] transition-colors">
            <?= $p('admin_breadcrumb_dashboard') ?>
        </a>
        <span class="mx-1">/</span>
        <span class="text-[var(--color-text)]">
            <?= $p('admin_compatibility_title') ?>
        </span>
    </nav>

    <h2 class="text-lg font-bold">
        <?= $p('admin_compatibility_title') ?>
    </h2>

    <rax:if is="!empty($addons)">
        <div class="card">
            <div class="card-body p-0">
                <table class="w-full text-xs">
                    <thead>
                        <tr class="text-left text-dim border-b border-[var(--color-border-dark)]">
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_compatibility_addon') ?>
                            </th>
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_downloads_version') ?>
                            </th>
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_compatibility_min_version') ?>
                            </th>
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_compatibility_max_version') ?>
                            </th>
                            <th class="px-4 py-3 font-medium">
                                <?= $p('admin_compatibility_status') ?>
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <rax:foreach loop="($addons ?? []) as $addon">
                            <tr
                                class="border-b border-[var(--color-border-dark)] last:border-0 hover:bg-[var(--color-dark-hover)] transition-colors">
                                <td class="px-4 py-3 font-medium">
                                    <?= $e($addon['title'] ?? $addon['addon_id'] ?? '') ?>
                                </td>
                                <td class="px-4 py-3 font-mono">
                                    <?= $e($addon['version'] ?? '') ?>
                                </td>
                                <td class="px-4 py-3 font-mono text-dim">
                                    <?= $e($addon['min_version'] ?? '-') ?>
                                </td>
                                <td class="px-4 py-3 font-mono text-dim">
                                    <?= $e($addon['max_version'] ?? '-') ?>
                                </td>
                                <td class="px-4 py-3">
                                    <rax:if is="($addon['compatible'] ?? true)">
                                        <span
                                            class="px-1.5 py-0.5 rounded-full text-[0.55rem] font-medium bg-[var(--color-success)]/15 text-[var(--color-success)]">
                                            <i class="fas fa-check mr-0.5"></i> OK
                                        </span>
                                    </rax:if>
                                    <rax:if is="!($addon['compatible'] ?? true)">
                                        <span
                                            class="px-1.5 py-0.5 rounded-full text-[0.55rem] font-medium bg-[var(--color-danger)]/15 text-[var(--color-danger)]">
                                            <i class="fas fa-times mr-0.5"></i>
                                            <?= $e($addon['incompatibility'] ?? '') ?>
                                        </span>
                                    </rax:if>
                                </td>
                            </tr>
                        </rax:foreach>
                    </tbody>
                </table>
            </div>
        </div>
    </rax:if>

    <rax:if is="empty($addons)">
        <div class="p-8 text-center rounded-xl border border-[var(--color-border-dark)] bg-[var(--color-dark-surface)]">
            <i class="fas fa-puzzle-piece text-3xl text-dim mb-3"></i>
            <p class="text-sm text-dim">
                <?= $p('admin_marketplace_no_results') ?>
            </p>
        </div>
    </rax:if>
</div>