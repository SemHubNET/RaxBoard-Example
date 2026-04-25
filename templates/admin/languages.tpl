<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = $p('admin.lang_title');
$adminPage = 'languages';
</rax:php>

<div class="flex flex-col gap-6">
    <!-- Page Header -->
    <div class="flex items-center justify-between">
        <div>
            <h2 class="text-lg font-bold"><?= $p('admin.lang_title') ?></h2>
            <p class="text-xs text-dim mt-0.5"><?= $p('admin.lang_subtitle') ?></p>
        </div>
        <div class="flex gap-2">
            <a href="/admin/languages/create" class="btn btn-primary btn-sm"><i class="fas fa-plus mr-1"></i>
                <?= $p('admin.lang_new') ?></a>
            <a href="/admin/languages/phrases" class="btn btn-secondary btn-sm"><i class="fas fa-language mr-1"></i>
                <?= $p('admin.lang_phrases') ?></a>
            <a href="/admin/languages/compare" class="btn btn-secondary btn-sm"><i class="fas fa-columns mr-1"></i>
                <?= $p('admin.lang_compare') ?></a>
            <a href="/admin/languages/import" class="btn btn-secondary btn-sm"><i class="fas fa-upload mr-1"></i>
                <?= $p('admin.lang_import') ?></a>
            <form method="POST" action="/admin/languages/rebuild" class="inline">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                <button type="submit" class="btn btn-ghost btn-sm"><i class="fas fa-sync-alt mr-1"></i>
                    <?= $p('admin.lang_cache_rebuild') ?></button>
            </form>
        </div>
    </div>

    <!-- Flash Messages -->
    <rax:if is="isset($_GET['created'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.lang_created') ?></div>
    </rax:if>
    <rax:if is="isset($_GET['updated'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.lang_updated') ?></div>
    </rax:if>
    <rax:if is="isset($_GET['deleted'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.lang_deleted') ?></div>
    </rax:if>
    <rax:if is="isset($_GET['rebuilt'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.lang_cache_rebuilt') ?></div>
    </rax:if>
    <rax:if is="isset($_GET['default_set'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.lang_default_set') ?></div>
    </rax:if>
    <rax:if is="isset($_GET['toggled'])">
    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $p('admin.lang_toggled') ?></div>
    </rax:if>
    <rax:if is="isset($_GET['error'])">
    <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($_GET['error']) ?>
    </div>
    </rax:if>

    <!-- Languages Table -->
    <div class="card">
        <div class="card-header flex items-center justify-between">
            <span><i class="fas fa-globe mr-1"></i> <?= $p('admin.lang_registered') ?></span>
            <span class="badge badge-primary"><?= count($languages ?? []) ?></span>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim w-12"><?= $p('admin.col_id') ?>
                        </th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim"><?= $p('admin.col_lang_name') ?>
                        </th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-dim"><?= $p('admin.col_code') ?></th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                            <?= $p('admin.col_direction') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim"><?= $p('admin.col_default') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                            <?= $p('admin.col_selectable') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim">
                            <?= $p('admin.col_phrases') ?>
                        </th>
                        <th class="px-4 py-3 text-center text-xs font-semibold text-dim w-48">
                            <?= $p('admin.col_actions') ?>
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <rax:foreach loop="$languages as $lang">
                    <tr class="border-b border-[var(--color-border-dark)] hover:bg-white/5 transition-colors">
                        <td class="px-4 py-3 text-dim"><?= (int) $lang['id'] ?></td>
                        <td class="px-4 py-3 font-medium">
                            <?= htmlspecialchars($lang['title'] ?? '') ?>
                            <rax:if is="$lang['parent_id'] ?? null">
                            <span class="text-xs text-dim ml-1">(<?= $p('admin.lang_child') ?>)</span>
                            </rax:if>
                        </td>
                        <td class="px-4 py-3">
                            <code
                                class="text-xs bg-white/10 px-1.5 py-0.5 rounded"><?= htmlspecialchars($lang['language_code'] ?? '') ?></code>
                        </td>
                        <td class="px-4 py-3 text-center">
                            <span
                                class="badge <?= ($lang['text_direction'] ?? 'ltr') === 'rtl' ? 'badge-warning' : 'badge-primary' ?>">
                                <?= strtoupper($lang['text_direction'] ?? 'ltr') ?>
                            </span>
                        </td>
                        <td class="px-4 py-3 text-center">
                            <rax:if is="$lang['is_default'] ?? false">
                            <span class="text-green-400"><i class="fas fa-star"></i></span>
                            <rax:else />
                            <form method="POST" action="/admin/languages/set-default" class="inline">
                                <input type="hidden" name="_csrf_token"
                                    value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <input type="hidden" name="language_id" value="<?= (int) $lang['id'] ?>">
                                <button type="submit" class="text-dim hover:text-primary transition-colors"
                                    title="<?= $p('admin.lang_set_default') ?>">
                                    <i class="far fa-star"></i>
                                </button>
                            </form>
                            </rax:if>
                        </td>
                        <td class="px-4 py-3 text-center">
                            <form method="POST" action="/admin/languages/<?= (int) $lang['id'] ?>/toggle-selectable"
                                class="inline">
                                <input type="hidden" name="_csrf_token"
                                    value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                <button type="submit"
                                    class="<?= ($lang['user_selectable'] ?? true) ? 'text-green-400' : 'text-dim' ?> hover:text-primary transition-colors"
                                    title="<?= $p('admin.lang_toggle_selectable') ?>">
                                    <i
                                        class="fas <?= ($lang['user_selectable'] ?? true) ? 'fa-check' : 'fa-times' ?>"></i>
                                </button>
                            </form>
                        </td>
                        <td class="px-4 py-3 text-center">
                            <a href="/admin/languages/phrases?lang=<?= (int) $lang['id'] ?>"
                                class="badge badge-primary">
                                <?= (int) ($phraseCounts[(int) $lang['id']] ?? 0) ?>
                            </a>
                        </td>
                        <td class="px-4 py-3 text-center">
                            <div class="flex justify-center gap-1">
                                <a href="/admin/languages/phrases?lang=<?= (int) $lang['id'] ?>"
                                    class="btn btn-ghost btn-sm btn-icon" title="<?= $p('admin.lang_phrases') ?>">
                                    <i class="fas fa-language text-xs"></i>
                                </a>
                                <a href="/admin/languages/<?= (int) $lang['id'] ?>/edit"
                                    class="btn btn-ghost btn-sm btn-icon" title="<?= $p('admin.lang_edit') ?>">
                                    <i class="fas fa-pen text-xs"></i>
                                </a>
                                <a href="/admin/languages/<?= (int) $lang['id'] ?>/export"
                                    class="btn btn-ghost btn-sm btn-icon" title="<?= $p('admin.lang_export') ?>">
                                    <i class="fas fa-download text-xs"></i>
                                </a>
                                <rax:if is="!($lang['is_default'] ?? false)">
                                <form method="POST" action="/admin/languages/<?= (int) $lang['id'] ?>/delete"
                                    class="inline"  onsubmit="event.preventDefault();raxConfirm('<?= $p('admin.lang_delete_confirm') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                                    <input type="hidden" name="_csrf_token"
                                        value="<?= htmlspecialchars($csrf_token ?? '') ?>">
                                    <button type="submit" class="btn btn-ghost btn-sm btn-icon text-red-400"
                                        title="<?= $p('admin.lang_delete') ?>">
                                        <i class="fas fa-trash text-xs"></i>
                                    </button>
                                </form>
                                </rax:if>
                            </div>
                        </td>
                    </tr>
                    </rax:foreach>
                </tbody>
            </table>
        </div>
    </div>
</div>