<rax:extends template="admin/layout" />

<rax:php>
$isEdit = !empty($trophy);
$pageTitle = $isEdit ? $p('admin_trophies_edit') : $p('admin_trophies_create');
$adminPage = 'trophies';
</rax:php>

<div class="mb-6">
    <h1 class="text-xl font-bold">
        <?= $pageTitle ?>
    </h1>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-6">
    <form method="post" action="/admin/trophies/save">
        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
        <rax:if is="$isEdit">
        <input type="hidden" name="trophy_id" value="<?= (int) $trophy['id'] ?>" />
        </rax:if>

        <div class="space-y-4">
            <div>
                <label class="block text-sm font-medium mb-1">
                    <?= $p('admin_trophies_name') ?>
                </label>
                <input type="text" name="title" value="<?= $e($trophy['title'] ?? '') ?>"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-4 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]"
                    required />
            </div>

            <div>
                <label class="block text-sm font-medium mb-1">
                    <?= $p('admin_trophies_description') ?>
                </label>
                <textarea name="description" rows="3"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-4 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]"><?= $e($trophy['description'] ?? '') ?></textarea>
            </div>

            <div>
                <label class="block text-sm font-medium mb-1">
                    <?= $p('admin_trophies_points') ?>
                </label>
                <input type="number" name="points" value="<?= (int) ($trophy['trophy_points'] ?? 0) ?>" min="0"
                    class="w-full bg-[var(--color-dark-input)] border border-[var(--color-border-dark)] rounded-lg px-4 py-2 text-sm focus:outline-none focus:border-[var(--color-accent)]" />
            </div>

            <div class="flex items-center gap-2">
                <input type="checkbox" name="enabled" value="1" id="trophy_enabled" <?= !empty($trophy['enabled']) || !$isEdit ? 'checked' : '' ?> class="rounded border-[var(--color-border-dark)]" />
                <label for="trophy_enabled" class="text-sm">
                    <?= $p('admin_enabled') ?>
                </label>
            </div>
        </div>

        <div class="flex gap-3 mt-6">
            <button type="submit" class="btn btn-primary text-sm px-6 py-2 rounded-lg">
                <i class="fas fa-save mr-1"></i>
                <?= $p('admin_save') ?>
            </button>
            <a href="/admin/trophies" class="btn btn-secondary text-sm px-6 py-2 rounded-lg">
                <?= $p('admin_cancel') ?>
            </a>
        </div>
    </form>
</div>