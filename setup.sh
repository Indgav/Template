#!/usr/bin/env bash
# ================================================================
# setup.sh — Elite Project Bootstrapper (Linux/macOS)
# Author: MINH THUONG LE NGUYEN
# ================================================================
set -euo pipefail

echo "🌟 Elite Human-AI Project Bootstrapper"
echo "------------------------------------------------"

# 1. Choose Technology Stack
echo "Select your technology stack:"
echo "1) TypeScript"
echo "2) JavaScript (Vanilla/Node)"
echo "3) Python"
echo "4) Go"
echo "5) Rust"
echo "6) PHP / Laravel"
echo "7) Bash Only"
echo "8) Keep All (Multi-stack)"
read -rp "Enter choice (1-8): " choice

STACK=""
case $choice in
    1) STACK="ts" ;;
    2) STACK="js" ;;
    3) STACK="python" ;;
    4) STACK="go" ;;
    5) STACK="rust" ;;
    6) STACK="php" ;;
    7) STACK="bash" ;;
    8) STACK="all" ;;
    *) echo "❌ Invalid choice. Exiting."; exit 1 ;;
esac

echo "🚀 Configuring project for: $STACK..."

# 2. Re-initialize Git repository
if [ -d .git ]; then
    echo "🧹 Removing cloned master Git history..."
    rm -rf .git
fi
echo "📦 Initializing fresh Git repository..."
git init

# 3. Clean up unused config files
declare -A configs
configs=(
    ["eslint.config.js"]="ts,js,all"
    [".prettierrc.json"]="ts,js,all"
    ["ruff.toml"]="python,all"
    [".golangci.yml"]="go,all"
    ["rustfmt.toml"]="rust,all"
    [".shellcheckrc"]="bash,all"
    ["pint.json"]="php,all"
)

for file in "${!configs[@]}"; do
    allowed_stacks="${configs[$file]}"
    if [[ ! ",$allowed_stacks," =~ ,$STACK, ]]; then
        if [ -f "$file" ]; then
            echo "🗑️  Removing unused config: $file"
            rm "$file"
        fi
    fi
done

# 4. Configure .pre-commit-config.yaml hooks
if [ -f .pre-commit-config.yaml ]; then
    echo "⚙️  Configuring pre-commit hooks..."
    # Helper python one-liner for safe cross-platform file modifications
    python3 -c "
import sys, re
stack = '$STACK'
with open('.pre-commit-config.yaml', 'r') as f:
    content = f.read()

# Helper to uncomment blocks based on comments
if stack == 'ts':
    content = re.sub(r'#\s*-\s*repo:\s*local\n\s*#\s*hooks:\n\s*#\s*-\s*id:\s*eslint-ts', '- repo: local\n    hooks:\n      - id: eslint-ts', content)
    content = re.sub(r'#\s*name:\s*eslint\s*\(typescript\)\n\s*#\s*entry:\s*npx\s*eslint\n\s*#\s*language:\s*system\n\s*#\s*files:\s*\\\.(\(ts\|tsx\)\|\(ts\|tsx\))\$', 'name: eslint (typescript)\n        entry: npx eslint\n        language: system\n        files: \\\\.(ts|tsx)$', content)
elif stack == 'js':
    content = re.sub(r'#\s*-\s*repo:\s*local\n\s*#\s*hooks:\n\s*#\s*-\s*id:\s*eslint\n\s*#\s*name:\s*eslint\n\s*#\s*entry:\s*npx\s*eslint\n\s*#\s*language:\s*system\n\s*#\s*files:\s*\\\.(\(js\|mjs\)\|\(js\|mjs\))\$', '- repo: local\n    hooks:\n      - id: eslint\n        name: eslint\n        entry: npx eslint\n        language: system\n        files: \\\\.(js|mjs)$', content)
elif stack == 'python':
    content = re.sub(r'#\s*-\s*repo:\s*https://github.com/astral-sh/ruff-pre-commit\n\s*#\s*rev:\s*\S+\n\s*#\s*hooks:\n\s*#\s*-\s*id:\s*ruff\n\s*#\s*args:\s*\[--fix\]', '- repo: https://github.com/astral-sh/ruff-pre-commit\n    rev: v0.6.0\n    hooks:\n      - id: ruff\n        args: [--fix]', content)
elif stack == 'go':
    content = re.sub(r'#\s*-\s*repo:\s*https://github.com/golangci/golangci-lint\n\s*#\s*rev:\s*\S+\n\s*#\s*hooks:\n\s*#\s*-\s*id:\s*golangci-lint', '- repo: https://github.com/golangci/golangci-lint\n    rev: v1.59.0\n    hooks:\n      - id: golangci-lint', content)
elif stack == 'rust':
    content = re.sub(r'#\s*-\s*repo:\s*local\n\s*#\s*hooks:\n\s*#\s*-\s*id:\s*cargo-fmt\n\s*#\s*name:\s*cargo fmt\n\s*#\s*entry:\s*cargo fmt -- --check\n\s*#\s*language:\s*system\n\s*#\s*files:\s*\\\.rs\$\n\s*#\s*-\s*id:\s*cargo-clippy\n\s*#\s*name:\s*cargo clippy\n\s*#\s*entry:\s*cargo clippy -- -D warnings\n\s*#\s*language:\s*system\n\s*#\s*files:\s*\\\.rs\$', '- repo: local\n    hooks:\n      - id: cargo-fmt\n        name: cargo fmt\n        entry: cargo fmt -- --check\n        language: system\n        files: \\\\.rs$\n      - id: cargo-clippy\n        name: cargo clippy\n        entry: cargo clippy -- -D warnings\n        language: system\n        files: \\\\.rs$', content)
elif stack == 'php':
    content = re.sub(r'#\s*-\s*repo:\s*local\n\s*#\s*hooks:\n\s*#\s*-\s*id:\s*pint\n\s*#\s*name:\s*laravel pint\n\s*#\s*entry:\s*\S+\n\s*#\s*language:\s*system\n\s*#\s*files:\s*\\\.php\$', '- repo: local\n    hooks:\n      - id: pint\n        name: laravel pint\n        entry: ./vendor/bin/pint --test\n        language: system\n        files: \\\\.php$', content)

with open('.pre-commit-config.yaml', 'w') as f:
    f.write(content)
" || echo "⚠️  Could not auto-uncomment pre-commit hooks. Please edit .pre-commit-config.yaml manually."
fi

# 5. Clean up the script itself?
read -rp "🗑️  Remove bootstrapper setup script? (y/n): " clean_self
if [ "$clean_self" = "y" ] || [ "$clean_self" = "Y" ]; then
    echo "👋 Cleaning up setup script..."
    rm -- "$0"
    if [ -f setup.ps1 ]; then rm setup.ps1; fi
fi

echo "------------------------------------------------"
echo "🎉 Setup complete! Your workspace is ready."
echo "👉 Next steps:"
echo "   1. Review CONTEXT.md and set up your goals."
echo "   2. Run: pre-commit install (if pre-commit is installed)"
echo "   3. Let the AI Agent read AGENTS.md and start coding!"
