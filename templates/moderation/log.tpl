<rax:extends template="layouts/main" />
<rax:php> $pageTitle = $p('moderation_log_title') ?? 'Moderation Log'; </rax:php>

<div class="max-w-5xl mx-auto">
    <h1 class="text-2xl font-semibold mb-6 rbs7-7bb0102d">
        <i class="fas fa-history mr-2 rbs7-035cc887"></i>
        <?= $p('moderation_log_title') ?>
    </h1>

    <?php if (!empty($logs) && count($logs) > 0): ?>
        <div class="rounded-xl overflow-hidden rbs7-b2d3daea">
            <table class="w-full text-sm">
                <thead>
                    <tr class="rbs7-6c563a2a">
                        <th class="text-left px-4 py-3 font-semibold rbs7-8c2f1735">
                            <?= $p('moderation_log_action') ?>
                        </th>
                        <th class="text-left px-4 py-3 font-semibold rbs7-8c2f1735">
                            <?= $p('moderation_log_moderator') ?>
                        </th>
                        <th class="text-left px-4 py-3 font-semibold rbs7-8c2f1735">
                            <?= $p('moderation_log_content') ?>
                        </th>
                        <th class="text-left px-4 py-3 font-semibold rbs7-8c2f1735">
                            <?= $p('moderation_log_date') ?>
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($logs as $log): ?>
                        <tr class="rbs7-fedef8fa">
                            <td class="px-4 py-3">
                                <span class="inline-flex items-center px-2 py-0.5 rounded-md text-xs font-medium rbs7-30578d46"
                                   >
                                    <?= htmlspecialchars($log['action'] ?? '') ?>
                                </span>
                            </td>
                            <td class="px-4 py-3 rbs7-7bb0102d">
                                <?= htmlspecialchars($log['moderator_username'] ?? $log['username'] ?? '') ?>
                            </td>
                            <td class="px-4 py-3 rbs7-8c2f1735">
                                <?= htmlspecialchars(mb_substr($log['content_title'] ?? $log['details'] ?? '', 0, 60)) ?>
                            </td>
                            <td class="px-4 py-3 whitespace-nowrap rbs7-8c2f1735">
                                <?= isset($log['created_at']) ? date('M j, H:i', (int) $log['created_at']) : '' ?>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    <?php else: ?>
        <div class="text-center py-16 rounded-xl rbs7-b2d3daea">
            <i class="fas fa-history text-4xl mb-4 rbs7-7e7559eb"></i>
            <h3 class="font-semibold mb-2 rbs7-7bb0102d">
                <?= $p('moderation_log_empty') ?>
            </h3>
            <p class="text-sm rbs7-8c2f1735">
                <?= $p('moderation_log_empty_desc') ?>
            </p>
        </div>
    <?php endif; ?>
</div>