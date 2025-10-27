#!/data/data/com.termux/files/usr/bin/bash
# ========================================
#  Termux Auto Install Script by Anwarul
#  GitHub: https://github.com/TheRealAnwarul/termux-auto-install
# ========================================

clear
echo "🔧 Starting Full Termux Setup..."
sleep 1

# ======= Update & Storage Permission ======= #
echo "📦 Updating Termux packages..."
pkg update -y && pkg upgrade -y
termux-setup-storage
termux-change-repo

# ======= Basic Tools ======= #
echo "⚙️ Installing essential packages..."
pkg install -y curl wget git zip unzip nano htop figlet screenfetch jq dnsutils

# ======= Development Languages ======= #
echo "💻 Installing Python, PHP, Node.js, FFmpeg, OpenSSH..."
pkg install -y python php nodejs ffmpeg openssh clang libffi openssl

# ======= Composer & Python Packages ======= #
echo "📦 Installing Composer & Python utilities..."
pkg install -y composer
pip install --upgrade pip setuptools requests httpie ddgr

# ======= Termux API ======= #
echo "📲 Installing Termux API..."
pkg install -y termux-api

# ======= Customization ======= #
echo "🎨 Adding custom banner and key layout..."
pkg install -y zsh cowsay
cd $HOME

# Custom Banner (MOTD)
cat > /data/data/com.termux/files/usr/etc/motd << 'EOF'

==============================
👋 Welcome to Termux, Anwarul!
💻 User: Anwarul@Termux
==============================

EOF

# Enable Extra Keys
mkdir -p ~/.termux
cat > ~/.termux/termux.properties << 'EOF'
extra-keys = [ \
 ['ESC','|','/','HOME','UP','END','PGUP','DEL'], \
 ['TAB','CTRL','ALT','LEFT','DOWN','RIGHT','PGDN','BKSP'] \
]
EOF

# ======= Clean Up ======= #
echo "🧹 Cleaning up unnecessary files..."
pkg autoclean && pkg clean
hash -r

# ======= Reload Settings ======= #
termux-reload-settings

echo ""
echo "✅ Setup Complete!"
echo "🎉 Welcome, Anwarul@Termux"
echo "🔹 Type 'screenfetch' or 'figlet Anwarul' to test your setup."
echo "🔹 Visit https://github.com/TheRealAnwarul/termux-auto-install for updates."
