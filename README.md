# BoxHarbor - Prowlarr

[![Docker Pulls](https://img.shields.io/docker/pulls/gaetanddr/prowlarr)](https://hub.docker.com/r/gaetanddr/prowlarr)
[![GitHub](https://img.shields.io/github/license/boxharbor/prowlarr)](https://github.com/BoxHarbor/prowlarr)

A lightweight, rootless-compatible Prowlarr container based on BoxHarbor's Alpine base image.

## Features

- 🪶 **Lightweight**: Alpine-based
- 🔒 **Rootless Compatible**: Works with Podman and Docker rootless
- 📁 **Persistent Config**: Store configuration in `/var/lib/prowlarr`
- 🌍 **Multi-arch**: Supports amd64, arm64
- 🔧 **Easy Customization**: Simple configuration management

## Quick Start

### Docker

```bash
docker run -d \
  --name prowlarr \
  -p 9696:9696 \
  -v $(pwd)/config:/var/lib/prowlarr \
  -e PUID=1000 \
  -e PGID=1000 \
  ghcr.io/boxharbor/prowlarr:latest
```

### Podman (Rootless)

```bash
podman run -d \
  --name prowlarr \
  -p 9696:9696 \
  -v $(pwd)/config:/var/lib/prowlarr:Z \
  -e PUID=1000 \
  -e PGID=1000 \
  ghcr.io/boxharbor/prowlarr:latest
```

### Docker Compose

```yaml
version: '3.8'

services:
  prowlarr:
    image: ghcr.io/boxharbor/prowlarr:latest
    container_name: prowlarr
    ports:
      - "9696:9696"
    volumes:
      - ./config:/config
    environment:
      - PUID=1000
      - PGID=1000
      - TZ=Etc/UTC
    restart: unless-stopped
```

## Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `PUID` | `1000` | User ID for file permissions |
| `PGID` | `1000` | Group ID for file permissions |
| `TZ` | `UTC` | Timezone |

## Volumes

| Path | Description |
|------|-------------|
| `/config` | Prowlarr configuration files |

## Ports

| Port | Description |
|------|-------------|
| `9696` | HTTP |

## Configuration

### First Run

On first run, default configuration files are created to `/var/lib/prowlarr`.

## Troubleshooting

### Permission Denied

Ensure PUID/PGID match your host user:

```bash
id -u  # Get your UID
id -g  # Get your GID
```

Set these in your docker run command or compose file.

### Port Already in Use

Change the host port:

```bash
docker run -d -p 9090:9696 ghcr.io/boxharbor/prowlarr:latest
```

### Configuration Errors

Check logs:

```bash
docker logs prowlarr
# or
podman logs prowlarr
```

## Building from Source

```bash
git clone https://github.com/BoxHarbor/prowlarr.git
cd prowlarr
docker build -t boxharbor/prowlarr:latest .
```

## Contributing

Contributions are welcome! Please read our [Contributing Guidelines](CONTRIBUTING.md) before submitting PRs.

## License

GPL-3.0 License - see [LICENSE](LICENSE) file for details.

## Support

- 💬 GitHub Issues: [Report bugs or request features](https://github.com/BoxHarbor/prowlarr/issues)
- 📖 Base Image: [BoxHarbor baseimage-alpine](https://github.com/BoxHarbor/baseimage-alpine)

---

Built with ❤️ by the BoxHarbor team