<rax:extends template="admin/layout" />

<rax:php>
    $isEdit = isset($site) && $site !== null;
    $pageTitle = $isEdit ? $p('admin_media_site_edit') : $p('admin_media_site_add');
    $adminPage = 'media-sites';
</rax:php>

<rax:if is="isset($_GET['error'])">
    <div class="alert alert-danger mb-4"><i class="fas fa-exclamation-circle"></i>
        <?= htmlspecialchars($_GET['error']) ?>
    </div>
</rax:if>

<div class="mb-4">
    <a href="/admin/media-sites" class="text-xs text-dim hover:text-[var(--color-primary-400)]">
        <i class="fas fa-arrow-left mr-1"></i>
        <?= $p('admin_media_site_back') ?>
    </a>
</div>

<form method="POST"
    action="<?= $isEdit ? '/admin/media-sites/' . htmlspecialchars($site->siteId) . '/update' : '/admin/media-sites/store' ?>">
    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">

        <!-- Left Column: Site Details -->
        <div class="card p-5">
            <h3 class="text-sm font-bold mb-4"><i class="fas fa-film mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_media_site_details') ?>
            </h3>

            <div class="space-y-4">
                <div>
                    <label class="form-label">
                        <?= $p('admin_media_site_id') ?> <span class="text-red-400">*</span>
                    </label>
                    <input type="text" name="site_id" value="<?= htmlspecialchars($isEdit ? $site->siteId : '') ?>"
                        class="form-control" required pattern="[a-z][a-z0-9_]{0,29}" placeholder="e.g. youtube"
                        <?= $isEdit ? 'readonly' : '' ?>>
                    <p class="text-[0.65rem] text-dim mt-1">
                        <?= $p('admin_media_site_id_help') ?>
                    </p>
                </div>

                <div>
                    <label class="form-label">
                        <?= $p('admin_media_site_col_title') ?> <span class="text-red-400">*</span>
                    </label>
                    <input type="text" name="site_title"
                        value="<?= htmlspecialchars($isEdit ? $site->siteTitle : '') ?>" class="form-control" required
                        placeholder="e.g. YouTube">
                </div>

                <div class="flex items-center gap-2">
                    <input type="hidden" name="is_active" value="0">
                    <input type="checkbox" name="is_active" value="1" id="is_active" class="w-4 h-4 rounded"
                        <?= (!$isEdit || $site->isActive) ? 'checked' : '' ?>>
                    <label for="is_active" class="text-sm">
                        <?= $p('admin_active') ?>
                    </label>
                </div>
            </div>

            <!-- Quick Templates -->
            <?php if (!$isEdit): ?>
                <div class="mt-5 pt-4 border-t border-[var(--color-border-dark)]">
                    <h4 class="text-xs font-bold text-dim uppercase tracking-wider mb-3">
                        <i class="fas fa-bolt text-amber-400 mr-1"></i>
                        <?= $p('admin_media_site_quick_add') ?>
                    </h4>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="youtube"><i class="fab fa-youtube text-red-400"></i><span class="text-white">YouTube</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="vimeo"><i class="fab fa-vimeo-v text-blue-400"></i><span class="text-white">Vimeo</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="twitch"><i class="fab fa-twitch text-purple-400"></i><span class="text-white">Twitch</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="tiktok"><i class="fab fa-tiktok text-pink-400"></i><span class="text-white">TikTok</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="instagram"><i class="fab fa-instagram text-pink-500"></i><span class="text-white">Instagram</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="dailymotion"><i class="fab fa-d text-blue-300"></i><span class="text-white">Dailymotion</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="spotify"><i class="fab fa-spotify text-green-400"></i><span class="text-white">Spotify</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="soundcloud"><i class="fab fa-soundcloud text-orange-400"></i><span class="text-white">SoundCloud</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="streamable"><i class="fas fa-play-circle text-cyan-400"></i><span class="text-white">Streamable</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="steam"><i class="fab fa-steam text-gray-300"></i><span class="text-white">Steam</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="reddit"><i class="fab fa-reddit text-orange-500"></i><span class="text-white">Reddit</span></button>
                        <button type="button" class="quick-tpl-btn px-2.5 py-1.5 rounded-lg bg-white/5 hover:bg-white/10 border border-[var(--color-border-dark)] transition-colors text-xs flex items-center gap-1.5" data-tpl="codepen"><i class="fab fa-codepen text-white"></i><span class="text-white">CodePen</span></button>
                    </div>
                </div>
            <?php endif; ?>
        </div>

        <!-- Right Column: Embed Configuration -->
        <div class="card p-5">
            <h3 class="text-sm font-bold mb-4"><i class="fas fa-code mr-1 text-[var(--color-primary-400)]"></i>
                <?= $p('admin_media_site_match_urls') ?> &amp; <?= $p('admin_media_site_embed_html') ?>
            </h3>

            <div class="space-y-4">
                <div>
                    <label class="form-label">
                        <?= $p('admin_media_site_match_urls') ?> <span class="text-red-400">*</span>
                    </label>
                    <textarea name="match_urls" rows="5" class="form-control font-mono text-xs"
                        placeholder="youtube\.com/watch\?v=(?P&lt;id&gt;[\w\-]+)"><?= htmlspecialchars($isEdit ? $site->matchUrls : '') ?></textarea>
                    <p class="text-[0.65rem] text-dim mt-1">
                        <?= $p('admin_media_site_match_help') ?>
                    </p>
                </div>

                <div>
                    <label class="form-label">
                        <?= $p('admin_media_site_embed_html') ?> <span class="text-red-400">*</span>
                    </label>
                    <textarea name="embed_html" rows="5" class="form-control font-mono text-xs"
                        placeholder='&lt;iframe src="https://www.youtube.com/embed/{$id}" ...&gt;&lt;/iframe&gt;'><?= htmlspecialchars($isEdit ? $site->embedHtml : '') ?></textarea>
                    <p class="text-[0.65rem] text-dim mt-1">
                        <?= $p('admin_media_site_embed_help') ?>
                    </p>
                </div>

                <!-- URL Test Tool -->
                <div class="mt-2 pt-3 border-t border-[var(--color-border-dark)]">
                    <label class="form-label text-xs">
                        <i class="fas fa-vial text-amber-400 mr-1"></i>
                        <?= $p('admin_media_site_url_test') ?>
                    </label>
                    <div class="flex gap-2">
                        <input type="text" id="testUrlInput" class="form-control text-xs flex-1"
                            placeholder="https://www.youtube.com/watch?v=dQw4w9WgXcQ">
                        <button type="button" id="testUrlBtn" class="btn btn-sm btn-ghost">
                            <i class="fas fa-play text-xs"></i>
                        </button>
                    </div>
                    <p class="text-[0.6rem] text-dim mt-1"><?= $p('admin_media_site_url_test_help') ?></p>
                    <div id="urlTestResult"
                        class="mt-3 p-3 bg-black/30 rounded-lg border border-[var(--color-border-dark)] overflow-hidden rbs7-cb458930"
                       ></div>
                </div>
            </div>
        </div>
    </div>

    <!-- Submit -->
    <div class="flex items-center justify-end gap-3 mt-6">
        <a href="/admin/media-sites" class="btn btn-ghost">
            <?= $p('admin_cancel') ?>
        </a>
        <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i>
            <?= $p('admin_save') ?>
        </button>
    </div>
