<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('thread_create_title') ?? 'Create New Thread'; </rax:php>

<rax:hook name="thread_create_above" />
<div class="flex gap-6">
    <!-- Main -->
    <div class="flex-1 max-w-4xl">
        <!-- Breadcrumb -->
        <?php if (!empty($node)): ?>
            <nav class="flex items-center gap-2 text-sm mb-6 rbs7-8c2f1735">
                <a href="/" class="no-underline rbs7-035cc887">
                    <?= $p('breadcrumb_home') ?>
                </a>
                <i class="fas fa-chevron-right rbs7-04117789"></i>
                <a href="/forums/<?= htmlspecialchars($forumSlug ?? '') ?>.<?= (int) ($forumId ?? 0) ?>" class="no-underline rbs7-035cc887"
                   >
                    <?= htmlspecialchars($forumName ?? '') ?>
                </a>
                <i class="fas fa-chevron-right rbs7-04117789"></i>
                <span class="rbs7-7bb0102d">
                    <?= $p('thread_create_title') ?>
                </span>
            </nav>
        <?php endif; ?>

        <div class="mb-6">
            <h1 class="text-2xl font-semibold mb-2 rbs7-7bb0102d">
                <?= $p('thread_create_title') ?>
            </h1>
            <?php if (!empty($forumName)): ?>
                <p class="rbs7-8c2f1735">
                    <?= $p('thread_create_in') ?>
                    <?= htmlspecialchars($forumName) ?>
                </p>
            <?php endif; ?>
        </div>

        <?php if (!empty($errors)): ?>
            <div class="rounded-xl p-4 mb-6 rbs7-f8f55e0d"
               >
                <?php foreach ((array) $errors as $err): ?>
                    <div class="flex items-center gap-2"><i class="fas fa-exclamation-circle rbs7-a7ceb264"></i>
                        <p class="text-sm rbs7-a7ceb264">
                            <?= htmlspecialchars($err) ?>
                        </p>
                    </div>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>

        <form action="<?= htmlspecialchars($formAction ?? '/thread/create') ?>" method="post"
            enctype="multipart/form-data" class="space-y-6">
            <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

            <!-- Forum Selector (when no specific forum) -->
            <?php if (empty($node) && !empty($forums)): ?>
                <div class="rounded-xl p-6 rbs7-b2d3daea">
                    <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                        <?= $p('thread_select_forum') ?>
                    </label>
                    <select name="forum_id" required class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                       >
                        <option value="">—
                            <?= $p('thread_select_forum') ?> —
                        </option>
                        <?php foreach ($forums as $f): ?>
                            <option value="<?= (int) $f['id'] ?>" <?= ($selectedForum ?? 0) == $f['id'] ? 'selected' : '' ?>>
                                <?= htmlspecialchars($f['title']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
            <?php endif; ?>

            <!-- Prefix Selector -->
            <?php if (!empty($availablePrefixes)): ?>
                <div class="rounded-xl p-6 rbs7-b2d3daea">
                    <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                        <?= $p('thread_prefix') ?>
                    </label>
                    <select name="prefix_id" class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                       >
                        <option value="0">
                            <?= $p('thread_no_prefix') ?>
                        </option>
                        <?php foreach ($availablePrefixes as $pfx): ?>
                            <option value="<?= (int) $pfx['id'] ?>" <?= ($selectedPrefixId ?? 0) == $pfx['id'] ? 'selected' : '' ?>>
                                <?= htmlspecialchars($pfx['title']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
            <?php endif; ?>

            <!-- Title -->
            <div class="rounded-xl p-6 rbs7-b2d3daea">
                <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                    <?= $p('thread_title_label') ?>
                </label>
                <input type="text" name="title" required value="<?= htmlspecialchars($old['title'] ?? '') ?>"
                    placeholder="<?= $p('thread_title_placeholder') ?>"
                    class="w-full h-12 px-4 rounded-lg text-base outline-none rbs7-c8793664"
                   
                    onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='var(--border)'">
            </div>

            <!-- Forum Type Hint -->
            <?php if (($forumType ?? 'discussion') === 'question'): ?>
                <div class="rounded-xl px-5 py-3 flex items-center gap-3 rbs7-0bfecd67"
                   >
                    <i class="fas fa-question-circle rbs7-8ab94bf2"></i>
                    <div>
                        <span class="text-sm font-semibold rbs7-6e17958f"><?= $p('thread_type_question') ?></span>
                        <p class="text-xs mt-0.5 rbs7-8c2f1735"><?= $p('thread_type_question_desc') ?></p>
                    </div>
                </div>
            <?php elseif (($forumType ?? 'discussion') === 'article'): ?>
                <div class="rounded-xl px-5 py-3 flex items-center gap-3 rbs7-0609664f"
                   >
                    <i class="fas fa-newspaper rbs7-a6510e5c"></i>
                    <div>
                        <span class="text-sm font-semibold rbs7-035cc887"><?= $p('thread_type_article') ?></span>
                        <p class="text-xs mt-0.5 rbs7-8c2f1735"><?= $p('thread_type_article_desc') ?></p>
                    </div>
                </div>
            <?php elseif (($forumType ?? 'discussion') === 'poll'): ?>
                <div class="rounded-xl px-5 py-3 flex items-center gap-3 rbs7-2ea6d697"
                   >
                    <i class="fas fa-poll rbs7-8b8a8228"></i>
                    <div>
                        <span class="text-sm font-semibold rbs7-65d174f2"><?= $p('thread_type_poll') ?></span>
                        <p class="text-xs mt-0.5 rbs7-8c2f1735"><?= $p('thread_type_poll_desc') ?></p>
                    </div>
                </div>
            <?php endif; ?>

            <!-- Content Editor -->
            <div class="rounded-xl overflow-hidden rbs7-b2d3daea"
               >
                <div class="p-6">
                    <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                        <?= $p('thread_content_label') ?>
                    </label>
                    <?php $bbcodeTextareaId = 'threadMessage'; ?>
                    <rax:include template="partials/bbcode_toolbar" />
                    <textarea class="rbs7-cb458930" name="message" id="threadMessage"
                        placeholder="<?= $p('thread_content_placeholder') ?>"
                        data-required="true"><?= htmlspecialchars($old['message'] ?? '') ?></textarea>
                </div>
            </div>

            <!-- Custom Fields -->
            <?php if (!empty($threadCustomFieldDefs)): ?>
                <div class="rounded-xl p-6 rbs7-b2d3daea">
                    <h3 class="font-semibold mb-4 rbs7-7bb0102d">
                        <?= $p('thread_custom_fields') ?>
                    </h3>
                    <?php foreach ($threadCustomFieldDefs as $cfKey => $cfData):
                        // Support both direct CustomField and wrapped {field, value}
                        if (is_array($cfData) && isset($cfData['field'])) {
                            $field = $cfData['field'];
                        } else {
                            $field = $cfData;
                        }
                        $cfId = $field->field_id ?? ($field->id ?? $cfKey);
                        $cfTitle = $field->title ?? '';
                        $cfDesc = $field->description ?? '';
                        $cfType = $field->field_type ?? 'textbox';
                        $cfRequired = $field->required ?? false;
                        $cfChoices = $field->field_choices ?? [];
                        $cfMaxLen = $field->max_length ?? 0;
                        $cfOldVal = $old['custom_field'][$cfId] ?? '';
                        $inputName = 'custom_field[' . htmlspecialchars($cfId) . ']';
                        ?>
                        <div class="mb-4">
                            <label class="block text-sm font-medium mb-1.5 rbs7-7bb0102d">
                                <?= htmlspecialchars($cfTitle) ?>
                                <?php if ($cfRequired): ?>
                                    <span class="rbs7-a7ceb264">*</span>
                                <?php endif; ?>
                            </label>
                            <?php if ($cfDesc): ?>
                                <p class="text-xs mb-2 rbs7-8c2f1735"><?= htmlspecialchars($cfDesc) ?></p>
                            <?php endif; ?>

                            <?php if ($cfType === 'textarea'): ?>
                                <textarea name="<?= $inputName ?>" rows="3" <?= $cfRequired ? 'required' : '' ?>
                                    <?= $cfMaxLen ? 'maxlength="' . $cfMaxLen . '"' : '' ?>
                                    class="w-full rounded-lg text-sm outline-none resize-y p-3 rbs7-c8793664"
                                   ><?= htmlspecialchars($cfOldVal) ?></textarea>

                            <?php elseif ($cfType === 'select'): ?>
                                <select name="<?= $inputName ?>" <?= $cfRequired ? 'required' : '' ?>
                                    class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                                   >
                                    <option value="">— <?= $p('thread_cf_select') ?> —</option>
                                    <?php foreach ($cfChoices as $ck => $cv): ?>
                                        <option value="<?= htmlspecialchars($ck) ?>" <?= $cfOldVal == $ck ? 'selected' : '' ?>>
                                            <?= htmlspecialchars($cv) ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>

                            <?php elseif ($cfType === 'radio'): ?>
                                <div class="flex flex-wrap gap-3 mt-1">
                                    <?php foreach ($cfChoices as $ck => $cv): ?>
                                        <label class="flex items-center gap-2 text-sm cursor-pointer rbs7-7bb0102d">
                                            <input type="radio" name="<?= $inputName ?>" value="<?= htmlspecialchars($ck) ?>"
                                                <?= $cfOldVal == $ck ? 'checked' : '' ?> <?= $cfRequired ? 'required' : '' ?>>
                                            <?= htmlspecialchars($cv) ?>
                                        </label>
                                    <?php endforeach; ?>
                                </div>

                            <?php elseif ($cfType === 'checkbox' || $cfType === 'multiselect'): ?>
                                <?php if ($cfType === 'multiselect'): ?>
                                    <select name="<?= $inputName ?>[]" multiple <?= $cfRequired ? 'required' : '' ?>
                                        class="w-full rounded-lg text-sm outline-none p-3 rbs7-34f8491e"
                                       >
                                        <?php foreach ($cfChoices as $ck => $cv): ?>
                                            <option value="<?= htmlspecialchars($ck) ?>"
                                                <?= (is_array($cfOldVal) && in_array($ck, $cfOldVal)) ? 'selected' : '' ?>>
                                                <?= htmlspecialchars($cv) ?>
                                            </option>
                                        <?php endforeach; ?>
                                    </select>
                                <?php else: ?>
                                    <div class="flex flex-wrap gap-3 mt-1">
                                        <?php foreach ($cfChoices as $ck => $cv): ?>
                                            <label class="flex items-center gap-2 text-sm cursor-pointer rbs7-7bb0102d">
                                                <input type="checkbox" name="<?= $inputName ?>[]" value="<?= htmlspecialchars($ck) ?>"
                                                    <?= (is_array($cfOldVal) && in_array($ck, $cfOldVal)) ? 'checked' : '' ?>>
                                                <?= htmlspecialchars($cv) ?>
                                            </label>
                                        <?php endforeach; ?>
                                    </div>
                                <?php endif; ?>

                            <?php elseif ($cfType === 'stars'): ?>
                                <div class="flex gap-1 mt-1" x-data="{ rating: <?= (int) $cfOldVal ?> }">
                                    <input type="hidden" name="<?= $inputName ?>" :value="rating">
                                    <?php for ($s = 1; $s <= 5; $s++): ?>
                                        <button type="button" @click="rating = <?= $s ?>"
                                            class="text-xl transition-colors rbs7-968c3e48"
                                            :style="rating >= <?= $s ?> ? 'color: var(--warning)' : 'color: var(--muted)'"
                                           >
                                            <i class="fas fa-star"></i>
                                        </button>
                                    <?php endfor; ?>
                                </div>

                            <?php else: ?>
                                <!-- textbox / bbcode / fallback -->
                                <input type="text" name="<?= $inputName ?>"
                                    value="<?= htmlspecialchars(is_string($cfOldVal) ? $cfOldVal : '') ?>"
                                    <?= $cfRequired ? 'required' : '' ?>
                                    <?= $cfMaxLen ? 'maxlength="' . $cfMaxLen . '"' : '' ?>
                                    class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                                   >
                            <?php endif; ?>
                        </div>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>

            <!-- Poll -->
            <?php if (($forumType ?? 'discussion') === 'poll'): ?>
                <!-- Poll-type forum: poll is required, shown expanded -->
                <div class="rounded-xl rbs7-b2d3daea"
                    x-data="pollBuilder()">
                    <div class="px-6 py-4 font-medium text-sm flex items-center gap-2 rbs7-ec2a219e"
                       >
                        <i class="fas fa-poll rbs7-65d174f2"></i>
                        <?= $p('thread_add_poll') ?>
                        <span class="text-xs px-2 py-0.5 rounded-full font-semibold rbs7-2641de35"
                           ><?= $p('thread_poll_required') ?></span>
                    </div>
                    <div class="px-6 pb-6 pt-4 space-y-5">
                        <!-- Poll Question -->
                        <div>
                            <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                                <?= $p('thread_poll_question') ?>
                            </label>
                            <input type="text" name="poll_question" required
                                placeholder="<?= $p('thread_poll_question_placeholder') ?>"
                                class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                               
                                onfocus="this.style.borderColor='var(--primary)'"
                                onblur="this.style.borderColor='var(--border)'">
                        </div>

                        <!-- Dynamic Poll Options -->
                        <div>
                            <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                                <?= $p('thread_poll_options') ?>
                            </label>
                            <div class="space-y-2">
                                <template x-for="(opt, idx) in options" :key="idx">
                                    <div class="flex items-center gap-2 group"
                                        x-transition:enter="transition ease-out duration-200"
                                        x-transition:enter-start="opacity-0 translate-y-1"
                                        x-transition:enter-end="opacity-100 translate-y-0">
                                        <span class="text-xs font-mono w-5 shrink-0 text-center rbs7-8c2f1735"
                                           
                                            x-text="idx + 1"></span>
                                        <input type="text" :name="'poll_responses[' + idx + ']'"
                                            x-model="options[idx]"
                                            :placeholder="'<?= $p('poll_option_placeholder') ?>' + ' ' + (idx + 1)"
                                            class="flex-1 h-10 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                                           
                                            onfocus="this.style.borderColor='var(--primary)'"
                                            onblur="this.style.borderColor='var(--border)'">
                                        <button type="button" @click="removeOption(idx)"
                                            x-show="options.length > 2"
                                            class="w-8 h-8 rounded-lg flex items-center justify-center text-xs transition-all rbs7-650b9f0e"
                                           
                                            @mouseenter="this.style.background='color-mix(in srgb, var(--danger) 10%, transparent)'; this.style.color='var(--danger)'; this.style.borderColor='var(--danger)'"
                                            @mouseleave="this.style.background='transparent'; this.style.color='var(--muted-foreground)'; this.style.borderColor='var(--border)'">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </template>
                            </div>
                            <button type="button" @click="addOption()"
                                x-show="options.length < 20"
                                class="mt-3 flex items-center gap-2 text-sm font-medium px-4 py-2 rounded-lg transition-all rbs7-a5c5445b"
                               
                                @mouseenter="this.style.background='color-mix(in srgb, var(--primary) 15%, transparent)'"
                                @mouseleave="this.style.background='color-mix(in srgb, var(--primary) 8%, transparent)'">
                                <i class="fas fa-plus"></i>
                                <?= $p('poll_add_option') ?>
                            </button>
                            <p class="text-xs mt-2 rbs7-8c2f1735"
                                x-show="options.length >= 20">
                                <?= $p('poll_max_options_reached') ?>
                            </p>
                        </div>

                        <!-- Poll Settings (collapsible) -->
                        <details class="rounded-lg rbs7-b63f2eca">
                            <summary class="px-4 py-3 cursor-pointer text-sm font-medium flex items-center gap-2 rbs7-7bb0102d"
                               >
                                <i class="fas fa-cog rbs7-8c2f1735"></i>
                                <?= $p('poll_settings') ?>
                            </summary>
                            <div class="px-4 pb-4 space-y-4 rbs7-accfabec">
                                <!-- Max Votes -->
                                <div class="flex items-center justify-between pt-4">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_max_votes') ?></span>
                                        <p class="text-xs rbs7-8c2f1735"><?= $p('poll_max_votes_desc') ?></p>
                                    </div>
                                    <input type="number" name="poll_max_votes" value="1" min="1" :max="options.length"
                                        class="w-16 h-9 px-3 rounded-lg text-sm text-center outline-none rbs7-c8793664"
                                       >
                                </div>
                                <!-- Public Votes -->
                                <div class="flex items-center justify-between">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_public_votes') ?></span>
                                        <p class="text-xs rbs7-8c2f1735"><?= $p('poll_public_votes_desc') ?></p>
                                    </div>
                                    <label class="relative inline-flex items-center cursor-pointer">
                                        <input type="hidden" name="poll_public" value="0">
                                        <input type="checkbox" name="poll_public" value="1" class="sr-only peer">
                                        <div class="w-10 h-5 rounded-full transition-colors peer-checked:after:translate-x-5 after:content-[''] after:absolute after:top-0.5 after:left-[2px] after:rounded-full after:h-4 after:w-4 after:transition-all rbs7-3deb62f7"
                                           
                                            onclick="this.style.background=this.previousElementSibling.checked?'var(--muted)':'var(--primary)'; this.previousElementSibling.checked=!this.previousElementSibling.checked"
                                            x-data x-init="$el.style.background=$el.previousElementSibling.checked?'var(--primary)':'var(--muted)'">
                                            <div class="absolute top-0.5 left-[2px] w-4 h-4 rounded-full transition-transform rbs7-3db7e67e"
                                               
                                                :style="$el.parentElement.previousElementSibling.checked ? 'transform:translateX(20px)' : ''"></div>
                                        </div>
                                    </label>
                                </div>
                                <!-- Change Vote -->
                                <div class="flex items-center justify-between">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_change_vote') ?></span>
                                        <p class="text-xs rbs7-8c2f1735"><?= $p('poll_change_vote_desc') ?></p>
                                    </div>
                                    <label class="relative inline-flex items-center cursor-pointer">
                                        <input type="hidden" name="poll_change_vote" value="0">
                                        <input type="checkbox" name="poll_change_vote" value="1" checked class="sr-only peer">
                                        <div class="rax-toggle w-10 h-5 rounded-full peer" x-data
                                            x-init="$el.style.background=$el.previousElementSibling.checked?'var(--primary)':'var(--muted)'"
                                            @click="let cb=$el.previousElementSibling; cb.checked=!cb.checked; $el.style.background=cb.checked?'var(--primary)':'var(--muted)'">
                                            <div class="absolute top-0.5 left-[2px] w-4 h-4 rounded-full transition-transform rbs7-3db7e67e"
                                               ></div>
                                        </div>
                                    </label>
                                </div>
                                <!-- View Results Without Voting -->
                                <div class="flex items-center justify-between">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_view_results_unvoted') ?></span>
                                        <p class="text-xs rbs7-8c2f1735"><?= $p('poll_view_results_unvoted_desc') ?></p>
                                    </div>
                                    <label class="relative inline-flex items-center cursor-pointer">
                                        <input type="hidden" name="poll_view_results_unvoted" value="0">
                                        <input type="checkbox" name="poll_view_results_unvoted" value="1" checked class="sr-only peer">
                                        <div class="rax-toggle w-10 h-5 rounded-full peer" x-data
                                            x-init="$el.style.background=$el.previousElementSibling.checked?'var(--primary)':'var(--muted)'"
                                            @click="let cb=$el.previousElementSibling; cb.checked=!cb.checked; $el.style.background=cb.checked?'var(--primary)':'var(--muted)'">
                                            <div class="absolute top-0.5 left-[2px] w-4 h-4 rounded-full transition-transform rbs7-3db7e67e"
                                               ></div>
                                        </div>
                                    </label>
                                </div>
                                <!-- Allow "Other" Option -->
                                <div class="flex items-center justify-between">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_allow_other') ?></span>
                                        <p class="text-xs rbs7-8c2f1735"><?= $p('poll_allow_other_desc') ?></p>
                                    </div>
                                    <label class="relative inline-flex items-center cursor-pointer">
                                        <input type="hidden" name="poll_allow_other" value="0">
                                        <input type="checkbox" name="poll_allow_other" value="1" class="sr-only peer">
                                        <div class="rax-toggle w-10 h-5 rounded-full peer" x-data
                                            x-init="$el.style.background=$el.previousElementSibling.checked?'var(--primary)':'var(--muted)'"
                                            @click="let cb=$el.previousElementSibling; cb.checked=!cb.checked; $el.style.background=cb.checked?'var(--primary)':'var(--muted)'">
                                            <div class="absolute top-0.5 left-[2px] w-4 h-4 rounded-full transition-transform rbs7-3db7e67e"
                                               ></div>
                                        </div>
                                    </label>
                                </div>
                                <!-- Require Vote to Reply -->
                                <div class="flex items-center justify-between">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_require_vote_to_reply') ?></span>
                                        <p class="text-xs rbs7-8c2f1735"><?= $p('poll_require_vote_to_reply_desc') ?></p>
                                    </div>
                                    <label class="relative inline-flex items-center cursor-pointer">
                                        <input type="hidden" name="poll_require_vote" value="0">
                                        <input type="checkbox" name="poll_require_vote" value="1" class="sr-only peer">
                                        <div class="rax-toggle w-10 h-5 rounded-full peer" x-data
                                            x-init="$el.style.background=$el.previousElementSibling.checked?'var(--primary)':'var(--muted)'"
                                            @click="let cb=$el.previousElementSibling; cb.checked=!cb.checked; $el.style.background=cb.checked?'var(--primary)':'var(--muted)'">
                                            <div class="absolute top-0.5 left-[2px] w-4 h-4 rounded-full transition-transform rbs7-3db7e67e"
                                               ></div>
                                        </div>
                                    </label>
                                </div>
                                <!-- Close Date -->
                                <div class="flex items-center justify-between">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_close_date') ?></span>
                                        <p class="text-xs rbs7-8c2f1735"><?= $p('poll_close_date_desc') ?></p>
                                    </div>
                                    <input type="datetime-local" name="poll_close_date"
                                        class="h-9 px-3 rounded-lg text-sm outline-none rbs7-c8793664"
                                       >
                                </div>
                            </div>
                        </details>
                    </div>
                </div>
            <?php elseif (($forumType ?? 'discussion') === 'discussion'): ?>
                <!-- Discussion forum: optional poll in collapsible -->
                <details class="rounded-xl rbs7-b2d3daea">
                    <summary class="px-6 py-4 cursor-pointer font-medium text-sm rbs7-7bb0102d">
                        <i class="fas fa-poll mr-2 rbs7-035cc887"></i>
                        <?= $p('thread_add_poll') ?>
                    </summary>
                    <div class="px-6 pb-6 space-y-5 rbs7-837c4e0f" x-data="pollBuilder()">
                        <!-- Poll Question -->
                        <div>
                            <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                                <?= $p('thread_poll_question') ?>
                            </label>
                            <input type="text" name="poll_question"
                                placeholder="<?= $p('thread_poll_question_placeholder') ?>"
                                class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                               
                                onfocus="this.style.borderColor='var(--primary)'"
                                onblur="this.style.borderColor='var(--border)'">
                        </div>

                        <!-- Dynamic Poll Options -->
                        <div>
                            <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                                <?= $p('thread_poll_options') ?>
                            </label>
                            <div class="space-y-2">
                                <template x-for="(opt, idx) in options" :key="idx">
                                    <div class="flex items-center gap-2">
                                        <span class="text-xs font-mono w-5 shrink-0 text-center rbs7-8c2f1735"
                                           
                                            x-text="idx + 1"></span>
                                        <input type="text" :name="'poll_responses[' + idx + ']'"
                                            x-model="options[idx]"
                                            :placeholder="'<?= $p('poll_option_placeholder') ?>' + ' ' + (idx + 1)"
                                            class="flex-1 h-10 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                                           
                                            onfocus="this.style.borderColor='var(--primary)'"
                                            onblur="this.style.borderColor='var(--border)'">
                                        <button type="button" @click="removeOption(idx)"
                                            x-show="options.length > 2"
                                            class="w-8 h-8 rounded-lg flex items-center justify-center text-xs transition-all rbs7-650b9f0e"
                                           
                                            @mouseenter="this.style.background='color-mix(in srgb, var(--danger) 10%, transparent)'; this.style.color='var(--danger)'"
                                            @mouseleave="this.style.background='transparent'; this.style.color='var(--muted-foreground)'">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </template>
                            </div>
                            <button type="button" @click="addOption()"
                                x-show="options.length < 20"
                                class="mt-3 flex items-center gap-2 text-sm font-medium px-4 py-2 rounded-lg transition-all rbs7-a5c5445b"
                               
                                @mouseenter="this.style.background='color-mix(in srgb, var(--primary) 15%, transparent)'"
                                @mouseleave="this.style.background='color-mix(in srgb, var(--primary) 8%, transparent)'">
                                <i class="fas fa-plus"></i>
                                <?= $p('poll_add_option') ?>
                            </button>
                        </div>

                        <!-- Poll Settings (collapsible) -->
                        <details class="rounded-lg rbs7-b63f2eca">
                            <summary class="px-4 py-3 cursor-pointer text-sm font-medium flex items-center gap-2 rbs7-7bb0102d"
                               >
                                <i class="fas fa-cog rbs7-8c2f1735"></i>
                                <?= $p('poll_settings') ?>
                            </summary>
                            <div class="px-4 pb-4 space-y-4 rbs7-accfabec">
                                <!-- Max Votes -->
                                <div class="flex items-center justify-between pt-4">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_max_votes') ?></span>
                                        <p class="text-xs rbs7-8c2f1735"><?= $p('poll_max_votes_desc') ?></p>
                                    </div>
                                    <input type="number" name="poll_max_votes" value="1" min="1" :max="options.length"
                                        class="w-16 h-9 px-3 rounded-lg text-sm text-center outline-none rbs7-c8793664"
                                       >
                                </div>
                                <!-- Public Votes -->
                                <div class="flex items-center justify-between">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_public_votes') ?></span>
                                    </div>
                                    <label class="relative inline-flex items-center cursor-pointer">
                                        <input type="hidden" name="poll_public" value="0">
                                        <input type="checkbox" name="poll_public" value="1" class="sr-only peer">
                                        <div class="rax-toggle w-10 h-5 rounded-full peer" x-data
                                            x-init="$el.style.background=$el.previousElementSibling.checked?'var(--primary)':'var(--muted)'"
                                            @click="let cb=$el.previousElementSibling; cb.checked=!cb.checked; $el.style.background=cb.checked?'var(--primary)':'var(--muted)'">
                                            <div class="absolute top-0.5 left-[2px] w-4 h-4 rounded-full transition-transform rbs7-3db7e67e"
                                               ></div>
                                        </div>
                                    </label>
                                </div>
                                <!-- Change Vote -->
                                <div class="flex items-center justify-between">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_change_vote') ?></span>
                                    </div>
                                    <label class="relative inline-flex items-center cursor-pointer">
                                        <input type="hidden" name="poll_change_vote" value="0">
                                        <input type="checkbox" name="poll_change_vote" value="1" checked class="sr-only peer">
                                        <div class="rax-toggle w-10 h-5 rounded-full peer" x-data
                                            x-init="$el.style.background=$el.previousElementSibling.checked?'var(--primary)':'var(--muted)'"
                                            @click="let cb=$el.previousElementSibling; cb.checked=!cb.checked; $el.style.background=cb.checked?'var(--primary)':'var(--muted)'">
                                            <div class="absolute top-0.5 left-[2px] w-4 h-4 rounded-full transition-transform rbs7-3db7e67e"
                                               ></div>
                                        </div>
                                    </label>
                                </div>
                                <!-- Close Date -->
                                <div class="flex items-center justify-between">
                                    <div>
                                        <span class="text-sm font-medium rbs7-7bb0102d"><?= $p('poll_close_date') ?></span>
                                    </div>
                                    <input type="datetime-local" name="poll_close_date"
                                        class="h-9 px-3 rounded-lg text-sm outline-none rbs7-c8793664"
                                       >
                                </div>
                            </div>
                        </details>
                    </div>
                </details>
            <?php endif; ?>

            <!-- Poll Builder Alpine Component -->
            <?php if (($forumType ?? 'discussion') === 'poll' || ($forumType ?? 'discussion') === 'discussion'): ?>
            <script>
            function pollBuilder() {
                return {
                    options: ['', ''],
                    addOption() {
                        if (this.options.length < 20) this.options.push('');
                    },
                    removeOption(idx) {
                        if (this.options.length > 2) this.options.splice(idx, 1);
                    }
                };
            }
            </script>

            <style>
            .rax-toggle { position: relative; cursor: pointer; transition: background 0.2s; }
            .rax-toggle > div { position: absolute; top: 2px; left: 2px; width: 16px; height: 16px; border-radius: 9999px; transition: transform 0.2s cubic-bezier(.4,0,.2,1); background: #fff; box-shadow: 0 1px 3px rgba(0,0,0,.2); }
            input.sr-only:checked + .rax-toggle > div { transform: translateX(20px); }
            input.sr-only:checked + .rax-toggle { background: var(--primary) !important; }
            </style>
            <?php endif; ?>

            <rax:hook name="thread_create_form_after" />

            <!-- Actions -->
            <div class="flex items-center justify-between rounded-xl p-6 rbs7-b2d3daea"
               >
                <a href="<?= !empty($forumSlug) ? '/forums/' . htmlspecialchars($forumSlug) . '.' . (int) $forumId : '/' ?>"
                    class="btn text-sm rbs7-498a8d77"
                   >
                    <?= $p('thread_create_cancel') ?>
                </a>
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-paper-plane mr-1.5"></i>
                    <?= $p('thread_create_submit') ?>
                </button>
            </div>
        </form>
    </div>

    <!-- Sidebar -->
    <aside class="w-64 shrink-0 hidden lg:block space-y-6">
        <div class="rounded-xl p-5 rbs7-b2d3daea">
            <h3 class="font-semibold text-sm mb-4 rbs7-7bb0102d">
                📝
                <?= $p('thread_posting_guidelines') ?>
            </h3>
            <ul class="text-sm space-y-2 rbs7-8c2f1735">
                <li>•
                    <?= $p('thread_guideline_1') ?>
                </li>
                <li>•
                    <?= $p('thread_guideline_2') ?>
                </li>
                <li>•
                    <?= $p('thread_guideline_3') ?>
                </li>
                <li>•
                    <?= $p('thread_guideline_4') ?>
                </li>
                <li>•
                    <?= $p('thread_guideline_5') ?>
                </li>
            </ul>
        </div>

        <div class="rounded-xl p-5 rbs7-b2d3daea">
            <h3 class="font-semibold text-sm mb-4 rbs7-7bb0102d">
                <?= $p('thread_formatting_help') ?>
            </h3>
            <div class="text-sm space-y-2">
                <div><code class="px-1.5 py-0.5 rounded text-xs rbs7-3deb62f7">[b]bold[/b]</code>
                    <span class="ml-2 rbs7-8c2f1735">→ <strong>bold</strong></span></div>
                <div><code class="px-1.5 py-0.5 rounded text-xs rbs7-3deb62f7">[i]italic[/i]</code>
                    <span class="ml-2 rbs7-8c2f1735">→ <em>italic</em></span></div>
                <div><code class="px-1.5 py-0.5 rounded text-xs rbs7-3deb62f7"
                       >[url]link[/url]</code> <span class="ml-2 rbs7-8c2f1735"
                       >→ link</span></div>
            </div>
        </div>
    </aside>
</div>