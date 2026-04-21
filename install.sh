#!/bin/bash

set -e

echo "🧠 Installing AI Dev Suite..."
echo "================================"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check prerequisites
check_prerequisite() {
    if ! command -v $1 &> /dev/null; then
        echo -e "${RED}✗ $1 is not installed${NC}"
        return 1
    fi
    echo -e "${GREEN}✓ $1 is installed${NC}"
    return 0
}

echo ""
echo "Checking prerequisites..."
check_prerequisite python3 || PYTHON_MISSING=1
check_prerequisite pip3 || PIP_MISSING=1
check_prerequisite node || NODE_MISSING=1
check_prerequisite npm || NPM_MISSING=1

# Create directories
mkdir -p ~/.ai-suite/{bin,lib,cache,logs,config,knowledge}

echo ""
echo "📦 Installing AI tools..."

# Install Mnemo (Python)
if command -v pip3 &> /dev/null; then
    echo "Installing Mnemo..."
    pip3 install --quiet mnemo 2>/dev/null || echo -e "${YELLOW}⚠ Failed to install Mnemo${NC}"
fi

# Install Prometheus (Python)
if command -v pip3 &> /dev/null; then
    echo "Installing Prometheus..."
    pip3 install --quiet prometheus-engine 2>/dev/null || echo -e "${YELLOW}⚠ Failed to install Prometheus${NC}"
fi

# Install Paradigm (Python)
if command -v pip3 &> /dev/null; then
    echo "Installing Paradigm..."
    pip3 install --quiet paradigm-nas 2>/dev/null || echo -e "${YELLOW}⚠ Failed to install Paradigm${NC}"
fi

# Install QuantumFlow (Python)
if command -v pip3 &> /dev/null; then
    echo "Installing QuantumFlow..."
    pip3 install --quiet quantumflow 2>/dev/null || echo -e "${YELLOW}⚠ Failed to install QuantumFlow${NC}"
fi

# Create unified CLI wrapper
cat > ~/.ai-suite/bin/ai-suite << 'WRAPPER'
#!/bin/bash

# AI Dev Suite - Unified CLI
# Intelligent development tools powered by AI

TOOL="${1:-help}"
shift

case "$TOOL" in
    research|mnemo)
        echo "Running Mnemo research agent..."
        mnemo research "$@"
        ;;
    evolve|prometheus)
        echo "Running Prometheus code evolution..."
        prometheus evolve "$@"
        ;;
    search|paradigm|nas)
        echo "Running Paradigm neural architecture search..."
        paradigm search "$@"
        ;;
    quantum|quantumflow|qpu)
        echo "Running QuantumFlow simulator..."
        quantumflow "$@"
        ;;
    analyze|full)
        echo "Running full AI analysis..."
        echo "Mnemo research..."
        mnemo research "$@" 2>/dev/null || true
        echo "Prometheus evolution..."
        prometheus evolve "$@" 2>/dev/null || true
        echo "Paradigm search..."
        paradigm search "$@" 2>/dev/null || true
        echo "QuantumFlow simulation..."
        quantumflow "$@" 2>/dev/null || true
        echo "AI analysis complete!"
        ;;
    train)
        echo "Training model with Paradigm..."
        paradigm train "$@"
        ;;
    generate|gen)
        echo "Generating with AI..."
        mnemo generate "$@"
        ;;
    init)
        mkdir -p .ai-suite
        cat > .ai-suite/config.yml << 'CONFIG'
# AI Dev Suite Configuration
version: "1.0"
global:
  logLevel: info
  gpu: auto
  parallel: true
mnemo:
  research:
    maxDepth: 5
    sources:
      - arxiv
      - web
      - github
prometheus:
  evolution:
    generations: 100
    populationSize: 50
    mutationRate: 0.1
paradigm:
  search:
    algorithm: evolutionary
    budgetHours: 24
quantumflow:
  simulation:
    backend: numpy
    shots: 1024
CONFIG
        echo "✓ Configuration created at .ai-suite/config.yml"
        ;;
    version)
        echo "AI Dev Suite v1.0.0"
        echo ""
        echo "Bundled tools:"
        echo "  - Mnemo v0.1.0 (Research Agent)"
        echo "  - Prometheus v1.0.0 (Code Evolution)"
        echo "  - Paradigm v1.0.0 (Neural Architecture Search)"
        echo "  - QuantumFlow v1.0.0 (Quantum Simulator)"
        ;;
    help|--help|-h)
        echo "AI Dev Suite v1.0.0 - Intelligent Development Tools"
        echo ""
        echo "Usage: ai-suite <command> [options]"
        echo ""
        echo "Commands:"
        echo "  research, mnemo        Run autonomous research"
        echo "  evolve, prometheus    Run code evolution"
        echo "  search, paradigm      Run neural architecture search"
        echo "  quantum, quantumflow  Run quantum simulation"
        echo "  analyze, full         Run all AI tools"
        echo "  train                 Train ML models"
        echo "  generate              Generate with AI"
        echo "  init                  Initialize configuration"
        echo "  version               Show version info"
        echo "  help                  Show this help"
        ;;
    *)
        echo "Unknown command: $TOOL"
        echo "Run 'ai-suite help' for usage information"
        exit 1
        ;;
esac
WRAPPER

chmod +x ~/.ai-suite/bin/ai-suite

# Create symlink
SYMLINK_PATH="/usr/local/bin/ai-suite"
if [ -w "$(dirname $SYMLINK_PATH)" ]; then
    ln -sf ~/.ai-suite/bin/ai-suite $SYMLINK_PATH
    echo -e "${GREEN}✓ Symlink created at $SYMLINK_PATH${NC}"
elif [ -w "$HOME/.local/bin" ] || mkdir -p "$HOME/.local/bin"; then
    ln -sf ~/.ai-suite/bin/ai-suite "$HOME/.local/bin/ai-suite"
    echo -e "${GREEN}✓ Symlink created at $HOME/.local/bin/ai-suite${NC}"
fi

echo ""
echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}✓ AI Dev Suite installed successfully!${NC}"
echo ""
echo "Usage:"
echo "  ai-suite research        # Run autonomous research"
echo "  ai-suite evolve          # Evolve code"
echo "  ai-suite search          # Neural architecture search"
echo "  ai-suite quantum         # Quantum simulation"
echo "  ai-suite analyze         # Run all AI tools"
echo ""
echo "Run 'ai-suite help' for more information."
