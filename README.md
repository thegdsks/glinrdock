# GLINRDOCK

🚀 **Production-ready container management system with web UI**

GLINRDOCK provides a powerful, intuitive interface for managing Docker containers with advanced features like automatic SSL/TLS, reverse proxy, CI/CD integration, and comprehensive monitoring.

## ⚡ Quick Install

### Linux/macOS (Homebrew)
```bash
brew tap gdsks/glinrdock
brew install glinrdock
glinrdockd --version
```

### Linux (Direct Download)
```bash
# Download latest release
curl -sSL https://github.com/gdsks/glinrdock/releases/latest/download/glinrdock-0.1.0-beta-linux-amd64.tar.gz | tar -xz
cd glinrdock-0.1.0-beta-linux-amd64
sudo ./install.sh
```

### Docker
```bash
docker pull ghcr.io/gdsks/glinrdock:latest
docker run -d -p 8080:8080 --name glinrdock \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -e ADMIN_TOKEN=$(openssl rand -base64 32) \
  ghcr.io/gdsks/glinrdock:latest
```

### Ubuntu/Debian (Snap)
```bash
sudo snap install glinrdock
sudo snap connect glinrdock:docker
```

## 🌟 Features

- **Web-Based Management** - Intuitive interface for container operations
- **Automatic SSL/TLS** - Let's Encrypt integration with auto-renewal
- **Reverse Proxy** - Built-in nginx with automatic configuration
- **CI/CD Integration** - GitHub webhooks and deployment automation
- **Multi-Environment** - Development, staging, and production support
- **Advanced Monitoring** - Real-time metrics and health checks
- **Secure by Default** - Encrypted secrets, token authentication
- **Cross-Platform** - Linux, macOS, Windows support

## 📚 Documentation

- [Installation Guide](https://docs.glinrdock.dev/installation)
- [Quick Start](https://docs.glinrdock.dev/quickstart)  
- [Configuration](https://docs.glinrdock.dev/configuration)
- [API Reference](https://docs.glinrdock.dev/api)
- [Troubleshooting](https://docs.glinrdock.dev/troubleshooting)

## 🔐 Security

All binaries are cryptographically signed and verified. Never download GLINRDOCK from unofficial sources.

**Verify signatures:**
```bash
# GPG verification (coming soon)
gpg --verify glinrdock-0.1.0-beta-linux-amd64.tar.gz.sig

# SHA256 checksums
sha256sum -c glinrdock-0.1.0-beta-linux-amd64.tar.gz.sha256
```

## 📦 Available Packages

| Platform | Architecture | Package Format | Status |
|----------|-------------|----------------|---------|
| Linux | amd64 | tar.gz, .deb, .rpm, snap | ✅ |
| Linux | arm64 | tar.gz, .deb, .rpm, snap | ✅ |  
| macOS | amd64 | tar.gz, homebrew | ✅ |
| macOS | arm64 | tar.gz, homebrew | ✅ |
| Windows | amd64 | tar.gz, chocolatey | 🔄 |
| Docker | multi-arch | container | ✅ |

## 🚀 Quick Start

1. **Install GLINRDOCK**
   ```bash
   curl -sSL https://install.glinrdock.dev | bash
   ```

2. **Start the service**
   ```bash
   sudo systemctl start glinrdock
   ```

3. **Open web interface**
   ```bash
   open http://localhost:8080
   ```

4. **Login with your admin token**
   ```bash
   # Token is displayed during installation
   # Or check: sudo journalctl -u glinrdock
   ```

## 💡 Use Cases

- **Development Teams** - Streamline container workflows
- **DevOps Engineers** - Automate deployments and monitoring  
- **System Administrators** - Centralized container management
- **Startups** - Rapid prototyping and scaling
- **Enterprises** - Production-grade orchestration

## 🆘 Support

- **Documentation**: https://docs.glinrdock.dev
- **Community**: https://discord.gg/glinrdock
- **Issues**: https://github.com/gdsks/glinrdock/issues
- **Security**: security@glinrdock.dev

## 📄 License

GLINRDOCK is proprietary software. See [LICENSE](LICENSE) for details.

---

**Made with ❤️ by the GLINRDOCK team**

*Container management simplified.*
