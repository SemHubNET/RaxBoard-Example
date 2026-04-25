<?php
/**
 * Global Scripts & Modals Partial
 *
 * Included at the bottom of layouts/main.php before </body>.
 * Contains global modal UIs, toast container, and back-to-top button.
 *
 * Alpine.js components used:
 *   reportModal — defined in app.js
 *   toastHandler — defined in app.js
 */
?>

<!-- ═══ Report Modal ═══ -->
<div x-data="reportModal()" @keydown.escape.window="if (show) close()">
    <template x-if="show">
        <div class="rbs7-1b1d05b0"
            @click.self="close()">
            <!-- Backdrop -->
            <div class="rbs7-d9f92ce7" x-transition.opacity></div>

            <!-- Modal -->
            <div class="rbs7-c08dc1f5" x-transition>

                <!-- Success State -->
                <template x-if="sent">
                    <div class="rbs7-88ebcac9">
                        <i class="fas fa-check-circle rbs7-8723162a"
                           ></i>
                        <p class="rbs7-af3f1547">
                            <?= $p('report_sent_success') ?>
                        </p>
                    </div>
                </template>

                <!-- Form State -->
                <template x-if="!sent">
                    <div>
                        <h3 class="rbs7-a4132046"
                           >
                            <i class="fas fa-flag rbs7-65d174f2"></i>
                            <?= $p('report_content') ?>
                        </h3>
                        <div class="rbs7-fa3e1c7d">
                            <label class="rbs7-9c8e10a5"
                               >
                                <?= $p('report_reason') ?>
                            </label>
                            <textarea x-model="message" rows="4" class="form-control rbs7-5121c3ff"
                               
                                placeholder="<?= $p('report_reason_placeholder') ?>"></textarea>
                        </div>
                        <div class="rbs7-143882ac">
                            <button type="button" @click="close()" class="btn btn-sm btn-ghost">
                                <?= $p('system_cancel') ?>
                            </button>
                            <button type="button" @click="submit()" class="btn btn-sm btn-primary rbs7-0b554244"
                                :disabled="loading || message.trim() === ''">
                                <template x-if="loading">
                                    <i class="fas fa-spinner fa-spin mr-1"></i>
                                </template>
                                <?= $p('report_submit') ?>
                            </button>
                        </div>
                    </div>
                </template>
            </div>
        </div>
    </template>
</div>

<!-- ═══ Toast / Snackbar Container ═══ -->
<div class="rbs7-2dc4273c" x-data="toastHandler()"
   >
    <template x-for="toast in toasts" :key="toast.id">
        <div class="rbs7-a86bb599" x-transition:enter="transition ease-out duration-300" x-transition:enter-start="opacity-0 translate-y-4"
            x-transition:enter-end="opacity-100 translate-y-0" x-transition:leave="transition ease-in duration-200"
            x-transition:leave-start="opacity-100" x-transition:leave-end="opacity-0">
            <i class="fas" :class="iconFor(toast.type)" :style="'color:' + colorFor(toast.type)"></i>
            <span class="rbs7-9f7e3114" x-text="toast.message"></span>
        </div>
    </template>
</div>

<!-- ═══ Back to Top Button ═══ -->
<div class="rbs7-fdae3d50" x-data="{ show: false }" @scroll.window="show = window.scrollY > 500" x-show="show" x-transition
   >
    <button class="rbs7-b671a68d" type="button" @click="window.scrollTo({ top: 0, behavior: 'smooth' })"
        onmouseover="this.style.background='var(--primary)'; this.style.color='#fff'; this.style.borderColor='var(--primary)'"
        onmouseout="this.style.background='var(--surface)'; this.style.color='var(--muted-foreground)'; this.style.borderColor='var(--border)'">
        <i class="fas fa-chevron-up"></i>
    </button>
</div>

<!-- ═══ Mobile Bottom Navigation Bar ═══ -->
<?php
$__currentPath = $_SERVER['REQUEST_URI'] ?? '/';
$__navItems = [
    ['icon' => 'fas fa-home', 'label' => $p('forum_nav_home'), 'href' => '/', 'match' => '/'],
    ['icon' => 'fas fa-search', 'label' => $p('forum_nav_search'), 'href' => '/search', 'match' => '/search'],
    ['icon' => 'fas fa-plus-circle', 'label' => $p('forum_nav_new'), 'href' => '/thread/create', 'match' => '/thread/create'],
    ['icon' => 'fas fa-bell', 'label' => $p('forum_nav_alerts'), 'href' => !empty($currentUser) ? '/notifications' : '/login', 'match' => '/notifications'],
    ['icon' => 'fas fa-user-circle', 'label' => $p('forum_nav_profile'), 'href' => !empty($currentUser) ? '/account/settings' : '/login', 'match' => '/account'],
];
?>
<nav class="mobile-bottom-nav" aria-label="Mobile navigation">
    <?php foreach ($__navItems as $nav): ?>
        <?php
        $isActive = ($nav['match'] === '/' && $__currentPath === '/')
            || ($nav['match'] !== '/' && str_starts_with($__currentPath, $nav['match']));
        ?>
        <a href="<?= $nav['href'] ?>"
            class="mobile-bottom-nav__item <?= $isActive ? 'mobile-bottom-nav__item--active' : '' ?>">
            <i class="<?= $nav['icon'] ?>"></i>
            <span><?= $nav['label'] ?></span>
        </a>
    <?php endforeach; ?>
</nav>