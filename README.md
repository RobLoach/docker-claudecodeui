# docker-claudecodeui

A Docker setup for running [Claude Code](https://claude.ai/code) and the [CloudCLI](https://github.com/siteboon/claudecodeui) web UI in an isolated container, with your local credentials and configuration passed through from the host.

## Requirements

- Docker and Docker Compose
- Claude Code credentials in `~/.claude`

## Usage

**Build and start:**
```bash
docker-compose up -d --build
```

**Stop:**
```bash
docker-compose down
```

**Shell into the container:**
```bash
docker-compose exec claudecodeui /bin/bash
```

**View logs:**
```bash
docker-compose logs -f
```

## Volume Mounts

| Host Path | Container Path | Notes |
|-----------|---------------|-------|
| `~/.claude` | `/root/.claude` | Claude Code config and session data |
| `~/.ssh` | `/root/.ssh` | SSH keys (read-only) |
| `~/.gitconfig` | `/root/.gitconfig` | Git config (read-only) |
| `~/.config/gh` | `/root/.config/gh` | GitHub CLI credentials (read-only) |
| `~/.npm` | `/root/.npm` | npm cache |
| `~/.claude-code-ui` | `/root/.claude-code-ui` | CloudCLI state |
| `~/cloudcodeui` | `/app` | Working directory for your projects |

Place projects you want to work on inside `~/cloudcodeui` on the host — they will appear as `/app` inside the container.

## Configuration

The web UI port and host are set via environment variables in [docker-compose.yml](docker-compose.yml):

```yaml
environment:
  - HOST=0.0.0.0
  - SERVER_PORT=3001
```

Change `3001` in both `ports` and `SERVER_PORT` if you need a different port.

## License

[MIT](LICENSE)