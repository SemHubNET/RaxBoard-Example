<?php
/**
 * Custom Fields Input — renders editable custom field form inputs.
 * Variables: $fields (array of field definitions), $values (array field_id => value).
 */
$fields = $fields ?? [];
$values = $values ?? [];
if (empty($fields))
    return;
?>
<div class="space-y-4">
    <?php foreach ($fields as $field):
        $fId = $field->id ?? $field->field_id ?? ($field['id'] ?? 0);
        $fTitle = $field->title ?? $field->name ?? ($field['title'] ?? '');
        $fType = $field->field_type ?? ($field['field_type'] ?? 'text');
        $fRequired = $field->required ?? ($field['required'] ?? false);
        $fVal = $values[$fId] ?? '';
        ?>
        <div>
            <label class="block text-sm font-medium mb-2 rbs7-7bb0102d">
                <?= htmlspecialchars($fTitle) ?>
                <?php if ($fRequired): ?><span class="rbs7-a7ceb264">*</span>
                <?php endif; ?>
            </label>
            <?php if ($fType === 'textarea'): ?>
                <textarea name="custom_field[<?= (int) $fId ?>]" rows="3" <?= $fRequired ? 'required' : '' ?>
                            class="w-full rounded-lg text-sm outline-none resize-none p-3 rbs7-c8793664"
                           
                            onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='var(--border)'"
                        ><?= htmlspecialchars($fVal) ?></textarea>
            <?php elseif ($fType === 'select' && !empty($field->choices)): ?>
                <select name="custom_field[<?= (int) $fId ?>]" <?= $fRequired ? 'required' : '' ?>
                    class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
                   >
                    <option value="">— Select —</option>
                    <?php foreach ((array) $field->choices as $choice): ?>
                        <option value="<?= htmlspecialchars($choice) ?>" <?= $fVal === $choice ? 'selected' : '' ?>>
                            <?= htmlspecialchars($choice) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            <?php else: ?>
                <input type="text" name="custom_field[<?= (int) $fId ?>]" value="<?= htmlspecialchars($fVal) ?>" <?= $fRequired ? 'required' : '' ?>
                class="w-full h-11 px-4 rounded-lg text-sm outline-none rbs7-c8793664"
               
                onfocus="this.style.borderColor='var(--primary)'" onblur="this.style.borderColor='var(--border)'">
            <?php endif; ?>
        </div>
    <?php endforeach; ?>
</div>