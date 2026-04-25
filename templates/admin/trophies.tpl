<rax:extends template="admin/layout" />

<rax:php> $pageTitle = $p('admin_trophies_title'); $adminPage = 'trophies'; </rax:php>

<div class="flex items-center justify-between mb-6">
    <h1 class="text-xl font-bold">
        <?= $p('admin_trophies_title') ?>
    </h1>
    <a href="/admin/trophies/create" class="btn btn-primary text-sm px-4 py-2 rounded-lg">
        <i class="fas fa-plus mr-1"></i>
        <?= $p('admin_trophies_create') ?>
    </a>
</div>

<rax:if is="empty($trophies)">
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-8 text-center">
    <i class="fas fa-trophy text-3xl text-dim mb-3"></i>
    <p class="text-dim text-sm">
        <?= $p('admin_trophies_no_trophies') ?>
    </p>
</div>
<rax:else />
<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl overflow-hidden">
    <table class="w-full text-sm">
        <thead>
            <tr class="border-b border-[var(--color-border-dark)] text-left text-dim text-xs uppercase">
                <th class="px-4 py-3">ID</th>
                <th class="px-4 py-3">
                    <?= $p('admin_trophies_name') ?>
                </th>
                <th class="px-4 py-3">
                    <?= $p('admin_trophies_points') ?>
                </th>
                <th class="px-4 py-3">
                    <?= $p('admin_trophies_status') ?>
                </th>
                <th class="px-4 py-3 text-right">
                    <?= $p('admin_actions') ?>
                </th>
            </tr>
        </thead>
        <tbody>
            <rax:foreach loop="$trophies as $trophy">
            <tr class="border-b border-[var(--color-border-dark)] hover:bg-[var(--color-dark-hover)]">
                <td class="px-4 py-3 text-dim">
                    <?= (int) $trophy['id'] ?>
                </td>
                <td class="px-4 py-3">
                    <div class="font-medium">
                        <?= $e($trophy['title']) ?>
                    </div>
                    <div class="text-dim text-xs">
                        <?= $e($trophy['description'] ?? '') ?>
                    </div>
                </td>
                <td class="px-4 py-3">
                    <?= (int) $trophy['trophy_points'] ?>
                </td>
                <td class="px-4 py-3">
                    <rax:if is="!empty($trophy['enabled'])">
                    <span class="text-green-400 text-xs"><i class="fas fa-check-circle"></i>
                        <?= $p('admin_enabled') ?>
                    </span>
                    <rax:else />
                    <span class="text-red-400 text-xs"><i class="fas fa-times-circle"></i>
                        <?= $p('admin_disabled') ?>
                    </span>
                    </rax:if>
                </td>
                <td class="px-4 py-3 text-right space-x-2">
                    <a href="/admin/trophies/<?= (int) $trophy['id'] ?>/edit"
                        class="text-blue-400 hover:text-blue-300 text-xs">
                        <i class="fas fa-pen"></i>
                    </a>
                    <form method="post" action="/admin/trophies/<?= (int) $trophy['id'] ?>/toggle" class="inline">
                        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
                        <button type="submit" class="text-yellow-400 hover:text-yellow-300 text-xs">
                            <i class="fas fa-power-off"></i>
                        </button>
                    </form>
                    <form method="post" action="/admin/trophies/<?= (int) $trophy['id'] ?>/delete" class="inline"
                        onsubmit="event.preventDefault();raxConfirm('<?= $p('admin_confirm_delete') ?>').then(function(ok){if(ok)this.submit()}.bind(this))">
                        <input type="hidden" name="_csrf_token" value="<?= $e($csrfToken ?? '') ?>" />
                        <button type="submit" class="text-red-400 hover:text-red-300 text-xs"><i
                                class="fas fa-trash"></i></button>
                    </form>
                </td>
            </tr>
            </rax:foreach>
        </tbody>
    </table>
</div>
</rax:if>