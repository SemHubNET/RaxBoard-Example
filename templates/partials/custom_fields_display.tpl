<?php
/**
 * Custom Fields Display — renders custom field values for public view.
 * Variables: $fields (array of field definitions), $values (array field_id => value).
 */
$fields = $fields ?? [];
$values = $values ?? [];
if (empty($fields))
    return;
?>
<div class="space-y-2">
    <?php foreach ($fields as $field):
        $fId = $field->id ?? $field->field_id ?? ($field['id'] ?? 0);
        $fTitle = $field->title ?? $field->name ?? ($field['title'] ?? '');
        $fVal = $values[$fId] ?? '';
        if (empty($fVal))
            continue;
        ?>
        <div class="flex items-center gap-2 text-sm">
            <span class="font-medium rbs7-ecfb4e3d">
                <?= htmlspecialchars($fTitle) ?>:
            </span>
            <span class="rbs7-7bb0102d">
                <?= htmlspecialchars($fVal) ?>
            </span>
        </div>
    <?php endforeach; ?>
</div>