FROM node:22-bookworm-slim

RUN apt-get update && apt-get install -y \
    build-essential \
    python3 \
    git \
    curl \
    jq \
    ripgrep \
    sqlite3 \
    node-pty \
    zip \
    tree \
    vim-tiny \
    gcc \
    libasound2-dev libx11-dev libxrandr-dev libxi-dev libgl1-mesa-dev libglu1-mesa-dev libxcursor-dev libxinerama-dev libwayland-dev libxkbcommon-dev \
    cmake \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g \
    @anthropic-ai/claude-code \
    @cloudcli-ai/cloudcli \
    task-master-ai

WORKDIR /app

EXPOSE 3001

ENV HOST=0.0.0.0
ENV SERVER_PORT=3001

CMD ["cloudcli"]
