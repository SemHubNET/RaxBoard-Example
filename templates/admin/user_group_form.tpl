<rax:extends template="admin/layout" />

<rax:php>
    $isEdit = isset($group) && $group !== null;
    $pageTitle = $isEdit ? $p('admin_usergroup.edit_title') : $p('admin_usergroup.add_title');
    $adminPage = 'user-groups';
</rax:php>

<div class="max-w-4xl mx-auto" x-data="{
        bannerText: '<?= $e($isEdit ? addslashes($group->bannerText) : '') ?>',
        bannerClass: '<?= $e($isEdit ? $group->bannerCssClass : '') ?>',
        bannerIcon: '<?= $e($isEdit ? $group->bannerIcon : '') ?>',
        bannerBg: '<?= $e($isEdit ? ($group->bannerBg ?? '') : '') ?>',
        bannerFg: '<?= $e($isEdit ? ($group->bannerFg ?: '#ffffff') : '#ffffff') ?>',
        usernameCss: `<?= $isEdit ? addslashes($group->usernameCss) : '' ?>`,
        title: '<?= $e($isEdit ? addslashes($group->title) : '') ?>',
        get bannerStyle() {
            let s = '';
            if (this.bannerBg) s += '--banner-bg:' + this.bannerBg + ';';
            if (this.bannerFg) s += '--banner-fg:' + this.bannerFg + ';color:' + this.bannerFg + ';';
            return s;
        }
    }">

    <!-- Header -->
    <div class="flex items-center gap-3 mb-4">
        <a href="/admin/user-groups" class="text-dim hover:text-white transition-colors">
            <i class="fas fa-arrow-left"></i>
        </a>
        <h2 class="text-lg font-bold text-white">
            <?= $isEdit ? $p('admin_usergroup.edit_title') : $p('admin_usergroup.add_title') ?>
        </h2>
        <?php if ($isEdit): ?>
            <div class="flex gap-2 ml-auto">
                <a href="/admin/user-groups/<?= $group->id ?>/permissions"
                    class="btn btn-sm bg-indigo-500/10 text-indigo-300 hover:bg-indigo-500/20 border border-indigo-500/20">
                    <i class="fas fa-shield-halved mr-1"></i> <?= $p('admin_usergroup.permissions') ?>
                </a>
                <a href="/admin/user-groups/<?= $group->id ?>/members"
                    class="btn btn-sm bg-green-500/10 text-green-300 hover:bg-green-500/20 border border-green-500/20">
                    <i class="fas fa-users mr-1"></i> <?= $p('admin_usergroup.members') ?>
                </a>
            </div>
        <?php endif; ?>
    </div>

    <form action="/admin/user-groups/save" method="POST"
        class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6 space-y-5">

        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <?php if ($isEdit): ?>
            <input type="hidden" name="id" value="<?= $group->id ?>">
        <?php endif; ?>
        <input type="hidden" name="banner_bg" :value="bannerBg">
        <input type="hidden" name="banner_fg" :value="bannerFg">

        <!-- Title -->
        <div>
            <label
                class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.title') ?>
                <span class="text-red-400">*</span></label>
            <input type="text" name="title" class="form-control" required maxlength="100" x-model="title"
                value="<?= $e($isEdit ? $group->title : '') ?>"
                placeholder="<?= $p('admin_usergroup.placeholder_title') ?>">
        </div>

        <!-- Description -->
        <div>
            <label
                class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.description') ?></label>
            <input type="text" name="description" class="form-control" maxlength="500"
                value="<?= $e($isEdit ? $group->description : '') ?>"
                placeholder="<?= $p('admin_usergroup_desc_placeholder') ?? 'Optional description' ?>">
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
            <div>
                <label
                    class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.display_style_priority') ?></label>
                <input type="number" name="display_style_priority" class="form-control" min="0"
                    value="<?= $isEdit ? $group->displayStylePriority : 0 ?>">
                <p class="text-[0.65rem] text-dim/60 mt-1"><?= $p('admin_usergroup.priority_help') ?></p>
            </div>
            <div>
                <label
                    class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.user_title') ?></label>
                <input type="text" name="user_title" class="form-control" maxlength="100"
                    value="<?= $e($isEdit ? $group->userTitle : '') ?>"
                    placeholder="<?= $p('admin_usergroup.placeholder_user_title') ?>">
            </div>
        </div>

        <!-- Username CSS -->
        <div>
            <label
                class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.username_css') ?></label>
            <textarea name="username_css" class="form-control font-mono text-xs" rows="3" x-model="usernameCss"
                placeholder="<?= $p('admin_usergroup.placeholder_css') ?>"><?= $e($isEdit ? $group->usernameCss : '') ?></textarea>
            <p class="text-[0.65rem] text-dim/60 mt-1"><?= $p('admin_usergroup.username_css_help') ?></p>
        </div>

        <hr class="border-[var(--color-border-dark)]">

        <!-- ═══════ BANNER BUILDER ═══════ -->
        <h3 class="text-sm font-bold text-white flex items-center gap-2">
            <i class="fas fa-id-badge text-indigo-400"></i> <?= $p('admin_usergroup.banner_section') ?>
        </h3>

        <div>
            <label
                class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.banner_text') ?></label>
            <input type="text" name="banner_text" class="form-control rbs7-272db12b" maxlength="100"
                x-model="bannerText" value="<?= $e($isEdit ? $group->bannerText : '') ?>"
                placeholder="<?= $p('admin_usergroup.placeholder_banner') ?>">
        </div>

        <!-- Hidden input for banner_css_class (set by preset clicks) -->
        <input type="hidden" name="banner_css_class" :value="bannerClass">

        <!-- Banner Style Presets (visual selector) -->
        <div>
            <label
                class="block text-xs font-bold uppercase tracking-wider text-dim mb-3"><?= $p('admin_usergroup.banner_presets') ?></label>

            <?php
            $presetGroups = [
                'Solid' => [
                    ['class' => 'primary', 'label' => 'Primary'],
                    ['class' => 'accent', 'label' => 'Accent'],
                    ['class' => 'red', 'label' => 'Red'],
                    ['class' => 'green', 'label' => 'Green'],
                    ['class' => 'blue', 'label' => 'Blue'],
                    ['class' => 'royalBlue', 'label' => 'Royal Blue'],
                    ['class' => 'skyBlue', 'label' => 'Sky Blue'],
                    ['class' => 'orange', 'label' => 'Orange'],
                    ['class' => 'yellow', 'label' => 'Yellow'],
                    ['class' => 'gray', 'label' => 'Gray'],
                    ['class' => 'silver', 'label' => 'Silver'],
                ],
                'Deep & Dark' => [
                    ['class' => 'steelBlue', 'label' => 'Steel Blue'],
                    ['class' => 'navyBlue', 'label' => 'Navy Blue'],
                    ['class' => 'deepTeal', 'label' => 'Deep Teal'],
                    ['class' => 'charcoal', 'label' => 'Charcoal'],
                    ['class' => 'tealSolid', 'label' => 'Teal Solid'],
                ],
                'Warm & Gradient' => [
                    ['class' => 'amber', 'label' => 'Amber'],
                    ['class' => 'olive', 'label' => 'Olive'],
                    ['class' => 'lightGreen', 'label' => 'Light Green'],
                ],
                'Outlined & Pill' => [
                    ['class' => 'crimsonOutline', 'label' => 'Crimson Outline'],
                    ['class' => 'crimsonSolid', 'label' => 'Crimson Solid'],
                    ['class' => 'violetOutline', 'label' => 'Violet Outline'],
                    ['class' => 'violetSolid', 'label' => 'Violet Solid'],
                    ['class' => 'aquaOutline', 'label' => 'Aqua Outline'],
                    ['class' => 'orangeOutline', 'label' => 'Orange Outline'],
                ],
                'Pattern' => [
                    ['class' => 'emeraldStripe', 'label' => 'Emerald Stripe'],
                    ['class' => 'tealStripe', 'label' => 'Teal Stripe'],
                ],
            ];
            ?>

            <!-- None option -->
            <label class="flex items-center gap-3 cursor-pointer group py-1 mb-2" @click="bannerClass = ''">
                <span
                    class="w-5 h-5 rounded-full border-2 flex-shrink-0 flex items-center justify-center transition-all"
                    :class="bannerClass === ''
                        ? 'border-blue-500 bg-blue-500'
                        : 'border-gray-300 dark:border-gray-600 group-hover:border-blue-400'">
                    <svg x-show="bannerClass === ''" class="w-3 h-3 text-white" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd"
                            d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z"
                            clip-rule="evenodd" />
                    </svg>
                </span>
                <span class="text-xs text-dim italic"><?= $p('admin_usergroup.banner_none') ?></span>
            </label>

            <?php foreach ($presetGroups as $groupLabel => $presets): ?>
                <div class="mb-3">
                    <div class="text-[0.6rem] font-bold uppercase tracking-widest text-dim/40 mb-1.5"><?= $e($groupLabel) ?>
                    </div>
                    <div class="grid grid-cols-2 gap-1.5">
                        <?php foreach ($presets as $preset):
                            $cssClass = 'userBanner--' . $preset['class'];
                            ?>
                            <label
                                class="flex items-center gap-2.5 cursor-pointer group py-1 px-2 rounded-lg transition-colors hover:bg-white/5"
                                @click="bannerClass = '<?= $cssClass ?>'">
                                <span
                                    class="w-4 h-4 rounded-full border-2 flex-shrink-0 flex items-center justify-center transition-all"
                                    :class="bannerClass === '<?= $cssClass ?>'
                                        ? 'border-blue-500 bg-blue-500'
                                        : 'border-gray-600 group-hover:border-gray-400'">
                                    <svg x-show="bannerClass === '<?= $cssClass ?>'" class="w-2.5 h-2.5 text-white"
                                        fill="currentColor" viewBox="0 0 20 20">
                                        <path fill-rule="evenodd"
                                            d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z"
                                            clip-rule="evenodd" />
                                    </svg>
                                </span>
                                <span class="userBanner <?= $cssClass ?> rbs7-d7d1b4fc">
                                    <i class="fas fa-award"></i>
                                    <?= $e($preset['label']) ?>
                                </span>
                            </label>
                        <?php endforeach; ?>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>

        <!-- Icon Picker -->
        <div>
            <label
                class="block text-xs font-bold uppercase tracking-wider text-dim mb-2"><?= $p('admin_usergroup.banner_icon') ?></label>
            <!-- Free text input for any FA icon -->
            <div class="mb-2">
                <input type="text" name="banner_icon" class="form-control font-mono text-sm rbs7-cb7992d5" x-model="bannerIcon"
                    placeholder="<?= $p('admin_usergroup.icon_placeholder') ?>">
                <p class="text-[0.6rem] text-dim/50 mt-1"><?= $p('admin_usergroup.icon_help') ?></p>
            </div>
            <!-- Quick pick grid -->
            <div class="rbs7-62980b96">
                <button type="button" @click="bannerIcon = ''"
                    class="flex items-center justify-center h-10 rounded-lg border-2 transition-all cursor-pointer"
                    :class="bannerIcon === '' ? 'border-blue-500 bg-blue-500/10 text-blue-400' : 'border-gray-600 hover:border-gray-400 text-dim'"
                    title="<?= $p('admin_usergroup.icon_none') ?>">
                    <i class="fas fa-ban text-sm"></i>
                </button>
                <?php
                $iconChoices = [
                    'fa-award' => 'Award',
                    'fa-shield-halved' => 'Shield',
                    'fa-star' => 'Star',
                    'fa-crown' => 'Crown',
                    'fa-gem' => 'Gem',
                    'fa-certificate' => 'Certificate',
                    'fa-trophy' => 'Trophy',
                    'fa-medal' => 'Medal',
                    'fa-bolt' => 'Bolt',
                    'fa-fire' => 'Fire',
                    'fa-heart' => 'Heart',
                    'fa-hammer' => 'Hammer',
                    'fa-gavel' => 'Gavel',
                ];
                foreach ($iconChoices as $iconClass => $iconLabel):
                    ?>
                    <button type="button" @click="bannerIcon = 'fas <?= $iconClass ?>'"
                        class="flex items-center justify-center h-10 rounded-lg border-2 transition-all cursor-pointer"
                        :class="bannerIcon === 'fas <?= $iconClass ?>' ? 'border-blue-500 bg-blue-500/10 text-blue-400' : 'border-gray-600 hover:border-gray-400 text-dim'"
                        title="<?= $iconLabel ?>">
                        <i class="fas <?= $iconClass ?> text-sm"></i>
                    </button>
                <?php endforeach; ?>
            </div>
        </div>

        <!-- Customize Selected Preset -->
        <div>
            <label
                class="block text-xs font-bold uppercase tracking-wider text-dim mb-1"><?= $p('admin_usergroup.banner_custom_color') ?></label>
            <p class="text-[0.6rem] text-dim/50 mb-3"><?= $p('admin_usergroup.custom_color_help') ?></p>
            <div class="rbs7-6197db79">
                <div>
                    <label
                        class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.banner_bg') ?></label>
                    <div class="flex gap-2 items-center">
                        <input class="rbs7-0f058a5e" type="color" x-model="bannerBg"
                           >
                        <input type="text" x-model="bannerBg" class="form-control font-mono text-xs"
                            placeholder="hsl(0, 100%, 50%)">
                    </div>
                    <p class="text-[0.6rem] text-dim/40 mt-0.5"><?= $p('admin_usergroup.bg_color_help') ?></p>
                </div>
                <div>
                    <label
                        class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.banner_fg') ?></label>
                    <div class="flex gap-2 items-center">
                        <input class="rbs7-0f058a5e" type="color" x-model="bannerFg"
                           >
                        <input type="text" x-model="bannerFg" class="form-control font-mono text-xs"
                            placeholder="hsl(0, 0%, 100%)">
                    </div>
                    <p class="text-[0.6rem] text-dim/40 mt-0.5"><?= $p('admin_usergroup.fg_color_help') ?></p>
                </div>
                <button type="button" @click="bannerBg = ''; bannerFg = '#ffffff'"
                    class="btn btn-sm text-dim hover:text-white h-[36px] px-3" title="<?= $p('admin_reset') ?>">
                    <i class="fas fa-undo"></i>
                </button>
            </div>
        </div>

        <!-- Combined Live Preview -->
        <div>
            <label
                class="block text-xs font-bold uppercase tracking-wider text-dim mb-1.5"><?= $p('admin_usergroup.banner_preview') ?></label>
            <div
                class="border border-[var(--color-border)] dark:border-[var(--color-border-dark)] rounded-xl p-5 bg-[var(--color-surface-raised)] dark:bg-[var(--color-dark-elevated)]">
                <!-- Postbit-style preview -->
                <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-full bg-indigo-500/30 flex items-center justify-center text-indigo-300 text-sm font-bold"
                        x-text="(title || 'U').charAt(0).toUpperCase()"></div>
                    <div>
                        <span class="text-sm font-semibold" :style="usernameCss" x-text="title || 'Username'"></span>
                        <div class="flex items-center gap-2 mt-0.5">
                            <template x-if="bannerText">
                                <span class="userBanner" :class="bannerClass" :style="bannerStyle">
                                    <template x-if="bannerIcon">
                                        <i :class="bannerIcon"></i>
                                    </template>
                                    <span x-text="bannerText"></span>
                                </span>
                            </template>
                        </div>
                    </div>
                </div>
                <p class="text-xs text-dim/50 mt-3 border-t border-[var(--color-border-dark)] pt-3">
                    <?= $p('admin_usergroup.default_badge') ?>
                </p>
            </div>
        </div>

        <!-- Actions -->
        <div class="flex items-center justify-end gap-3 pt-3 border-t border-[var(--color-border-dark)]">
            <a href="/admin/user-groups"
                class="btn btn-sm text-dim hover:text-white"><?= $p('admin_usergroup.cancel') ?></a>
            <button type="submit" class="btn btn-primary btn-sm">
                <i class="fas fa-save mr-1"></i> <?= $p('admin_usergroup.save') ?>
            </button>
        </div>
    </form>
</div>