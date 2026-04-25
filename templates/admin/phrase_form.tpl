<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = ($mode === 'edit' ? $p('admin.phrase_edit_title') : $p('admin.phrase_create_title'));
$adminPage = 'languages';
</rax:php>

<div class="flex flex-col gap-6">
    <div class="flex items-center justify-between">
        <div>
            <h2 class="text-lg font-bold">
                <?= $mode === 'edit' ? $p('admin.phrase_edit_title') : $p('admin.phrase_create_title') ?></h2>
        </div>
        <a href="/admin/languages/phrases?lang=<?= (int) ($activeLangId ?? 1) ?>" class="btn btn-ghost btn-sm">
            <i class="fas fa-arrow-left mr-1"></i> <?= $p('admin.btn_back') ?>
        </a>
    </div>

    <rax:if is="isset($error)">
    <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($error) ?></div>
    </rax:if>

    <div class="card">
        <div class="card-body p-6">
            <form method="POST" action="/admin/languages/phrases/store">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

                <div class="flex flex-col gap-4">
                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_language') ?></label>
                        <select name="language_id" class="form-control">
                            <rax:foreach loop="$languages as $l">
                            <option value="<?= (int) $l['id'] ?>" <?= ($l['id'] ?? 0) == ($activeLangId ?? 1) ? 'selected' : '' ?>>
                                <?= htmlspecialchars($l['title'] ?? '') ?>
                            </option>
                            </rax:foreach>
                        </select>
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_key') ?> *</label>
                        <input type="text" name="title" required class="form-control"
                            value="<?= htmlspecialchars($phrase['title'] ?? '') ?>" placeholder="grup.anahtar_adi"
                            pattern="[a-z0-9][a-z0-9_.]{0,98}[a-z0-9]">
                        <span class="text-xs text-dim"><?= $p('admin.label_key_hint') ?></span>
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_phrase_text') ?> *</label>
                        <textarea name="phrase_text" required
                            class="form-control min-h-[100px]"><?= htmlspecialchars($phrase['phrase_text'] ?? '') ?></textarea>
                        <span class="text-xs text-dim"><?= $p('admin.label_phrase_text_hint') ?></span>
                    </div>

                    <label class="flex items-center gap-2 cursor-pointer">
                        <input type="checkbox" name="global_cache" value="1" <?= ($phrase['global_cache'] ?? 0) ? 'checked' : '' ?> class="form-checkbox">
                        <span class="text-sm"><?= $p('admin.label_global_cache') ?></span>
                    </label>
                </div>

                <div class="flex items-center gap-3 mt-6 pt-4 border-t border-[var(--color-border-dark)]">
                    <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i>
                        <?= $p('admin.btn_save') ?></button>
                    <a href="/admin/languages/phrases?lang=<?= (int) ($activeLangId ?? 1) ?>"
                        class="btn btn-ghost"><?= $p('admin.btn_cancel') ?></a>
                </div>
            </form>
        </div>
    </div>
</div>