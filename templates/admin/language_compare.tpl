<rax:extends template="admin/layout" />

<rax:php>
$pageTitle = $p('admin.lang_compare_title');
$adminPage = 'languages';
</rax:php>

<div class="flex flex-col gap-6">
    <div class="flex items-center justify-between">
        <div>
            <h2 class="text-lg font-bold">
                <?= $p('admin.lang_compare_title') ?>
            </h2>
            <p class="text-xs text-dim mt-0.5">
                <?= $p('admin.lang_compare_subtitle') ?>
            </p>
        </div>
        <a href="/admin/languages" class="btn btn-ghost btn-sm"><i class="fas fa-arrow-left mr-1"></i>
            <?= $p('admin.btn_back') ?>
        </a>
    </div>

    <!-- Language Selection -->
    <div class="card">
        <div class="card-body p-4">
            <form method="GET" action="/admin/languages/compare" class="flex items-end gap-3 flex-wrap">
                <div class="flex flex-col gap-1 flex-1">
                    <label class="text-xs font-medium text-dim">
                        <?= $p('admin.lang_compare_lang1') ?>
                    </label>
                    <select name="lang1" class="form-control">
                        <option value="">--
                            <?= $p('admin.lang_compare_select') ?> --
                        </option>
                        <rax:foreach loop="$languages as $l">
                        <option value="<?= (int) $l['id'] ?>" <?= ($lang1['id'] ?? 0) == $l['id'] ? 'selected' : '' ?>>
                            <?= htmlspecialchars($l['title'] ?? '') ?> (
                            <?= $l['language_code'] ?>)
                        </option>
                        </rax:foreach>
                    </select>
                </div>
                <div class="flex flex-col gap-1 flex-1">
                    <label class="text-xs font-medium text-dim">
                        <?= $p('admin.lang_compare_lang2') ?>
                    </label>
                    <select name="lang2" class="form-control">
                        <option value="">--
                            <?= $p('admin.lang_compare_select') ?> --
                        </option>
                        <rax:foreach loop="$languages as $l">
                        <option value="<?= (int) $l['id'] ?>" <?= ($lang2['id'] ?? 0) == $l['id'] ? 'selected' : '' ?>>
                            <?= htmlspecialchars($l['title'] ?? '') ?> (
                            <?= $l['language_code'] ?>)
                        </option>
                        </rax:foreach>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-exchange-alt mr-1"></i>
                    <?= $p('admin.lang_compare_btn') ?>
                </button>
            </form>
        </div>
    </div>

    <rax:if is="$comparison !== null">
    <!-- Stats -->
    <div class="grid grid-cols-2 md:grid-cols-5 gap-3">
        <div class="card p-3 text-center">
            <div class="text-lg font-bold">
                <?= $stats['total'] ?? 0 ?>
            </div>
            <div class="text-xs text-dim">
                <?= $p('admin.lang_compare_total') ?>
            </div>
        </div>
        <div class="card p-3 text-center">
            <div class="text-lg font-bold text-green-400">
                <?= $stats['identical'] ?? 0 ?>
            </div>
            <div class="text-xs text-dim">
                <?= $p('admin.lang_compare_identical') ?>
            </div>
        </div>
        <div class="card p-3 text-center">
            <div class="text-lg font-bold text-yellow-400">
                <?= $stats['different'] ?? 0 ?>
            </div>
            <div class="text-xs text-dim">
                <?= $p('admin.lang_compare_different') ?>
            </div>
        </div>
        <div class="card p-3 text-center">
            <div class="text-lg font-bold text-red-400">
                <?= $stats['missing_in_1'] ?? 0 ?>
            </div>
            <div class="text-xs text-dim">
                <?= $p('admin.lang_compare_missing_in') ?>
                <?= htmlspecialchars($lang1['title'] ?? '') ?>
            </div>
        </div>
        <div class="card p-3 text-center">
            <div class="text-lg font-bold text-red-400">
                <?= $stats['missing_in_2'] ?? 0 ?>
            </div>
            <div class="text-xs text-dim">
                <?= $p('admin.lang_compare_missing_in') ?>
                <?= htmlspecialchars($lang2['title'] ?? '') ?>
            </div>
        </div>
    </div>

    <!-- Comparison Table -->
    <div class="card">
        <div class="card-header flex items-center justify-between">
            <span><i class="fas fa-columns mr-1"></i>
                <?= htmlspecialchars($lang1['title'] ?? '') ?> vs
                <?= htmlspecialchars($lang2['title'] ?? '') ?>
            </span>
            <span class="badge badge-primary">
                <?= count($comparison) ?>
                <?= $p('admin.lang_compare_keys') ?>
            </span>
        </div>
        <div class="overflow-x-auto rbs7-3e401a6f">
            <table class="w-full text-sm">
                <thead class="sticky top-0 bg-[var(--color-bg-primary)]">
                    <tr class="border-b border-[var(--color-border-dark)]">
                        <th class="px-3 py-2 text-left text-xs font-semibold text-dim w-1/4">
                            <?= $p('admin.col_phrase_key') ?>
                        </th>
                        <th class="px-3 py-2 text-left text-xs font-semibold text-dim w-5/16">
                            <?= htmlspecialchars($lang1['title'] ?? '') ?>
                        </th>
                        <th class="px-3 py-2 text-left text-xs font-semibold text-dim w-5/16">
                            <?= htmlspecialchars($lang2['title'] ?? '') ?>
                        </th>
                        <th class="px-3 py-2 text-center text-xs font-semibold text-dim w-20">
                            <?= $p('admin.col_status') ?>
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <rax:foreach loop="$comparison as $row">
                    <?php
                    $statusClass = match ($row['status']) {
                        'identical' => 'bg-green-500/5', 'different' => 'bg-yellow-500/10',
                        'missing_in_1' => 'bg-red-500/10', 'missing_in_2' => 'bg-red-500/10', default => '',
                    };
                    $statusBadge = match ($row['status']) {
                        'identical' => '<span class="badge badge-success text-xs">✓</span>',
                        'different' => '<span class="badge badge-warning text-xs">≠</span>',
                        'missing_in_1' => '<span class="badge badge-danger text-xs">✗</span>',
                        'missing_in_2' => '<span class="badge badge-danger text-xs">✗</span>',
                        default => '',
                    };
                    ?>
                    <tr class="border-b border-[var(--color-border-dark)] <?= $statusClass ?>">
                        <td class="px-3 py-2 font-mono text-xs break-all">
                            <?= htmlspecialchars($row['key']) ?>
                        </td>
                        <td class="px-3 py-2 text-xs">
                            <?= $row['lang1_text'] !== null ? htmlspecialchars($row['lang1_text']) : '<em class="text-red-400">—</em>' ?>
                        </td>
                        <td class="px-3 py-2 text-xs">
                            <?= $row['lang2_text'] !== null ? htmlspecialchars($row['lang2_text']) : '<em class="text-red-400">—</em>' ?>
                        </td>
                        <td class="px-3 py-2 text-center">
                            <?= $statusBadge ?>
                        </td>
                    </tr>
                    </rax:foreach>
                </tbody>
            </table>
        </div>
    </div>
    </rax:if>
</div>