</form>

<script>
    (function () {
        // Quick Templates
        var tpls = {
            youtube: {
                id: 'youtube', title: 'YouTube',
                urls: 'youtube\\.com/watch\\?v=(?P<id>[\\w\\-]+)\nyoutu\\.be/(?P<id>[\\w\\-]+)\nyoutube\\.com/shorts/(?P<id>[\\w\\-]+)',
                html: '<div class="responsive-embed"><iframe src="https://www.youtube.com/embed/{id}" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen loading="lazy"></iframe></div>'
            },
            vimeo: {
                id: 'vimeo', title: 'Vimeo',
                urls: 'vimeo\\.com/(?P<id>\\d+)',
                html: '<div class="responsive-embed"><iframe src="https://player.vimeo.com/video/{id}" frameborder="0" allow="autoplay; fullscreen; picture-in-picture" allowfullscreen loading="lazy"></iframe></div>'
            },
            twitch: {
                id: 'twitch', title: 'Twitch',
                urls: 'twitch\\.tv/videos/(?P<id>\\d+)\ntwitch\\.tv/(?P<id>[\\w]+)',
                html: '<div class="responsive-embed"><iframe src="https://player.twitch.tv/?channel={id}&parent=localhost" frameborder="0" allowfullscreen loading="lazy"></iframe></div>'
            },
            tiktok: {
                id: 'tiktok', title: 'TikTok',
                urls: 'tiktok\\.com/@[\\w.]+/video/(?P<id>\\d+)',
                html: '<blockquote class="tiktok-embed" cite="https://www.tiktok.com/video/{id}" data-video-id="{id}"><a href="https://www.tiktok.com/video/{id}">TikTok</a></blockquote><script async src="https://www.tiktok.com/embed.js"><\/script>'
            },
            instagram: {
                id: 'instagram', title: 'Instagram',
                urls: 'instagram\\.com/(?:p|reel)/(?P<id>[\\w\\-]+)',
                html: '<blockquote class="instagram-media" data-instgrm-permalink="https://www.instagram.com/p/{id}/"><a href="https://www.instagram.com/p/{id}/">Instagram</a></blockquote><script async src="https://www.instagram.com/embed.js"><\/script>'
            },
            dailymotion: {
                id: 'dailymotion', title: 'Dailymotion',
                urls: 'dailymotion\\.com/video/(?P<id>[\\w]+)\ndai\\.ly/(?P<id>[\\w]+)',
                html: '<div class="responsive-embed"><iframe src="https://www.dailymotion.com/embed/video/{id}" frameborder="0" allowfullscreen loading="lazy"></iframe></div>'
            },
            spotify: {
                id: 'spotify', title: 'Spotify',
                urls: 'open\\.spotify\\.com/track/(?P<id>[\\w]+)\nopen\\.spotify\\.com/album/(?P<id>[\\w]+)\nopen\\.spotify\\.com/playlist/(?P<id>[\\w]+)',
                html: '<iframe class="rbs7-9d329304" src="https://open.spotify.com/embed/track/{id}" width="100%" height="152" frameborder="0" allow="autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture" loading="lazy"></iframe>'
            },
            soundcloud: {
                id: 'soundcloud', title: 'SoundCloud',
                urls: 'soundcloud\\.com/(?P<id>[\\w\\-]+/[\\w\\-]+)',
                html: '<iframe width="100%" height="166" scrolling="no" frameborder="no" src="https://w.soundcloud.com/player/?url=https://soundcloud.com/{id}&color=%23ff5500&auto_play=false" loading="lazy"></iframe>'
            },
            streamable: {
                id: 'streamable', title: 'Streamable',
                urls: 'streamable\\.com/(?P<id>[\\w]+)',
                html: '<div class="responsive-embed"><iframe src="https://streamable.com/e/{id}" frameborder="0" allowfullscreen loading="lazy"></iframe></div>'
            },
            steam: {
                id: 'steam', title: 'Steam',
                urls: 'store\\.steampowered\\.com/app/(?P<id>\\d+)',
                html: '<iframe src="https://store.steampowered.com/widget/{id}" frameborder="0" width="100%" height="190" loading="lazy"></iframe>'
            },
            reddit: {
                id: 'reddit', title: 'Reddit',
                urls: 'reddit\\.com/r/(?P<id>[\\w]+/comments/[\\w]+/[\\w]*)',
                html: '<blockquote class="reddit-embed-bq" data-embed-height="500"><a href="https://www.reddit.com/r/{id}/">Reddit</a></blockquote><script async src="https://embed.reddit.com/widgets.js"><\/script>'
            },
            codepen: {
                id: 'codepen', title: 'CodePen',
                urls: 'codepen\\.io/(?P<id>[\\w]+/pen/[\\w]+)',
                html: '<div class="responsive-embed"><iframe class="rbs7-6d567387" height="400" scrolling="no" src="https://codepen.io/{id}/embed/preview?default-tab=result" frameborder="no" loading="lazy" allowfullscreen></iframe></div>'
            }
        };

        document.querySelectorAll('.quick-tpl-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                var t = tpls[this.dataset.tpl];
                if (!t) return;
                document.querySelector('[name=site_id]').value = t.id;
                document.querySelector('[name=site_title]').value = t.title;
                document.querySelector('[name=match_urls]').value = t.urls;
                document.querySelector('[name=embed_html]').value = t.html;
            });
        });

        // URL Test Tool
        var testBtn = document.getElementById('testUrlBtn');
        if (testBtn) {
            testBtn.addEventListener('click', function () {
                var testUrl = document.getElementById('testUrlInput').value;
                var urls = document.querySelector('[name=match_urls]').value;
                var html = document.querySelector('[name=embed_html]').value;
                var result = document.getElementById('urlTestResult');
                if (!testUrl || !urls || !html) return;

                var matched = false;
                urls.split('\n').forEach(function (pattern) {
                    if (matched || !pattern.trim()) return;
                    try {
                        // Convert PHP named groups (?P<name>) to JS syntax (?<name>)
                        var jsPattern = pattern.trim().replace(/\(\?P</g, '(?<');
                        var re = new RegExp(jsPattern);
                        var m = testUrl.match(re);
                        if (m && m.groups) {
                            var output = html;
                            Object.entries(m.groups).forEach(function (entry) {
                                output = output.replace(new RegExp('\\{\\$' + entry[0] + '\\}', 'g'), entry[1]);
                                output = output.replace(new RegExp('\\{' + entry[0] + '\\}', 'g'), entry[1]);
                            });
                            // P0-2: Use sandboxed iframe to prevent XSS from embed HTML
                            result.innerHTML = '';
                            var iframe = document.createElement('iframe');
                            iframe.sandbox = 'allow-scripts allow-same-origin';
                            iframe.style.cssText = 'width:100%;min-height:200px;border:none;border-radius:8px;background:#000;';
                            iframe.srcdoc = '<!DOCTYPE html><html><head><style>body{margin:0;background:#111;color:#fff;font-family:sans-serif;display:flex;align-items:center;justify-content:center;min-height:100vh;} .responsive-embed{position:relative;padding-bottom:56.25%;height:0;overflow:hidden;} .responsive-embed iframe{position:absolute;top:0;left:0;width:100%;height:100%;}</style></head><body>' + output + '</body></html>';
                            result.appendChild(iframe);
                            result.style.display = '';
                            matched = true;
                        }
                    } catch (e) { }
                });
                if (!matched) {
                    // Use textContent for error message — no innerHTML XSS
                    result.textContent = 'No pattern matched the given URL.';
                    result.style.cssText = result.style.cssText + 'color:#f87171;font-size:0.75rem;padding:12px;';
                    result.style.display = '';
                }
            });
        }
    })();
</script>