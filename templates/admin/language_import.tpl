<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = $p('admin.import_title');
$adminPage = 'languages';
</rax:php>

<div class="flex flex-col gap-6">
    <div class="flex items-center justify-between">
        <div>
            <h2 class="text-lg font-bold"><?= $p('admin.import_title') ?></h2>
            <p class="text-xs text-dim mt-0.5"><?= $p('admin.import_subtitle') ?></p>
        </div>
        <a href="/admin/languages" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left mr-1"></i>
            <?= $p('admin.btn_back') ?></a>
    </div>

    <rax:if is="isset($error)">
    <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> <?= htmlspecialchars($error) ?></div>
    </rax:if>

    <div class="card">
        <div class="card-body p-6">
            <form method="POST" action="/admin/languages/import" enctype="multipart/form-data">
                <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

                <div class="flex flex-col gap-4">
                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_json_file') ?> *</label>
                        <input type="file" name="language_file" accept=".json" required class="form-control">
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_overwrite') ?></label>
                        <select name="overwrite_language_id" class="form-control">
                            <option value=""><?= $p('admin.label_overwrite_new') ?></option>
                            <rax:foreach loop="$languages as $l">
                            <option value="<?= (int) $l['id'] ?>">
                                <?= htmlspecialchars($l['title'] ?? '') ?>
                                (<?= htmlspecialchars($l['language_code'] ?? '') ?>)
                            </option>
                            </rax:foreach>
                        </select>
                        <span class="text-xs text-dim"><?= $p('admin.label_overwrite_hint') ?></span>
                    </div>

                    <div class="flex flex-col gap-1">
                        <label class="text-xs font-medium text-dim"><?= $p('admin.label_parent_import') ?></label>
                        <select name="parent_language_id" class="form-control">
                            <option value=""><?= $p('admin.label_parent_none') ?></option>
                            <rax:foreach loop="$languages as $l">
                            <option value="<?= (int) $l['id'] ?>">
                                <?= htmlspecialchars($l['title'] ?? '') ?>
                            </option>
                            </rax:foreach>
                        </select>
                    </div>
                </div>

                <div class="flex items-center gap-3 mt-6 pt-4 border-t border-[var(--color-border-dark)]">
                    <button type="submit" class="btn btn-primary"><i class="fas fa-upload mr-1"></i>
                        <?= $p('admin.btn_import') ?></button>
                    <a href="/admin/languages" class="btn btn-ghost"><?= $p('admin.btn_cancel') ?></a>
                </div>
            </form>
        </div>
    </div>

    <!-- Format Help -->
    <div class="card">
        <div class="card-header"><i class="fas fa-info-circle mr-1"></i> <?= $p('admin.import_json_format') ?></div>
        <div class="card-body p-4">
            <pre class="text-xs bg-black/30 p-3 rounded overflow-x-auto"><code>{
  "language": {
    "title": "Deutsch",
    "language_code": "de-DE",
    "text_direction": "ltr",
    "date_format": "d.m.Y H:i"
  },
  "phrases": [
    { "title": "core.home", "phrase_text": "Startseite" },
    { "title": "core.login", "phrase_text": "Anmelden" }
  ]
}</code></pre>
        </div>
    </div>
</div>