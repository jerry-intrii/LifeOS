#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONTAINER_NAME="lifeos"

echo "Setting up LifeOS..."

# 檢測 shell 配置檔
if [ -n "$ZSH_VERSION" ] || [ "$SHELL" = "/bin/zsh" ]; then
    SHELL_RC="$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ] || [ "$SHELL" = "/bin/bash" ]; then
    SHELL_RC="$HOME/.bashrc"
else
    SHELL_RC="$HOME/.profile"
fi

# 加入 alias（如果不存在）
ALIAS_CMD="alias lifeos=\"docker compose -f $SCRIPT_DIR/docker-compose.yml exec $CONTAINER_NAME bash\""

if ! grep -q "alias lifeos=" "$SHELL_RC" 2>/dev/null; then
    echo "" >> "$SHELL_RC"
    echo "# LifeOS container alias" >> "$SHELL_RC"
    echo "$ALIAS_CMD" >> "$SHELL_RC"
    echo "Alias added to $SHELL_RC"
else
    echo "Alias already exists in $SHELL_RC"
fi

# 建構並啟動容器
echo "Building and starting container..."
docker compose -f "$SCRIPT_DIR/docker-compose.yml" up -d --build

echo ""
echo "Setup complete!"
echo ""
echo "Run 'source $SHELL_RC' or restart your terminal, then use:"
echo "  lifeos    - Enter the container"
echo ""
