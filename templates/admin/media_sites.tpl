<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_media_site_title'); $adminPage = 'media-sites'; </rax:php>

<?php
$totalSites = count($sites ?? []);
$activeSites = 0;
$inactiveSites = 0;
foreach ($sites ?? [] as $_s) {
    if ($_s->isActive)
        $activeSites++;
    else
        $inactiveSites++;
}

// Site icon map
$siteIcons = [
    'youtube' => 'fa-youtube',
    'vimeo' => 'fa-vimeo-v',
    'dailymotion' => 'fa-d',
    'twitch' => 'fa-twitch',
    'kick' => 'fa-k',
    'rumble' => 'fa-r',
    'twitter' => 'fa-x-twitter',
    'instagram' => 'fa-instagram',
    'tiktok' => 'fa-tiktok',
    'reddit' => 'fa-reddit',
    'facebook' => 'fa-facebook',
    'spotify' => 'fa-spotify',
    'soundcloud' => 'fa-soundcloud',
    'applemusic' => 'fa-apple',
    'imgur' => 'fa-image',
    'giphy' => 'fa-images',
    'gist' => 'fa-github',
    'codepen' => 'fa-codepen',
    'codesandbox' => 'fa-cube',
    'steam' => 'fa-steam',
    'streamable' => 'fa-play-circle',
    'pinterest' => 'fa-pinterest',
    'ted' => 'fa-t',
];
?>

<rax:if is="isset($_GET['saved'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_media_site_saved') ?>
    </div>
</rax:if>
<rax:if is="isset($_GET['deleted'])">
    <div class="alert alert-success mb-4"><i class="fas fa-check-circle"></i>
        <?= $p('admin_media_site_deleted') ?>
    </div>
</rax:if>
<rax:if is="isset($_GET['error'])">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i>
        <?= htmlspecialchars($_GET['error']) ?>
    </div>
</rax:if>

<!-- Stats Cards -->
<div class="grid grid-cols-3 gap-3 mb-5">
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-indigo-500/15 flex items-center justify-center">
                <i class="fas fa-film text-indigo-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $totalSites ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_media_site_total') ?></div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-green-500/15 flex items-center justify-center">
                <i class="fas fa-circle-check text-green-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $activeSites ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider"><?= $p('admin_media_site_active_count') ?>
                </div>
            </div>
        </div>
    </div>
    <div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-4">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 rounded-lg bg-red-500/15 flex items-center justify-center">
                <i class="fas fa-circle-xmark text-red-400 text-sm"></i>
            </div>
            <div>
                <div class="text-xl font-bold text-white"><?= $inactiveSites ?></div>
                <div class="text-[0.6rem] text-dim uppercase tracking-wider">
                    <?= $p('admin_media_site_inactive_count') ?>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3 mb-4">
    <p class="text-xs text-dim">
        <?= $p('admin_media_site_subtitle') ?>
    </p>
    <a href="/admin/media-sites/create" class="btn btn-sm btn-primary"><i class="fas fa-plus mr-1"></i>
        <?= $p('admin_media_site_add') ?>
    </a>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">

    <div
        class="hidden sm:grid grid-cols-[1fr_1fr_80px_100px] gap-2 px-4 py-2 text-xs font-medium text-dim border-b border-[var(--color-border-dark)] bg-[rgba(99,102,241,0.04)]">
        <span>
            <?= $p('admin_media_site_col_id') ?>
        </span>
        <span>
            <?= $p('admin_media_site_col_title') ?>
        </span>
        <span class="text-center">
            <?= $p('admin_bbcode_col_status') ?>
        </span>
        <span class="text-right">
            <?= $p('admin_bbcode_col_actions') ?>
        </span>
    </div>

    <rax:if is="isset($sites) && count($sites) > 0">
        <?php foreach ($sites as $site): ?>
            <div
                class="grid grid-cols-1 sm:grid-cols-[1fr_1fr_80px_100px] gap-2 px-4 py-2.5 border-b border-[var(--color-border-dark)] hover:bg-[rgba(99,102,241,0.04)] transition-colors items-center">
                <div class="flex items-center gap-2">
                    <?php
                    $iconClass = $siteIcons[strtolower($site->siteId)] ?? null;
                    if ($iconClass): ?>
                        <i class="fab <?= $iconClass ?> text-sm text-[var(--color-primary-400)]"></i>
                    <?php else: ?>
                        <i class="fas fa-film text-xs text-dim"></i>
                    <?php endif; ?>
                    <span class="text-sm font-semibold">
                        <?= htmlspecialchars($site->siteId) ?>
                    </span>
                </div>
                <span class="text-sm text-dim">
                    <?= htmlspecialchars($site->siteTitle) ?>
                </span>
                <span class="text-center">
                    <form method="POST" action="/admin/media-sites/<?= htmlspecialchars($site->siteId) ?>/toggle"
                        class="inline">
                        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                        <input type="hidden" name="active" value="<?= $site->isActive ? '0' : '1' ?>">
                        <button type="submit" class="text-xs cursor-pointer">
                            <?php if ($site->isActive): ?>
                                <span class="badge badge-success text-[0.5rem]">
                                    <?= $p('admin_active') ?>
                                </span>
                            <?php else: ?>
                                <span class="badge badge-error text-[0.5rem]">
                                    <?= $p('admin_inactive') ?>
                                </span>
                            <?php endif; ?>
                        </button>
                    </form>
                </span>
                <div class="flex items-center gap-1 justify-end">
                    <a href="/admin/media-sites/<?= htmlspecialchars($site->siteId) ?>/edit"
                        class="btn btn-icon btn-ghost btn-sm" title="<?= $p('admin_edit') ?>">
                        <i class="fas fa-pen text-xs"></i></a>
                    <form method="POST" action="/admin/media-sites/<?= htmlspecialchars($site->siteId) ?>/delete"
                        class="inline" data-confirm="<?= htmlspecialchars($p('admin_media_site_delete_confirm')) ?>"
                        onsubmit="event.preventDefault();raxConfirm(this.dataset.confirm).then(function(ok){if(ok)this.submit()}.bind(this))">
                        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                        <button type="submit" class="btn btn-icon btn-ghost btn-sm text-[var(--color-danger)]"
                            title="<?= $p('admin_delete') ?>">
                            <i class="fas fa-trash text-xs"></i></button>
                    </form>
                </div>
            </div>
        <?php endforeach; ?>
        <rax:else />
        <div class="py-8 text-center text-sm text-dim">
            <i class="fas fa-film text-2xl mb-2 block"></i>
            <?= $p('admin_media_site_none') ?>
        </div>
    </rax:if>
</div>