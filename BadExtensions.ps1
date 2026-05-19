# Liste der betroffenen Extensions (nur Name, ohne @Version)
$badExtensions = @(
    "codejoy.codejoy-vscode-extension",
    "l-igh-t.vscode-theme-seti-folder",
    "kleinesfilmroellchen.serenity-dsl-syntaxhighlight",
    "JScearcy.rust-doc-viewer",
    "SIRILMP.dark-theme-sm",
    "CodeInKlingon.git-worktree-menu",
    "ginfuru.better-nunjucks",
    "ellacrity.recoil",
    "grrrck.positron-plus-1-e",
    "jeronimoekerdt.color-picker-universal",
    "srcery-colors.srcery-colors",
    "sissel.shopify-liquid",
    "TretinV3.forts-api-extention",
    "cline-ai-main.cline-ai-agent"
)

# Hole die installierten Extensions (nur Namen)
$installed = code --list-extensions

Write-Host "`nÜberprüfe installierte Extensions auf bekannte Namen..." -ForegroundColor Cyan

$found = $false
foreach ($bad in $badExtensions) {
    if ($installed -contains $bad) {
        Write-Host "⚠️  Betroffene Extension gefunden: $bad" -ForegroundColor Red
        $found = $true
    }
}

if (-not $found) {
    Write-Host "✅ Keine betroffene Extension gefunden." -ForegroundColor Green
}

Write-Host "`nFertig."