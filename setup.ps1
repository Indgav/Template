# ================================================================
# setup.ps1 — Elite Project Bootstrapper (Windows PowerShell)
# Author: MINH THUONG LE NGUYEN
# ================================================================

Write-Host "🌟 Elite Human-AI Project Bootstrapper" -ForegroundColor Cyan
Write-Host "------------------------------------------------"

# 1. Choose Technology Stack
Write-Host "Select your technology stack:"
Write-Host "1) TypeScript"
Write-Host "2) JavaScript (Vanilla/Node)"
Write-Host "3) Python"
Write-Host "4) Go"
Write-Host "5) Rust"
Write-Host "6) PHP / Laravel"
Write-Host "7) Bash Only"
Write-Host "8) Keep All (Multi-stack)"

$choice = Read-Host "Enter choice (1-8)"

$stack = ""
switch ($choice) {
    "1" { $stack = "ts" }
    "2" { $stack = "js" }
    "3" { $stack = "python" }
    "4" { $stack = "go" }
    "5" { $stack = "rust" }
    "6" { $stack = "php" }
    "7" { $stack = "bash" }
    "8" { $stack = "all" }
    Default { Write-Host "❌ Invalid choice. Exiting." -ForegroundColor Red; Exit }
}

Write-Host "🚀 Configuring project for: $stack..." -ForegroundColor Yellow

# 2. Re-initialize Git repository
if (Test-Path -Path .git) {
    Write-Host "🧹 Removing cloned master Git history..."
    Remove-Item -Recurse -Force .git
}
Write-Host "📦 Initializing fresh Git repository..."
git init

# 3. Clean up unused config files
$configs = @{
    "eslint.config.js" = @("ts", "js", "all")
    ".prettierrc.json" = @("ts", "js", "all")
    "ruff.toml"        = @("python", "all")
    ".golangci.yml"    = @("go", "all")
    "rustfmt.toml"     = @("rust", "all")
    ".shellcheckrc"    = @("bash", "all")
    "pint.json"        = @("php", "all")
}

foreach ($file in $configs.Keys) {
    $allowed_stacks = $configs[$file]
    if (-not ($allowed_stacks -contains $stack)) {
        if (Test-Path -Path $file) {
            Write-Host "🗑️  Removing unused config: $file"
            Remove-Item -Force $file
        }
    }
}

# 4. Configure .pre-commit-config.yaml hooks
if (Test-Path -Path .pre-commit-config.yaml) {
    Write-Host "⚙️  Configuring pre-commit hooks..."
    $content = Get-Content -Raw -Path .pre-commit-config.yaml

    # Use native PowerShell regex replacements
    if ($stack -eq "ts") {
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*repo:\s*local)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(hooks:)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*id:\s*eslint-ts)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(name:\s*eslint\s*\(typescript\))', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(entry:\s*npx\s*eslint)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(language:\s*system)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(files:\s*\\\.(\(ts\|tsx\)|\(ts\|tsx\))\$)', '$1$2'
    }
    elseif ($stack -eq "js") {
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*repo:\s*local)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(hooks:)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*id:\s*eslint)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(name:\s*eslint)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(entry:\s*npx\s*eslint)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(language:\s*system)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(files:\s*\\\.(\(js\|mjs\)|\(js\|mjs\))\$)', '$1$2'
    }
    elseif ($stack -eq "python") {
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*repo:\s*https://github.com/astral-sh/ruff-pre-commit)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(rev:\s*\S+)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(hooks:)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*id:\s*ruff)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(args:\s*\[--fix\])', '$1$2'
    }
    elseif ($stack -eq "go") {
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*repo:\s*https://github.com/golangci/golangci-lint)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(rev:\s*\S+)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(hooks:)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*id:\s*golangci-lint)', '$1$2'
    }
    elseif ($stack -eq "rust") {
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*repo:\s*local)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(hooks:)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*id:\s*cargo-fmt)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(name:\s*cargo fmt)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(entry:\s*cargo fmt -- --check)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(language:\s*system)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(files:\s*\\\.rs\$)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*id:\s*cargo-clippy)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(name:\s*cargo clippy)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(entry:\s*cargo clippy -- -D warnings)', '$1$2'
    }
    elseif ($stack -eq "php") {
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*repo:\s*local)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(hooks:)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(-\s*id:\s*pint)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(name:\s*laravel pint)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(entry:\s*\S+)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(language:\s*system)', '$1$2'
        $content = $content -replace '(?m)^(\s*)#\s*(files:\s*\\\.php\$)', '$1$2'
    }

    Set-Content -Path .pre-commit-config.yaml -Value $content
}

# 5. Clean up the script itself?
$clean_self = Read-Host "🗑️  Remove bootstrapper setup scripts? (y/n)"
if ($clean_self -eq "y" -or $clean_self -eq "Y") {
    Write-Host "👋 Cleaning up setup scripts..."
    if (Test-Path -Path setup.sh) { Remove-Item -Force setup.sh }
    # Remove self (setup.ps1)
    Remove-Item -Force $MyInvocation.MyCommand.Path
}

Write-Host "------------------------------------------------" -ForegroundColor Cyan
Write-Host "🎉 Setup complete! Your workspace is ready." -ForegroundColor Green
Write-Host "👉 Next steps:"
Write-Host "   1. Review CONTEXT.md and set up your goals."
Write-Host "   2. Run: pre-commit install (if pre-commit is installed)"
Write-Host "   3. Let the AI Agent read AGENTS.md and start coding!"
