<?php /** @var \App\Domain\Node\Node $node */ ?>
<?php /** @var array[] $groups */ ?>
<?php /** @var string[] $permKeys */ ?>
<?php /** @var array<int, array<string, string>> $matrix */ ?>

<?php $this->layout('admin/layout', ['title' => $title ?? 'Forum Permissions']) ?>

<?php $this->section('content') ?>

<div class="admin-page-header rbs7-f7683c10">
    <h1 class="rbs7-040e5ef4">
        <?= $p('admin_forum_permissions_title') ?? 'Forum Permissions' ?>:
        <span class="rbs7-5d72b9d6">
            <?= htmlspecialchars($node->title ?? '') ?>
        </span>
    </h1>
    <p class="rbs7-a0a6f337">
        <?= $p('admin_forum_permissions_desc') ?? 'Set per-forum permission overrides for each user group. Unset entries inherit the global default.' ?>
    </p>
</div>

<?php if (isset($_GET['saved'])): ?>
    <div class="rbs7-d578f83b"
       >
        ✅
        <?= $p('admin_forum_permissions_saved') ?? 'Forum permissions saved successfully.' ?>
    </div>
<?php endif; ?>

<form method="POST" action="/admin/forums/<?= $node->id ?>/permissions/save">
    <input type="hidden" name="_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">

    <div class="rbs7-f97a58c4"
       >
        <table class="rbs7-6a7e24fb">
            <thead>
                <tr class="rbs7-73fcac20">
                    <th class="rbs7-e17efb65"
                       >
                        <?= $p('admin_permission_key') ?? 'Permission' ?>
                    </th>
                    <?php foreach ($groups as $group): ?>
                        <th class="rbs7-8fbaf278"
                           >
                            <?= htmlspecialchars($group->title ?? 'Group #' . $group->id) ?>
                        </th>
                    <?php endforeach; ?>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($permKeys as $idx => $key): ?>
                    <tr style="<?= $idx % 2 === 0 ? '' : 'background: rgba(30,41,59,.25);' ?>">
                        <td class="rbs7-16b662d1"
                           >
                            <?= htmlspecialchars($key) ?>
                        </td>
                        <?php foreach ($groups as $group): ?>
                            <?php $gid = (int) $group->id; ?>
                            <?php $currentValue = $matrix[$gid][$key] ?? 'unset'; ?>
                            <td class="rbs7-2f66df0f"
                               >
                                <select class="rbs7-17510d69" name="perms[<?= $gid ?>][<?= htmlspecialchars($key) ?>]"
                                   >
                                    <option value="unset" <?= $currentValue === 'unset' ? 'selected' : '' ?>>—
                                        <?= $p('admin_permission_unset') ?? 'Unset (inherit)' ?>
                                    </option>
                                    <option class="rbs7-ec9caee1" value="allow" <?= $currentValue === 'allow' ? 'selected' : '' ?>
                                       >✓
                                        <?= $p('admin_permission_allow') ?? 'Allow' ?>
                                    </option>
                                    <option class="rbs7-c9e34862" value="deny" <?= $currentValue === 'deny' ? 'selected' : '' ?>>✗
                                        <?= $p('admin_permission_deny') ?? 'Deny' ?>
                                    </option>
                                </select>
                            </td>
                        <?php endforeach; ?>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </div>

    <div class="rbs7-6dc86d98">
        <button type="submit" class="btn btn-primary rbs7-0040d063"
           >
            <?= $p('admin_save') ?? 'Save' ?>
        </button>
        <a href="/admin/nodes/<?= $node->id ?>/edit" class="btn btn-secondary rbs7-24c07ebb"
           >
            <?= $p('admin_cancel') ?? 'Cancel' ?>
        </a>
    </div>
</form>

<?php $this->endSection() ?>