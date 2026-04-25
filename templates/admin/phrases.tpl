<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = $p('admin.phrase_title');
$adminPage = 'languages';
</rax:php>

<div class="flex flex-col gap-6">
    <div class="flex items-center justify-between">
        <div>
            <h2 class="text-lg font-bold"><?= $p('admin.phrase_title') ?></h2>
            <p class="text-xs text-dim mt-0.5"><?= $p('admin.phrase_subtitle') ?></p>
        </div>
        <div class="flex gap-2">
            <a href="/admin/languages/phrases/create?lang=<?= (int) ($activeLangId ?? 1) ?>" class="btn btn-primary btn-sm">
                <i class="fas fa-plus mr-1"></i> <?= $p('admin.phrase_new') ?>
            </a>
            <a href="/admin/languages" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin.phrase_languages') ?></a>
        </div>
    </div>

    <rax:if is="isset($_GET['saved'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.phrase_saved') ?></div>
    </rax:if>
    <rax:if is="isset($_GET['created'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.phrase_created') ?></div>
    </rax:if>
    <rax:if is="isset($_GET['deleted'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.phrase_deleted') ?></div>
    </rax:if>
    <rax:if is="isset($_GET['imported'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.phrase_imported') ?></div>
    </rax:if>

    <!-- Filters -->
    <div class="card">
        <div class="card-body p-4">
            <form method="GET" action="/admin/languages/phrases" class="flex flex-wrap items-end gap-3">
                <div class="flex flex-col gap-1">
                    <label class="text-xs font-medium text-dim"><?= $p('admin.label_language') ?></label>
                    <select name="lang" class="form-control text-sm" onchange="this.form.submit()">
                        <rax:foreach loop="$languages as $lang">
                        <option value="<?= (int) $lang['id'] ?>" <?= ($lang['id'] ?? 0) == ($activeLangId ?? 1) ? 'selected' : '' ?>>
                            <?= htmlspecialchars($lang['title'] ?? '') ?> (<?= htmlspecialchars($lang['language_code'] ?? '') ?>)
                        </option>
                        </rax:foreach>
                    </select>
                </div>

                <div class="flex flex-col gap-1">
                    <label class="text-xs font-medium text-dim"><?= $p('admin.label_group') ?></label>
                    <select name="group" class="form-control text-sm">
                        <option value=""><?= $p('admin.label_all') ?></option>
                        <rax:foreach loop="$groups as $g">
                        <option value="<?= htmlspecialchars($g['group_name'] ?? '') ?>"
                            <?= ($g['group_name'] ?? '') === ($activeGroup ?? '') ? 'selected' : '' ?>>
                            <?= htmlspecialchars(ucfirst((string) ($g['group_name'] ?? ''))) ?>
                            (<?= (int) ($g['phrase_count'] ?? 0) ?>)
                        </option>
                        </rax:foreach>
                    </select>
                </div>

                <div class="flex flex-col gap-1 flex-1 min-w-[200px]">
                    <label class="text-xs font-medium text-dim"><?= $p('admin.label_search') ?></label>
                    <input type="text" name="q" value="<?= htmlspecialchars($search ?? '') ?>" class="form-control text-sm"
                        placeholder="<?= $p('admin.label_search_ph') ?>">
                </div>

                <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-search"></i> <?= $p('admin.btn_filter') ?></button>
            </form>
        </div>
    </div>

    <!-- Phrases Table -->
    <div class="card">
        <div class="card-header flex items-center justify-between">
            <span><i class="fas fa-language mr-1"></i> <?= $p('admin.lang_phrases') ?> — <?= htmlspecialchars($language['title'] ?? '') ?></span>
            <span class="badge badge-primary"><?= count($phrases ?? []) ?> / <?= (int) ($phraseCount ?? 0) ?></span>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim w-1/3"><?= $p('admin.col_key') ?></th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim"><?= $p('admin.col_text') ?></th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim w-24"><?= $p('admin.col_action') ?></th>
                    </tr>
                </thead>
                <tbody>
                    <rax:if is="isset($phrases) && count($phrases) > 0">
                    <rax:foreach loop="$phrases as $phrase">
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-white/5 transition-colors"
                        x-data="{ editing: false }">
                        <td class="px-4 py-3">
                            <code class="text-xs bg-white/10 px-1.5 py-0.5 rounded"><?= htmlspecialchars($phrase['title'] ?? '') ?></code>
                        </td>
                        <td class="px-4 py-3">
                            <span x-show="!editing" class="text-sm">
                                <?= htmlspecialchars(mb_strimwidth($phrase['phrase_text'] ?? '', 0, 120, '...')) ?>
                            </span>
                            <form x-show="editing" x-cloak method="POST" action="/admin/languages/save-phrase" class="flex gap-2">
                                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <input type="hidden" name="language_id" value="<?= (int) ($activeLangId ?? 1) ?>">
                                <input type="hidden" name="key" value="<?= htmlspecialchars($phrase['title'] ?? '') ?>">
                                <textarea name="text" class="form-control text-sm flex-1 min-h-[60px]"><?= htmlspecialchars($phrase['phrase_text'] ?? '') ?></textarea>
                                <div class="flex flex-col gap-1">
                                    <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-save"></i></button>
                                    <button type="button" @click="editing = false" class="btn btn-ghost btn-sm"><i class="fas fa-times"></i></button>
                                </div>
                            </form>
                        </td>
                        <td class="px-4 py-3 text-center">
                            <div class="flex justify-center gap-1">
                                <button @click="editing = !editing" class="btn btn-ghost btn-sm btn-icon" title="<?= $p('admin.lang_edit') ?>">
                                    <i class="fas fa-pen text-xs"></i>
                                </button>
                                <form method="POST" action="/admin/languages/phrases/<?= (int) ($phrase['phrase_id'] ?? 0) ?>/delete"
                                    class="inline"  onsubmit="event.preventDefault();raxConfirm('<?= $p('admin.phrase_delete_confirm') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                    <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <button type="submit" class="btn btn-ghost btn-sm btn-icon text-red-400" title="<?= $p('admin.lang_delete') ?>">
                                        <i class="fas fa-trash text-xs"></i>
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                    </rax:foreach>
                    <rax:else />
                    <tr>
                        <td colspan="3" class="px-4 py-8 text-center text-dim">
                            <i class="fas fa-inbox text-2xl mb-2"></i>
                            <p class="text-sm"><?= $p('admin.phrase_none') ?></p>
                        </td>
                    </tr>
                    </rax:if>
                </tbody>
            </table>
        </div>
    </div>
</div>
