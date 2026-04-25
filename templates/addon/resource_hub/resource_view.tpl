<rax:extends template="layouts/main" />

<rax:php>
    $pageTitle = htmlspecialchars($resource['title'] ?? '', ENT_QUOTES, 'UTF-8');
    $resource = $resource ?? [];
    $versions = $versions ?? [];
    $currentVersion = $currentVersion ?? null;
    $ratings = $ratings ?? [];
    $ratingStats = $ratingStats ?? [5=>0,4=>0,3=>0,2=>0,1=>0];
    $description = $description ?? '';
    $canRate = $canRate ?? false;
    $canEdit = $canEdit ?? false;
    $canDownload = $canDownload ?? false;
    $userRating = $userRating ?? null;
    $userId = $userId ?? 0;
    $rCount = (int)($resource['rating_count'] ?? 0);
    $rAvg = round((float)($resource['rating_avg'] ?? 0), 1);
</rax:php>

<div class="rh-container">

    <!-- Breadcrumb -->
    <div class="rh-breadcrumb">
        <a href="/resources"><?= $p('resource_resources') ?></a>
        <i class="fas fa-chevron-right separator"></i>
        <?php if (!empty($resource['category_title'])): ?>
        <a href="/resources?category=<?= (int)$resource['category_id'] ?>"><?= htmlspecialchars($resource['category_title'], ENT_QUOTES, 'UTF-8') ?></a>
        <i class="fas fa-chevron-right separator"></i>
        <?php endif; ?>
        <span class="current"><?= htmlspecialchars($resource['title'] ?? '', ENT_QUOTES, 'UTF-8') ?></span>
    </div>

    <div class="rh-grid-content">

        <!-- Main Area -->
        <div>
            <!-- Header Card -->
            <div class="rh-card-padded rbs7-8e86974b">
                <div class="rh-view-header">
                    <div class="rh-resource-icon-lg">
                        <i class="fas fa-<?= ($resource['resource_type'] ?? 'download') === 'fileless' ? 'file-lines' : (($resource['resource_type'] ?? 'download') === 'external' ? 'link' : 'box-archive') ?>"></i>
                    </div>
                    <div class="rh-resource-info">
                        <h1 class="rh-view-title"><?= htmlspecialchars($resource['title'] ?? '', ENT_QUOTES, 'UTF-8') ?></h1>
                        <?php if (!empty($resource['tag_line'])): ?>
                        <p class="rh-view-tagline"><?= htmlspecialchars($resource['tag_line'], ENT_QUOTES, 'UTF-8') ?></p>
                        <?php endif; ?>
                        <div class="rh-view-meta">
                            <span>
                                <?php if (!empty($resource['avatar_url'])): ?>
                                <img src="<?= htmlspecialchars($resource['avatar_url'], ENT_QUOTES, 'UTF-8') ?>" alt="">
                                <?php endif; ?>
                                <?= htmlspecialchars($resource['username'] ?? '', ENT_QUOTES, 'UTF-8') ?>
                            </span>
                            <span><i class="fas fa-star rbs7-5f2f9a6a"></i> <?= $rAvg ?> (<?= $rCount ?>)</span>
                            <span><i class="fas fa-download rbs7-35dbeec8"></i> <?= number_format((int)($resource['download_count'] ?? 0)) ?></span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Tabs -->
            <div class="rh-tabs" id="rh-tabs">
                <a class="rh-tab active" data-tab="overview" onclick="rhSwitch('overview')"><?= $p('resource_overview') ?></a>
                <a class="rh-tab" data-tab="versions" onclick="rhSwitch('versions')"><?= $p('resource_version_history') ?> (<?= count($versions) ?>)</a>
                <a class="rh-tab" data-tab="reviews" onclick="rhSwitch('reviews')"><?= $p('resource_reviews') ?> (<?= $rCount ?>)</a>
            </div>

            <!-- Overview Tab -->
            <div class="rh-tab-content active" id="tab-overview">
                <div class="rh-card-padded">
                    <?php if (!empty($description)): ?>
                        <div class="rh-content-body">
                            <?= nl2br(htmlspecialchars($description, ENT_QUOTES, 'UTF-8')) ?>
                        </div>
                    <?php else: ?>
                        <p class="rh-content-empty"><?= $p('resource_no_description') ?></p>
                    <?php endif; ?>
                </div>
            </div>

            <!-- Versions Tab -->
            <div class="rh-tab-content" id="tab-versions">
                <?php if (empty($versions)): ?>
                <div class="rh-empty rbs7-cc6cdb35">
                    <p class="rh-empty-hint"><?= $p('resource_no_versions') ?></p>
                </div>
                <?php else: ?>
                <div class="rh-version-list">
                    <?php foreach ($versions as $ver): ?>
                    <?php $isCurrent = $currentVersion && (int)$ver['version_id'] === (int)$currentVersion['version_id']; ?>
                    <div class="rh-version-item <?= $isCurrent ? 'current' : '' ?>">
                        <div class="rh-version-badge">
                            <i class="fas fa-code-branch"></i>
                        </div>
                        <div class="rbs7-da5cd676">
                            <span class="rh-version-name"><?= htmlspecialchars($ver['version_string'], ENT_QUOTES, 'UTF-8') ?></span>
                            <?php if ($isCurrent): ?>
                            <span class="rh-version-tag"><?= $p('resource_current_version') ?></span>
                            <?php endif; ?>
                            <div class="rh-version-meta">
                                <?= date('M d, Y', (int)$ver['release_date']) ?> · <?= number_format((int)$ver['download_count']) ?> <?= $p('resource_downloads') ?>
                            </div>
                        </div>
                    </div>
                    <?php endforeach; ?>
                </div>
                <?php endif; ?>
            </div>

            <!-- Reviews Tab -->
            <div class="rh-tab-content" id="tab-reviews">
                <!-- Rating Stats -->
                <div class="rh-card-section rbs7-8e86974b">
                    <div class="rh-rating-overview">
                        <div class="rbs7-13076d95">
                            <div class="rh-rating-big"><?= $rAvg ?></div>
                            <div class="rh-stars">
                                <?php for ($s = 1; $s <= 5; $s++): ?>
                                <i class="fas fa-star <?= $s <= round($rAvg) ? 'filled' : '' ?>"></i>
                                <?php endfor; ?>
                            </div>
                            <div class="rh-stat-label rbs7-f005b881"><?= $rCount ?> <?= $p('resource_ratings') ?></div>
                        </div>
                        <div class="rbs7-da5cd676">
                            <?php for ($s = 5; $s >= 1; $s--): ?>
                            <?php $cnt = $ratingStats[$s] ?? 0; $pct = $rCount > 0 ? round($cnt / $rCount * 100) : 0; ?>
                            <div class="rh-rating-bar-row">
                                <span class="rh-rating-label"><?= $s ?></span>
                                <i class="fas fa-star rbs7-dd771470"></i>
                                <div class="rh-rating-bar-bg">
                                    <div class="rh-rating-bar-fill" style="width:<?= $pct ?>%;"></div>
                                </div>
                                <span class="rh-rating-count"><?= $cnt ?></span>
                            </div>
                            <?php endfor; ?>
                        </div>
                    </div>
                </div>

                <!-- Rate Form -->
                <?php if ($canRate): ?>
                <div class="rh-card-section rbs7-8e86974b">
                    <h3 class="rh-view-title rbs7-1db6befb"><?= $p('resource_write_review') ?></h3>
                    <form method="POST" action="/resources/<?= (int)$resource['resource_id'] ?>/rate">
                        <div class="rbs7-fa3e1c7d">
                            <label class="rh-form-label"><?= $p('resource_your_rating') ?></label>
                            <div class="rh-star-input" id="star-input">
                                <?php for ($s = 1; $s <= 5; $s++): ?>
                                <i class="fas fa-star" data-star="<?= $s ?>" onclick="setRating(<?= $s ?>)"></i>
                                <?php endfor; ?>
                            </div>
                            <input type="hidden" name="rating" id="rating-val" value="0">
                        </div>
                        <div class="rbs7-fa3e1c7d">
                            <label class="rh-form-label"><?= $p('resource_review_message') ?></label>
                            <textarea name="message" rows="3" class="rh-textarea"></textarea>
                        </div>
                        <button type="submit" class="rh-btn-primary"><?= $p('resource_review_submit') ?></button>
                    </form>
                </div>
                <?php elseif (!$userId): ?>
                <div class="rh-login-prompt">
                    <p><?= $p('resource_login_to_rate') ?></p>
                </div>
                <?php endif; ?>

                <!-- Review List -->
                <?php if (empty($ratings)): ?>
                <div class="rh-empty rbs7-cc6cdb35">
                    <i class="fas fa-comment rh-empty-icon rbs7-2cbabd6c"></i>
                    <p class="rh-empty-hint"><?= $p('resource_no_reviews') ?></p>
                    <p class="rh-empty-hint"><?= $p('resource_no_reviews_hint') ?></p>
                </div>
                <?php else: ?>
                <div class="rh-review-list">
                    <?php foreach ($ratings as $review): ?>
                    <div class="rh-review-card">
                        <div class="rh-review-header">
                            <?php if (!empty($review['avatar_url'])): ?>
                            <img src="<?= htmlspecialchars($review['avatar_url'], ENT_QUOTES, 'UTF-8') ?>" class="rh-review-avatar" alt="">
                            <?php endif; ?>
                            <span class="rh-review-author"><?= htmlspecialchars($review['username'] ?? '', ENT_QUOTES, 'UTF-8') ?></span>
                            <div class="rh-stars rbs7-83456371">
                                <?php for ($s = 1; $s <= 5; $s++): ?>
                                <i class="fas fa-star <?= $s <= (int)$review['rating'] ? 'filled' : '' ?> rbs7-8b685211"></i>
                                <?php endfor; ?>
                            </div>
                            <span class="rh-review-date"><?= date('M d, Y', (int)$review['rating_date']) ?></span>
                        </div>
                        <?php if (!empty($review['message'])): ?>
                        <p class="rh-review-body"><?= nl2br(htmlspecialchars($review['message'], ENT_QUOTES, 'UTF-8')) ?></p>
                        <?php endif; ?>
                    </div>
                    <?php endforeach; ?>
                </div>
                <?php endif; ?>
            </div>
        </div>

        <!-- Sidebar -->
        <div>
            <!-- Download / Action Card -->
            <div class="rh-sidebar-card">
                <?php if ($canDownload && ($resource['resource_type'] ?? '') !== 'fileless'): ?>
                <a href="/resources/<?= (int)$resource['resource_id'] ?>/download" class="rh-download-btn">
                    <i class="fas fa-download"></i>
                    <?= ($resource['resource_type'] ?? 'download') === 'external' ? $p('resource_external_download') : $p('resource_download_now') ?>
                </a>
                <?php endif; ?>

                <div class="rh-detail-rows">
                    <?php if ($currentVersion): ?>
                    <div class="rh-detail-row">
                        <span class="rh-detail-label"><?= $p('resource_version') ?></span>
                        <span class="rh-detail-value"><?= htmlspecialchars($currentVersion['version_string'], ENT_QUOTES, 'UTF-8') ?></span>
                    </div>
                    <?php endif; ?>
                    <div class="rh-detail-row">
                        <span class="rh-detail-label"><?= $p('resource_downloads') ?></span>
                        <span class="rh-detail-value"><?= number_format((int)($resource['download_count'] ?? 0)) ?></span>
                    </div>
                    <div class="rh-detail-row">
                        <span class="rh-detail-label"><?= $p('resource_views') ?></span>
                        <span class="rh-detail-value"><?= number_format((int)($resource['view_count'] ?? 0)) ?></span>
                    </div>
                    <div class="rh-detail-row">
                        <span class="rh-detail-label"><?= $p('resource_created') ?></span>
                        <span class="rh-detail-value"><?= date('M d, Y', (int)($resource['resource_date'] ?? 0)) ?></span>
                    </div>
                    <div class="rh-detail-row">
                        <span class="rh-detail-label"><?= $p('resource_last_updated') ?></span>
                        <span class="rh-detail-value"><?= date('M d, Y', (int)($resource['last_update'] ?? 0)) ?></span>
                    </div>
                    <div class="rh-detail-row">
                        <span class="rh-detail-label"><?= $p('resource_category') ?></span>
                        <a href="/resources?category=<?= (int)$resource['category_id'] ?>" class="rh-detail-link"><?= htmlspecialchars($resource['category_title'] ?? '', ENT_QUOTES, 'UTF-8') ?></a>
                    </div>
                </div>
            </div>

            <!-- Author Card -->
            <div class="rh-author-card">
                <div class="rh-author-label"><?= $p('resource_author') ?></div>
                <div class="rh-author-info">
                    <?= $avatar($resource['username'] ?? '?', $resource['avatar_url'] ?? '', 'w-9 h-9', (int)($resource['user_id'] ?? 0)) ?>
                    <div>
                        <div class="rh-author-name"><?= htmlspecialchars($resource['username'] ?? '', ENT_QUOTES, 'UTF-8') ?></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
function rhSwitch(tabId) {
    document.querySelectorAll('.rh-tab').forEach(t => t.classList.remove('active'));
    document.querySelectorAll('.rh-tab-content').forEach(c => c.classList.remove('active'));
    document.querySelector('.rh-tab[data-tab="'+tabId+'"]').classList.add('active');
    document.getElementById('tab-'+tabId).classList.add('active');
}
function setRating(n) {
    document.getElementById('rating-val').value = n;
    document.querySelectorAll('.rh-star-input i').forEach(star => {
        star.classList.toggle('selected', parseInt(star.dataset.star) <= n);
    });
}
// Handle URL hash for tabs
if (window.location.hash) {
    const h = window.location.hash.substring(1);
    if (['overview','versions','reviews'].includes(h)) rhSwitch(h);
}
</script>
