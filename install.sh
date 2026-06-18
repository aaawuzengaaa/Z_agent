#!/bin/bash

# Z_agent CLI Installer
# Usage: curl -fsSL https://raw.githubusercontent.com/AgentWorld/Z_agent/main/install.sh | bash
#        curl -fsSL https://raw.githubusercontent.com/AgentWorld/Z_agent/main/install.sh | bash

set -e

Z_AGENT_VERSION="${Z_AGENT_VERSION:-latest}"
INSTALL_DIR="${HOME}/.z_agent/bin"
Z_AGENT_BIN="${INSTALL_DIR}/z_agent"
Z_AGENT_LOCAL_BIN="${INSTALL_DIR}/z_agent-local"
Z_AGENT_STAGING_BIN="${INSTALL_DIR}/z_agent-staging"
REPO="AgentWorld/Z_agent"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[Z_agent]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[Z_agent]${NC} $1"; }
log_error() { echo -e "${RED}[Z_agent]${NC} $1"; }
log_step() { echo -e "${BLUE}[Z_agent]${NC} $1"; }

# Detect OS & Arch
OS="$(uname -s)"
case "${OS}" in
    Linux*)  PLATFORM="linux" ;;
    Darwin*) PLATFORM="darwin" ;;
    *)       log_error "Unsupported platform: ${OS}"; exit 1 ;;
esac

ARCH="$(uname -m)"
case "${ARCH}" in
    x86_64)  ARCH="x64" ;;
    arm64|aarch64) ARCH="arm64" ;;
    *)       log_error "Unsupported architecture: ${ARCH}"; exit 1 ;;
esac

log_info "Installing Z_agent CLI v${Z_AGENT_VERSION} for ${PLATFORM}/${ARCH}..."

# Check prerequisites
if ! command -v node &> /dev/null; then
    log_error "Node.js is required but not installed."
    log_error "Install from: https://nodejs.org"
    exit 1
fi

NODE_VERSION=$(node -v | sed 's/v//' | cut -d. -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    log_error "Node.js 18+ required, but found $(node -v)"
    exit 1
fi

# Create install directory
mkdir -p "${INSTALL_DIR}"

# Method 1: Build from source (recommended)
install_from_source() {
    log_step "Building from source..."

    # Check if git is available
    if ! command -v git &> /dev/null; then
        log_error "git is required to install from source"
        return 1
    fi

    TEMP_DIR=$(mktemp -d)
    trap "rm -rf ${TEMP_DIR}" EXIT

    log_info "Cloning ${REPO}..."

    if [ "${Z_AGENT_VERSION}" = "latest" ]; then
        git clone --depth 1 "https://github.com/${REPO}.git" "${TEMP_DIR}/z_agent"
    else
        git clone --depth 1 --branch "${Z_AGENT_VERSION}" "https://github.com/${REPO}.git" "${TEMP_DIR}/z_agent"
    fi

    cd "${TEMP_DIR}/z_agent"

    log_info "Installing dependencies..."
    npm install

    log_info "Building CLI..."
    npm run build

    # Copy built files
    mkdir -p "${INSTALL_DIR}"
    cp -r cli/dist "${INSTALL_DIR}/dist"
    cp cli/bin/z_agent.js "${Z_AGENT_BIN}"
    cp cli/bin/z_agent-local.js "${Z_AGENT_LOCAL_BIN}"
    cp cli/bin/z_agent-staging.js "${Z_AGENT_STAGING_BIN}"
    chmod +x "${Z_AGENT_BIN}"
    chmod +x "${Z_AGENT_LOCAL_BIN}"
    chmod +x "${Z_AGENT_STAGING_BIN}"

    log_info "Build complete!"
    return 0
}

# Method 2: Direct npm install (if package is published)
install_via_npm() {
    if command -v npm &> /dev/null; then
        log_step "Trying npm install..."
        if npm install -g z_agent 2>/dev/null; then
            log_info "Installed via npm"
            return 0
        fi
    fi
    return 1
}

# Try install methods in order
if install_from_source; then
    log_info "Z_agent CLI installed successfully!"
else
    log_error "Installation failed"
    exit 1
fi

# Add to PATH
add_to_path() {
    local shell_rc=""
    case "${SHELL}" in
        *zsh*) shell_rc="${HOME}/.zshrc" ;;
        *bash*) shell_rc="${HOME}/.bashrc" ;;
        *)     shell_rc="${HOME}/.profile" ;;
    esac

    if [ -f "${shell_rc}" ]; then
        if ! grep -qF "${INSTALL_DIR}" "${shell_rc}"; then
            echo "" >> "${shell_rc}"
            echo "# Z_agent CLI" >> "${shell_rc}"
            echo "export PATH=\"${INSTALL_DIR}:\${PATH}\"" >> "${shell_rc}"
            log_info "Added ${INSTALL_DIR} to PATH in ${shell_rc}"
            log_info "Run: source ${shell_rc}"
        fi
    fi
}

add_to_path

echo ""
log_info "Installation complete!"
echo ""
echo "  Next steps:"
echo "    1. Run: source ~/.zshrc  (or restart your terminal)"
echo "    2. Run: z_agent setup"
echo ""
echo "  Commands:"
echo "    z_agent setup              # First-time configuration"
echo "    z_agent-local setup        # First-time configuration (local :8000)"
echo "    z_agent-staging setup      # First-time configuration (staging)"
echo "    z_agent chat               # Natural language interface"
echo "    z_agent brand init <name>  # Create brand profile"
echo "    z_agent doctor             # Verify environment"
echo ""
