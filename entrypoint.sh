#!/bin/bash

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
