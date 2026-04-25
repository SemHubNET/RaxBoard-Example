<rax:extends template="admin/layout" />

<rax:php>
    $pageTitle = $p('admin.tmpl_ai_settings_title') ?? 'AI rewrite settings';
    $adminPage = 'styles';
</rax:php>

<rax:if is="isset($saved) && $saved">
    <div class="alert alert-success mb-4"><i class="fas fa-circle-check"></i>
        <?= $saved === 'ai_key_saved' ? ($p('admin.tmpl_ai_api_key_saved') ?? 'API key saved.') : ($p('admin.tmpl_ai_api_key_cleared') ?? 'API key cleared.') ?>
    </div>
</rax:if>

<div class="flex items-center justify-between mb-4">
    <h2 class="text-lg font-semibold">
        <i class="fas fa-wand-magic-sparkles mr-1 rbs7-6fb3ea64"></i>
        <?= $p('admin.tmpl_ai_settings_title') ?? 'AI rewrite settings' ?>
    </h2>
    <a href="/admin/styles" class="btn btn-sm btn-ghost"><i class="fas fa-arrow-left mr-1"></i> <?= $p('admin_back') ?? 'Back' ?></a>
</div>

<div class="bg-[var(--color-dark-surface)] border border-[var(--color-border-dark)] rounded-xl p-5">
    <form method="POST" action="/admin/template-ai-settings">
        <input type="hidden" name="_csrf_token" value="<?= htmlspecialchars($csrf_token ?? '') ?>">
        <label class="text-xs text-dim mb-1 block font-semibold">
            <?= $p('admin.tmpl_ai_api_key_label') ?? 'Anthropic API key' ?>
        </label>
        <p class="text-xs text-dim mb-3"><?= $p('admin.tmpl_ai_api_key_hint') ?? 'Stored server-side. Used for Claude API calls during AI rewrite.' ?></p>

        <?php if (!empty($has_key)): ?>
            <div class="mb-3 flex items-center gap-2">
                <i class="fas fa-circle-check rbs7-ec9caee1"></i>
                <span class="text-sm">Key configured:</span>
                <code class="text-xs bg-[rgba(255,255,255,0.04)] px-2 py-1 rounded"><?= htmlspecialchars($masked) ?></code>
            </div>
        <?php endif; ?>

        <input type="password" name="api_key" placeholder="<?= !empty($has_key) ? 'Paste a new key to replace, or leave blank' : 'sk-ant-api03-...' ?>" class="form-control font-mono mb-3" autocomplete="new-password">

        <div class="flex gap-2">
            <button type="submit" class="btn btn-primary"><i class="fas fa-save mr-1"></i> Save key</button>
            <?php if (!empty($has_key)): ?>
                <button type="submit" name="clear" value="1" class="btn btn-ghost" onclick="return confirm('Clear the stored API key?');">
                    <i class="fas fa-xmark mr-1"></i> Clear key
                </button>
            <?php endif; ?>
        </div>
    </form>
</div>

<p class="text-xs text-dim mt-3">
    <i class="fas fa-info-circle"></i> Key is stored in the <code>options</code> table under <code>template_ai_api_key</code>. For production, consider moving to an environment variable loader.
</p>
