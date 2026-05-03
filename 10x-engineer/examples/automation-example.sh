#!/bin/bash

# Example: Simple automation script that embodies 10x principles
#
# This script automates the common task of creating a new feature branch,
# setting up the basic structure, and opening it in your editor.
#
# 10x Principles Applied:
# - Automates repetitive tasks (branch creation, file setup)
# - Reduces cognitive load (consistent structure)
# - Helps whole team (everyone can use this)
# - Simple and maintainable (no over-engineering)

set -e  # Exit on error

# Configuration
FEATURE_PREFIX="feature/"
MAIN_BRANCH="main"

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_step() {
    echo -e "${BLUE}==>${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

# Check if feature name is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <feature-name>"
    echo "Example: $0 user-authentication"
    exit 1
fi

FEATURE_NAME="$1"
BRANCH_NAME="${FEATURE_PREFIX}${FEATURE_NAME}"

print_step "Creating feature branch: ${BRANCH_NAME}"

# Ensure we're on main and up to date
git checkout ${MAIN_BRANCH}
git pull origin ${MAIN_BRANCH}

# Create and checkout new branch
git checkout -b ${BRANCH_NAME}

print_success "Branch created: ${BRANCH_NAME}"

# Create basic directory structure (if needed)
# Uncomment and customize based on your project structure
# mkdir -p "src/features/${FEATURE_NAME}"
# mkdir -p "tests/features/${FEATURE_NAME}"

print_step "Setting up feature structure"

# Create a TODO file for the feature
cat > "FEATURE_TODO.md" << EOF
# TODO: ${FEATURE_NAME}

## Overview
[Brief description of what this feature does]

## Tasks
- [ ] Implement core functionality
- [ ] Add unit tests
- [ ] Add integration tests
- [ ] Update documentation
- [ ] Add error handling
- [ ] Code review
- [ ] QA testing

## Notes
[Any important notes, decisions, or context]

## Done
[Move completed tasks here with date]
EOF

print_success "Created FEATURE_TODO.md"

# Open in editor (customize based on your editor)
# Uncomment the one you use:
# code .                    # VS Code
# cursor .                  # Cursor
# idea .                    # IntelliJ IDEA
# subl .                    # Sublime Text

print_success "Feature setup complete!"
echo ""
echo "Next steps:"
echo "  1. Edit FEATURE_TODO.md with your plan"
echo "  2. Implement the feature"
echo "  3. Write tests"
echo "  4. Create PR with: gh pr create"
echo ""
echo "Happy coding! 🚀"
