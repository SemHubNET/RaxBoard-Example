<?php
/** @var array[] $log */
/** @var string|null $sent */
/** @var string|null $error */
/** @var callable $p */
/** @var string $csrf_token */
/** @var array $userGroups */
?>
<rax:extends template="admin/layout" />
<rax:section name="content">

    <div class="admin-page-header">
        <h1><i class="fas fa-envelope-open-text"></i>
            <?= $p('admin_contact_title') ?>
        </h1>
    </div>

    <?php if (!empty($sent)): ?>
        <div class="alert alert-success">
            <?= str_replace('{count}', htmlspecialchars((string) $sent, ENT_QUOTES, 'UTF-8'), $p('admin_contact_sent')) ?>
        </div>
    <?php endif; ?>

    <?php if (!empty($error)): ?>
        <div class="alert alert-danger">
            <?= htmlspecialchars((string) $error, ENT_QUOTES, 'UTF-8') ?>
        </div>
    <?php endif; ?>

    <form method="POST" action="/admin/contact-users/send" class="admin-form rbs7-df2a69f4"
        id="contactForm">
        <input type="hidden" name="csrf_token" value="<?= $csrf_token ?>">

        <div class="form-group">
            <label for="contact_method">
                <?= $p('admin_contact_method') ?>
            </label>
            <select id="contact_method" name="contact_method" class="form-control">
                <option value="alert">
                    <?= $p('admin_contact_method_alert') ?>
                </option>
            </select>
            <small class="text-dim rbs7-2115502d"><?= $p('admin_contact_method_help') ?></small>
        </div>

        <div class="form-group">
            <label for="title">
                <?= $p('admin_contact_field_title') ?>
            </label>
            <input type="text" id="title" name="title" class="form-control" maxlength="200">
        </div>

        <div class="form-group">
            <label for="message">
                <?= $p('admin_contact_field_message') ?>
            </label>
            <textarea id="message" name="message" class="form-control" rows="5" required></textarea>
        </div>

        <div class="form-group">
            <label for="link_url">
                <?= $p('admin_contact_field_link') ?>
            </label>
            <input type="url" id="link_url" name="link_url" class="form-control" placeholder="https://...">
        </div>

        <div class="form-group">
            <label for="criteria_type">
                <?= $p('admin_contact_field_criteria') ?>
            </label>
            <select id="criteria_type" name="criteria_type" class="form-control">
                <option value="all">
                    <?= $p('admin_contact_criteria_all') ?>
                </option>
                <option value="group">
                    <?= $p('admin_contact_criteria_group') ?>
                </option>
                <option value="active">
                    <?= $p('admin_contact_criteria_active') ?>
                </option>
                <option value="inactive">
                    <?= $p('admin_contact_criteria_inactive') ?>
                </option>
            </select>
        </div>

        <!-- Group selector (shown when criteria=group) -->
        <div class="form-group rbs7-cb458930" id="criteria-group">
            <label for="criteria_group_id"><?= $p('admin_contact_field_group') ?></label>
            <select id="criteria_group_id" name="criteria_group_id" class="form-control">
                <option value=""><?= $p('admin_contact_select_group') ?></option>
                <?php foreach ($userGroups ?? [] as $_ug):
                    $_ugId = is_object($_ug) ? $_ug->id : ($_ug['id'] ?? 0);
                    $_ugTitle = is_object($_ug) ? $_ug->title : ($_ug['title'] ?? '');
                    ?>
                    <option value="<?= (int) $_ugId ?>"><?= htmlspecialchars($_ugTitle) ?></option>
                <?php endforeach; ?>
            </select>
        </div>

        <!-- Days input (shown when criteria=active/inactive) -->
        <div class="form-group rbs7-cb458930" id="criteria-days">
            <label for="criteria_days"><?= $p('admin_contact_field_days') ?></label>
            <input type="number" id="criteria_days" name="criteria_days" class="form-control" value="30" min="1"
                max="3650">
        </div>

        <!-- Preview count -->
        <div id="preview-count" class="alert alert-info rbs7-cfd95920">
            <i class="fas fa-users"></i>
            <span id="preview-text"></span>
        </div>

        <div class="form-actions rbs7-358b17e7">
            <button type="button" class="btn btn-ghost" id="previewBtn">
                <i class="fas fa-search"></i>
                <?= $p('admin_contact_preview') ?>
            </button>
            <button type="submit" class="btn btn-primary" id="sendBtn"
                onclick="if(!confirm(this.dataset.confirm)){return false;}this.disabled=true;this.form.submit();"
                data-confirm="<?= htmlspecialchars($p('admin_contact_confirm'), ENT_QUOTES, 'UTF-8') ?>">
                <i class="fas fa-paper-plane"></i>
                <?= $p('admin_contact_send') ?>
            </button>
        </div>
    </form>

    <script>
        (function () {
            const criteriaType = document.getElementById('criteria_type');
            const criteriaGroup = document.getElementById('criteria-group');
            const criteriaDays = document.getElementById('criteria-days');
            const previewCount = document.getElementById('preview-count');
            const previewText = document.getElementById('preview-text');
            const previewBtn = document.getElementById('previewBtn');

            criteriaType.addEventListener('change', function () {
                criteriaGroup.style.display = this.value === 'group' ? 'block' : 'none';
                criteriaDays.style.display = (this.value === 'active' || this.value === 'inactive') ? 'block' : 'none';
                previewCount.style.display = 'none';
            });

            previewBtn.addEventListener('click', function () {
                const type = criteriaType.value;
                let url = '/admin/contact-users/preview?criteria_type=' + encodeURIComponent(type);
                if (type === 'group') {
                    url += '&criteria_group_id=' + encodeURIComponent(document.getElementById('criteria_group_id').value);
                } else if (type === 'active' || type === 'inactive') {
                    url += '&criteria_days=' + encodeURIComponent(document.getElementById('criteria_days').value);
                }

                previewBtn.disabled = true;
                fetch(url, { headers: { 'X-Requested-With': 'XMLHttpRequest' } })
                    .then(function (r) { return r.json(); })
                    .then(function (data) {
                        previewText.textContent = data.count + ' <?= $p('admin_contact_preview_users') ?>';
                        previewCount.style.display = 'block';
                        previewBtn.disabled = false;
                    })
                    .catch(function () {
                        previewBtn.disabled = false;
                    });
            });
        })();
    </script>

    <h2 class="rbs7-831acaf6"><i class="fas fa-history"></i>
        <?= $p('admin_contact_log') ?>
    </h2>

    <?php if (empty($log)): ?>
        <div class="alert alert-info">
            <?= $p('admin_contact_no_log') ?>
        </div>
    <?php else: ?>
        <div class="table-responsive">
            <table class="admin-table">
                <thead>
                    <tr>
                        <th><?= $p('admin_contact_method') ?></th>
                        <th><?= $p('admin_contact_field_title') ?></th>
                        <th><?= $p('admin_contact_log_users') ?></th>
                        <th><?= $p('admin_contact_log_criteria') ?></th>
                        <th><?= $p('admin_contact_log_admin') ?></th>
                        <th><?= $p('admin_contact_log_date') ?></th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($log as $entry): ?>
                        <tr>
                            <td>
                                <span class="badge badge-<?= match ($entry['contact_method']) {
                                    'alert' => 'primary',
                                    'email' => 'info',
                                    'conversation' => 'warning',
                                    default => 'default',
                                } ?>">
                                    <?= $p('admin_contact_method_' . ($entry['contact_method'] ?? 'alert')) ?>
                                </span>
                            </td>
                            <td>
                                <?= htmlspecialchars($entry['title'] ?: '—') ?>
                            </td>
                            <td>
                                <strong><?= (int) $entry['user_count'] ?></strong>
                            </td>
                            <td>
                                <?php
                                $logCriteria = $entry['criteria'] ?? null;
                                if ($logCriteria) {
                                    $decoded = is_string($logCriteria) ? json_decode($logCriteria, true) : $logCriteria;
                                    if (!empty($decoded['user_group_id'])) {
                                        echo '<span class="badge badge-info">' . $p('admin_contact_criteria_group') . ' #' . (int) $decoded['user_group_id'] . '</span>';
                                    } elseif (!empty($decoded['active_days'])) {
                                        echo '<span class="badge badge-success">' . $p('admin_contact_criteria_active') . ' ' . (int) $decoded['active_days'] . 'd</span>';
                                    } elseif (!empty($decoded['inactive_days'])) {
                                        echo '<span class="badge badge-warning">' . $p('admin_contact_criteria_inactive') . ' ' . (int) $decoded['inactive_days'] . 'd</span>';
                                    } else {
                                        echo '<span class="badge badge-default">' . $p('admin_contact_criteria_all') . '</span>';
                                    }
                                } else {
                                    echo '<span class="badge badge-default">' . $p('admin_contact_criteria_all') . '</span>';
                                }
                                ?>
                            </td>
                            <td>
                                <?= htmlspecialchars($entry['admin_username'] ?? '—') ?>
                            </td>
                            <td>
                                <?= $entry['created_at'] ? date('Y-m-d H:i', (int) $entry['created_at']) : '—' ?>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    <?php endif; ?>

</rax:section>