<!-- ═══ Footer ═══ -->
<rax:hook name="footer_before" />
<?php
// Footer data
$__footerStyles = [];
$__footerLangs = [];
try {
    $__fDb = \App\System\Application::getInstance()->getContainer()->resolve(\App\Infrastructure\Database\Database::class);
    $__footerStyles = $__fDb->fetchAll("SELECT id, title FROM styles WHERE user_selectable = 1 ORDER BY title");
    $__footerLangs = $__fDb->fetchAll("SELECT id, title FROM languages WHERE user_selectable = 1 ORDER BY title");
} catch (\Throwable $_ftErr) {
}
$__fCurStyle = (int) ($_COOKIE['rb_style_id'] ?? 1);
$__fCurLang = (int) ($currentLanguageId ?? 2);
?>
<footer class="rbs7-4877ea09">
    <div class="rbs7-9809e213">

        <!-- Top: Links row -->
        <div class="rbs7-c4a15707"
           >
            <a class="rbs7-feeb550c" href="/">
                <?= $e($options['board_title'] ?? 'RaxBoard') ?>
            </a>
            <div class="rbs7-942762b5">
                <a class="rbs7-3ee72540" href="/">
                    <?= $p('footer_forum') ?>
                </a>
                <a class="rbs7-3ee72540" href="/members">
                    <?= $p('footer_members') ?>
                </a>
                <a class="rbs7-3ee72540" href="/whats-new">
                    <?= $p('footer_whats_new') ?>
                </a>
                <a class="rbs7-3ee72540" href="/search">
                    <?= $p('footer_search') ?>
                </a>
                <a class="rbs7-3ee72540" href="/page/rules">
                    <?= $p('footer_rules') ?>
                </a>
                <a class="rbs7-3ee72540" href="/page/privacy">
                    <?= $p('footer_privacy') ?>
                </a>
                <a class="rbs7-3ee72540" href="/page/contact">
                    <?= $p('footer_contact_us') ?>
                </a>
            </div>
        </div>

        <!-- Divider -->
        <div class="rbs7-837c4e0f"></div>

        <!-- Bottom: Copyright + Selectors -->
        <div class="rbs7-d8915863">
            <!-- Left: Copyright -->
            <div class="rbs7-9fbcde80">
                &copy;
                <?= date('Y') ?>
                <?= $e($options['board_title'] ?? 'RaxBoard') ?>.
                <?= $p('copyright_all_rights_reserved') ?>
                <?php if (empty($options['copyright_removal']) || $options['copyright_removal'] !== '1'): ?>
                    &middot;
                    <a class="rbs7-11a753d8" href="<?= $e($options['branding_url'] ?? 'https://raxboard.com') ?>" target="_blank" rel="noopener"
                       >
                        <?= $p('copyright_branding') ?>
                    </a>
                <?php endif; ?>
            </div>

            <!-- Right: Theme + Style + Language -->
            <div class="rbs7-2c49e5cd">

                <!-- Color Mode: 3 icon buttons -->
                <div class="rbs7-7bf2ed36" id="rbThemeBar"
                   >
                    <button class="rbs7-0e0dd158" type="button" data-m="light" title="<?= $p('footer_theme_light') ?>"
                       >
                        <i class="fas fa-sun"></i>
                    </button>
                    <button class="rbs7-fd499a08" type="button" data-m="dark" title="<?= $p('footer_theme_dark') ?>"
                       >
                        <i class="fas fa-moon"></i>
                    </button>
                    <button class="rbs7-0e0dd158" type="button" data-m="auto" title="<?= $p('footer_theme_system') ?>"
                       >
                        <i class="fas fa-circle-half-stroke"></i>
                    </button>
                </div>

                <?php if (count($__footerStyles) > 1): ?>
                    <!-- Style Chooser -->
                    <select class="rbs7-cbd0e5a8" id="rbStyleSel"
                       >
                        <?php foreach ($__footerStyles as $__fs): ?>
                            <option value="<?= (int) $__fs['id'] ?>" <?= $__fCurStyle === (int) $__fs['id'] ? 'selected' : '' ?>>
                                <?= htmlspecialchars($__fs['title']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                <?php endif; ?>

                <?php if (count($__footerLangs) > 1): ?>
                    <!-- Language Chooser -->
                    <select class="rbs7-cbd0e5a8" id="rbLangSel"
                       >
                        <?php foreach ($__footerLangs as $__fl): ?>
                            <option value="<?= (int) $__fl['id'] ?>" <?= $__fCurLang === (int) $__fl['id'] ? 'selected' : '' ?>>
                                <?= htmlspecialchars($__fl['title']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                <?php endif; ?>
            </div>
        </div>
    </div>
</footer>

<script>
    (function () {
        var bar = document.getElementById('rbThemeBar');
        if (!bar) return;
        var btns = bar.querySelectorAll('button');
        var cur = localStorage.getItem('rb_theme') || 'auto';

        function set(mode) {
            var dark;
            if (mode === 'dark') dark = true;
            else if (mode === 'light') dark = false;
            else dark = window.matchMedia('(prefers-color-scheme: dark)').matches;

            document.documentElement.setAttribute('data-theme', dark ? 'dark' : 'light');
            document.documentElement.classList.toggle('dark', dark);

            btns.forEach(function (b) {
                var on = b.getAttribute('data-m') === mode;
                b.style.background = on ? 'var(--primary)' : 'transparent';
                b.style.color = on ? '#fff' : 'var(--muted-foreground)';
            });
        }

        btns.forEach(function (b) {
            b.addEventListener('click', function () {
                var m = this.getAttribute('data-m');
                localStorage.setItem('rb_theme', m);
                set(m);
            });
        });

        set(cur);

        window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', function () {
            if (localStorage.getItem('rb_theme') === 'auto') set('auto');
        });

        var ss = document.getElementById('rbStyleSel');
        var sl = document.getElementById('rbLangSel');
        if (ss) ss.addEventListener('change', function () {
            document.cookie = 'rb_style_id=' + this.value + ';path=/;max-age=31536000';
            location.reload();
        });
        if (sl) sl.addEventListener('change', function () {
            location.href = '/language/switch?lang=' + this.value;
        });
    })();
</script>
<rax:hook name="footer_after" /><rax:yield name="phase10_test_section"/>