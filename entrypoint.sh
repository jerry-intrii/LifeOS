#!/bin/bash

# 確保 PATH 在 .bashrc 中設置（進入容器時會載入）
if ! grep -q "PNPM_HOME" /root/.bashrc 2>/dev/null; then
    cat >> /root/.bashrc << 'EOF'
export PNPM_HOME="/root/.local/share/pnpm"
export PATH="$PNPM_HOME:/root/.local/bin:$PATH"
EOF
fi

# 配置目錄
mkdir -p /workspace/.claude /workspace/.happy-coder /workspace/.ssh /workspace/projects
touch /workspace/.gitconfig

ln -sf /workspace/.claude /root/.claude
ln -sf /workspace/.happy-coder /root/.happy-coder
ln -sf /workspace/.ssh /root/.ssh
ln -sf /workspace/.gitconfig /root/.gitconfig

# 快取目錄（加速重建）
mkdir -p /workspace/.cache/pnpm /workspace/.cache/uv
mkdir -p /root/.local/share /root/.cache
ln -sf /workspace/.cache/pnpm /root/.local/share/pnpm
ln -sf /workspace/.cache/uv /root/.cache/uv

# 自動生成 SSH key（如果不存在）
if [ ! -f /workspace/.ssh/id_ed25519 ]; then
    echo "Generating SSH key..."
    ssh-keygen -t ed25519 -C "lifeos-container" -f /workspace/.ssh/id_ed25519 -N ""
    echo ""
    echo "=========================================="
    echo "SSH public key (add to GitHub):"
    echo "=========================================="
    cat /workspace/.ssh/id_ed25519.pub
    echo "=========================================="
    echo ""
fi

exec "$@"
