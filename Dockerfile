FROM rockylinux:9

RUN dnf update -y && dnf install -y --allowerasing \
    curl wget git vim openssh-clients \
    gcc gcc-c++ make which procps-ng \
    && dnf clean all

# Python + uv
RUN dnf install -y python3.11 python3.11-pip python3.11-devel \
    && alternatives --install /usr/bin/python3 python3 /usr/bin/python3.11 1 \
    && dnf clean all \
    && curl -LsSf https://astral.sh/uv/install.sh | sh

ENV PATH="/root/.local/bin:$PATH"

# Node.js + pnpm
ENV SHELL="/bin/bash"
ENV PNPM_HOME="/root/.local/share/pnpm"
ENV PATH="$PNPM_HOME:$PATH"

RUN curl -fsSL https://rpm.nodesource.com/setup_20.x | bash - \
    && dnf install -y nodejs \
    && dnf clean all \
    && npm install -g pnpm \
    && pnpm setup

# Claude Code + Happy CLI
RUN pnpm add -g @anthropic-ai/claude-code happy-coder

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

WORKDIR /workspace

ENTRYPOINT ["/entrypoint.sh"]
CMD ["/bin/bash"]
