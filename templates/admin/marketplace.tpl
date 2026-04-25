<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_marketplace_title'); $adminPage = 'marketplace'; </rax:php>

<div class="flex flex-col gap-6">
    <!-- Breadcrumbs -->
    <nav class="text-xs text-dim">
        <a href="/admin/"
            class="hover:text-[var(--color-text)] transition-colors"><?= $p('admin_breadcrumb_dashboard') ?></a>
        <span class="mx-1">/</span>
        <span class="text-[var(--color-text)]"><?= $p('admin_breadcrumb_marketplace') ?></span>
    </nav>

    <div class="flex items-center justify-between">
        <div>
            <h2 class="text-lg font-bold"><?= $p('admin_marketplace_title') ?></h2>
            <p class="text-xs text-dim mt-0.5"><?= $p('admin_marketplace_browse') ?></p>
        </div>
        <rax:if is="isset($summary)">
            <div class="flex items-center gap-4 text-xs text-dim">
                <span><i class="fas fa-cube mr-1"></i> <?= (int) ($summary['installed_addons'] ?? 0) ?>
                    <?= $p('admin_marketplace_addons') ?></span>
                <span><i class="fas fa-ticket mr-1"></i> <?= (int) ($summary['entitlements'] ?? 0) ?>
                    <?= $p('admin_license_entitlements') ?></span>
                <rax:if is="($summary['updates_available'] ?? 0) > 0">
                    <span class="text-[var(--color-primary-400)]"><i class="fas fa-arrow-up mr-1"></i>
                        <?= (int) $summary['updates_available'] ?>
                        <?= $p('admin_marketplace_update_available') ?></span>
                </rax:if>
            </div>
        </rax:if>
    </div>

    <!-- Degraded State -->
    <rax:if is="isset($degraded) && $degraded">
        <div class="p-6 rounded-xl border border-[var(--color-danger)]/30 bg-[var(--color-danger)]/5 text-center">
            <i class="fas fa-shield-halved text-3xl text-[var(--color-danger)] mb-3"></i>
            <p class="text-sm font-medium text-[var(--color-danger)]"><?= $p('admin_license_degraded') ?></p>
            <p class="text-xs text-dim mt-1"><?= $p('admin_license_degraded_desc') ?></p>
            <a href="/admin/license" class="btn btn-sm btn-outline mt-3"><?= $p('admin_license_revalidate') ?></a>
        </div>
    </rax:if>

    <!-- Unavailable -->
    <rax:if is="isset($unavailable) && $unavailable">
        <div class="p-6 rounded-xl border border-[var(--color-warning)]/30 bg-[var(--color-warning)]/5 text-center">
            <i class="fas fa-wifi text-3xl text-[var(--color-warning)] mb-3"></i>
            <p class="text-sm font-medium"><?= $p('admin_marketplace_unavailable') ?></p>
        </div>
    </rax:if>

    <rax:if is="!isset($degraded) && !isset($unavailable)">
        <!-- Tab Navigation -->
        <div class="flex items-center gap-1 border-b border-[var(--color-border-dark)] pb-0">
            <a href="/admin/marketplace?tab=browse"
                class="px-4 py-2.5 text-xs font-medium border-b-2 transition-colors <?= ($tab ?? 'browse') === 'browse' ? 'border-[var(--color-primary-500)] text-[var(--color-primary-400)]' : 'border-transparent text-dim hover:text-[var(--color-text)]' ?>">
                <i class="fas fa-compass mr-1"></i> <?= $p('admin_marketplace_tab_browse') ?>
            </a>
            <a href="/admin/marketplace?tab=owned"
                class="px-4 py-2.5 text-xs font-medium border-b-2 transition-colors <?= ($tab ?? '') === 'owned' ? 'border-[var(--color-primary-500)] text-[var(--color-primary-400)]' : 'border-transparent text-dim hover:text-[var(--color-text)]' ?>">
                <i class="fas fa-bag-shopping mr-1"></i> <?= $p('admin_marketplace_tab_owned') ?>
            </a>
            <a href="/admin/marketplace?tab=updates"
                class="px-4 py-2.5 text-xs font-medium border-b-2 transition-colors <?= ($tab ?? '') === 'updates' ? 'border-[var(--color-primary-500)] text-[var(--color-primary-400)]' : 'border-transparent text-dim hover:text-[var(--color-text)]' ?>">
                <i class="fas fa-arrow-up mr-1"></i> <?= $p('admin_marketplace_tab_updates') ?>
                <rax:if is="($summary['updates_available'] ?? 0) > 0">
                    <span
                        class="ml-1 px-1.5 py-0.5 text-[0.5rem] leading-none font-bold rounded-full bg-[var(--color-primary-500)] text-white">
                        <?= (int) $summary['updates_available'] ?>
                    </span>
                </rax:if>
            </a>
        </div>

        <div class="flex flex-col sm:flex-row items-start sm:items-center gap-3">
            <form method="GET" action="/admin/marketplace" class="flex-1 flex items-center gap-2 w-full">
                <div class="relative flex-1">
                    <i class="fas fa-search absolute left-3 top-1/2 -translate-y-1/2 text-xs text-dim"></i>
                    <input type="text" name="q" value="<?= $e($filters['q'] ?? '') ?>"
                        placeholder="<?= $p('admin_marketplace_search') ?>" class="form-control text-sm pl-8 w-full">
                </div>
                <rax:if is="isset($filters['type']) && $filters['type']">
                    <input type="hidden" name="type" value="<?= $e($filters['type'] ?? '') ?>">
                </rax:if>
                <select name="sort" onchange="this.form.submit()" class="form-control text-xs w-auto">
                    <option value="popular" <?= ($filters['sort'] ?? '') === 'popular' ? 'selected' : '' ?>>
                        <?= $p('admin_marketplace_sort_popular') ?>
                    </option>
                    <option value="newest" <?= ($filters['sort'] ?? '') === 'newest' ? 'selected' : '' ?>>
                        <?= $p('admin_marketplace_sort_newest') ?>
                    </option>
                    <option value="rating" <?= ($filters['sort'] ?? '') === 'rating' ? 'selected' : '' ?>>
                        <?= $p('admin_marketplace_sort_rating') ?>
                    </option>
                    <option value="price_low" <?= ($filters['sort'] ?? '') === 'price_low' ? 'selected' : '' ?>>
                        <?= $p('admin_marketplace_sort_price_low') ?>
                    </option>
                    <option value="price_high" <?= ($filters['sort'] ?? '') === 'price_high' ? 'selected' : '' ?>>
                        <?= $p('admin_marketplace_sort_price_high') ?>
                    </option>
                </select>
            </form>
            <!-- Type Tabs -->
            <div class="flex items-center gap-1">
                <a href="/admin/marketplace"
                    class="px-3 py-1.5 text-xs rounded-lg <?= empty($filters['type'] ?? '') ? 'bg-[var(--color-primary-500)] text-white' : 'bg-[var(--color-dark-surface)] text-dim hover:text-[var(--color-text)]' ?> transition-colors">
                    <?= $p('admin_marketplace_all') ?>
                </a>
                <a href="/admin/marketplace?type=addon"
                    class="px-3 py-1.5 text-xs rounded-lg <?= ($filters['type'] ?? '') === 'addon' ? 'bg-[var(--color-primary-500)] text-white' : 'bg-[var(--color-dark-surface)] text-dim hover:text-[var(--color-text)]' ?> transition-colors">
                    <?= $p('admin_marketplace_addons') ?>
                </a>
                <a href="/admin/marketplace?type=theme"
                    class="px-3 py-1.5 text-xs rounded-lg <?= ($filters['type'] ?? '') === 'theme' ? 'bg-[var(--color-primary-500)] text-white' : 'bg-[var(--color-dark-surface)] text-dim hover:text-[var(--color-text)]' ?> transition-colors">
                    <?= $p('admin_marketplace_themes') ?>
                </a>
            </div>
        </div>

        <!-- Product Grid -->
        <rax:if is="!empty($items)">
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                <rax:foreach loop="($items ?? []) as $item">
                    <a href="/admin/marketplace/<?= (int) ($item['id'] ?? 0) ?>"
                        class="card hover:border-[var(--color-primary-500)]/40 transition-all hover:-translate-y-0.5 hover:shadow-lg group">
                        <!-- Thumbnail -->
                        <rax:if is="!empty($item['thumbnail_url'])">
                            <div class="h-36 overflow-hidden rounded-t-xl bg-[var(--color-dark-hover)]">
                                <img src="<?= $e($item['thumbnail_url'] ?? '') ?>" alt=""
                                    class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300">
                            </div>
                        </rax:if>

                        <div class="p-4">
                            <!-- Header -->
                            <div class="flex items-start justify-between gap-2 mb-2">
                                <div class="min-w-0">
                                    <h3 class="text-sm font-bold truncate"><?= $e($item['title'] ?? '') ?></h3>
                                    <p class="text-[0.65rem] text-dim"><?= $e($item['vendor'] ?? '') ?></p>
                                </div>
                                <!-- State Badges -->
                                <div class="flex flex-col items-end gap-1 shrink-0">
                                    <rax:if is="($item['is_installed'] ?? false)">
                                        <span
                                            class="px-1.5 py-0.5 text-[0.55rem] font-medium rounded-full bg-[var(--color-success)]/15 text-[var(--color-success)]">
                                            <i class="fas fa-check mr-0.5"></i><?= $p('admin_marketplace_installed') ?>
                                        </span>
                                    </rax:if>
                                    <rax:if is="($item['update_available'] ?? false)">
                                        <span
                                            class="px-1.5 py-0.5 text-[0.55rem] font-medium rounded-full bg-[var(--color-primary-500)]/15 text-[var(--color-primary-400)]">
                                            <i
                                                class="fas fa-arrow-up mr-0.5"></i><?= $p('admin_marketplace_update_available') ?>
                                        </span>
                                    </rax:if>
                                    <rax:if is="!($item['is_compatible'] ?? true)">
                                        <span
                                            class="px-1.5 py-0.5 text-[0.55rem] font-medium rounded-full bg-[var(--color-danger)]/15 text-[var(--color-danger)]"
                                            title="<?= $e($item['incompatibility_reason'] ?? '') ?>">
                                            <i class="fas fa-exclamation-triangle mr-0.5"></i>
                                        </span>
                                    </rax:if>
                                </div>
                            </div>

                            <!-- Type badge -->
                            <span
                                class="inline-block px-1.5 py-0.5 text-[0.55rem] rounded-full bg-[var(--color-dark-hover)] text-dim mb-2">
                                <?= ($item['type'] ?? '') === 'theme' ? $p('admin_marketplace_themes') : $p('admin_marketplace_addons') ?>
                            </span>

                            <!-- Stats row -->
                            <div class="flex items-center gap-3 text-[0.6rem] text-dim mt-auto">
                                <span><i class="fas fa-star text-[var(--color-warning)] mr-0.5"></i>
                                    <?= number_format($item['avg_rating'] ?? 0, 1) ?></span>
                                <span><i class="fas fa-download mr-0.5"></i>
                                    <?= number_format($item['install_count'] ?? 0) ?></span>
                                <span
                                    class="ml-auto font-semibold <?= ($item['is_free'] ?? false) ? 'text-[var(--color-success)]' : 'text-[var(--color-text)]' ?>">
                                    <?= $e($item['price_formatted'] ?? 'Free') ?>
                                </span>
                            </div>
                        </div>
                    </a>
                </rax:foreach>
            </div>

            <!-- Pagination -->
            <rax:if is="isset($pagination) && ($pagination['total_pages'] ?? 1) > 1">
                <div class="flex items-center justify-center gap-2 mt-4">
                    <?php
                    $currentPage = (int) ($pagination['page'] ?? 1);
                    $totalPages = (int) ($pagination['total_pages'] ?? 1);
                    $baseUrl = '/admin/marketplace?sort=' . urlencode($filters['sort'] ?? 'popular');
                    if (!empty($filters['type']))
                        $baseUrl .= '&type=' . urlencode($filters['type']);
                    if (!empty($filters['q']))
                        $baseUrl .= '&q=' . urlencode($filters['q']);
                    ?>
                    <rax:if is="$currentPage > 1">
                        <a href="<?= $baseUrl ?>&page=<?= $currentPage - 1 ?>" class="btn btn-sm btn-ghost"><i
                                class="fas fa-chevron-left text-xs"></i></a>
                    </rax:if>
                    <?php for ($pg = max(1, $currentPage - 2); $pg <= min($totalPages, $currentPage + 2); $pg++): ?>
                        <a href="<?= $baseUrl ?>&page=<?= $pg ?>"
                            class="px-2.5 py-1 text-xs rounded-lg <?= $pg === $currentPage ? 'bg-[var(--color-primary-500)] text-white' : 'bg-[var(--color-dark-surface)] text-dim hover:text-[var(--color-text)]' ?>">
                            <?= $pg ?>
                        </a>
                    <?php endfor; ?>
                    <rax:if is="$currentPage < $totalPages">
                        <a href="<?= $baseUrl ?>&page=<?= $currentPage + 1 ?>" class="btn btn-sm btn-ghost"><i
                                class="fas fa-chevron-right text-xs"></i></a>
                    </rax:if>
                </div>
            </rax:if>
        </rax:if>

        <rax:if is="empty($items)">
            <div
                class="p-8 text-center rounded-xl border border-[var(--color-border-dark)] bg-[var(--color-dark-surface)]">
                <i class="fas fa-store text-3xl text-dim mb-3"></i>
                <p class="text-sm text-dim"><?= $p('admin_marketplace_no_results') ?></p>
            </div>
        </rax:if>
    </rax:if>
</div>