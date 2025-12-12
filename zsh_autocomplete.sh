#!/bin/bash

set -e

echo "🚀 Setting up Zsh auto-completion and enhancements..."

# Check if zsh is installed
if ! command -v zsh &>/dev/null; then
    echo "❌ Error: zsh is not installed"
    exit 1
fi

# Check if git is installed
if ! command -v git &>/dev/null; then
    echo "❌ Error: git is not installed"
    echo "📦 Installing Xcode Command Line Tools..."
    xcode-select --install
    echo "⏳ Please complete the installation and run this script again"
    exit 1
fi

# Create plugin directory
echo "📁 Creating plugin directory..."
mkdir -p ~/.zsh

# Install autosuggestions
if [ -d ~/.zsh/zsh-autosuggestions ]; then
    echo "♻️  zsh-autosuggestions already installed, updating..."
    cd ~/.zsh/zsh-autosuggestions && git pull && cd -
else
    echo "📥 Installing zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
fi

# Install syntax highlighting
if [ -d ~/.zsh/zsh-syntax-highlighting ]; then
    echo "♻️  zsh-syntax-highlighting already installed, updating..."
    cd ~/.zsh/zsh-syntax-highlighting && git pull && cd -
else
    echo "📥 Installing zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting
fi

# Backup existing .zshrc
if [ -f ~/.zshrc ]; then
    echo "💾 Backing up existing .zshrc to ~/.zshrc.backup"
    cp ~/.zshrc ~/.zshrc.backup
fi

# Check if config already exists
if grep -q "zsh-autosuggestions.zsh" ~/.zshrc 2>/dev/null; then
    echo "⚠️  Configuration already exists in .zshrc, skipping..."
else
    echo "⚙️  Adding configuration to ~/.zshrc..."
    cat >>~/.zshrc <<'EOF'

# Auto-completion setup
autoload -Uz compinit
compinit

# Completion behavior
setopt menucomplete
setopt auto_menu
setopt completeinword

# Plugins
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
EOF
fi

echo ""
echo "✅ Installation complete!"
echo ""
echo "To activate the changes, run:"
echo "  source ~/.zshrc"
echo ""
echo "Or restart your terminal."
