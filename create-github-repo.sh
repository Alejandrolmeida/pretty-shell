#!/bin/bash

# Setup script to create GitHub repository
# Run this after authenticating with GitHub CLI

set -e

echo "🚀 Creating GitHub repository for Pretty Shell..."
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check if gh is installed
if ! command -v gh &> /dev/null; then
    echo -e "${YELLOW}GitHub CLI (gh) is not installed.${NC}"
    echo "Install it with: sudo apt install gh"
    exit 1
fi

# Check authentication
echo "Checking GitHub CLI authentication..."
if ! gh auth status &> /dev/null; then
    echo -e "${YELLOW}GitHub CLI is not authenticated.${NC}"
    echo ""
    echo "Please authenticate with GitHub:"
    echo "  gh auth login"
    echo ""
    exit 1
fi

echo -e "${GREEN}✓ GitHub CLI is authenticated${NC}"
echo ""

# Create repository
echo "Creating repository 'pretty-shell'..."
gh repo create pretty-shell \
    --public \
    --source=. \
    --description "Beautiful and optimized terminal configuration for Bash and PowerShell with Oh-My-Posh themes" \
    --push

echo ""
echo -e "${GREEN}✅ Repository created successfully!${NC}"
echo ""
echo -e "${BLUE}Repository URL:${NC}"
gh repo view --web --json url -q .url

echo ""
echo "🎉 Your repository is now live on GitHub!"
