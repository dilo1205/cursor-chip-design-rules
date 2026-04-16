#!/usr/bin/env bash
set -euo pipefail

# cursor-chip-design-rules installer
# Copies .mdc rule files into .cursor/rules/ of the target project directory.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RULES_SRC="$SCRIPT_DIR/rules"

# Target directory: first argument, or current working directory
TARGET_DIR="${1:-.}"
RULES_DST="$TARGET_DIR/.cursor/rules"

if [ ! -d "$RULES_SRC" ]; then
  echo "ERROR: rules/ directory not found in $SCRIPT_DIR"
  exit 1
fi

RULE_COUNT=$(find "$RULES_SRC" -name '*.mdc' | wc -l | tr -d ' ')
if [ "$RULE_COUNT" -eq 0 ]; then
  echo "ERROR: No .mdc files found in $RULES_SRC"
  exit 1
fi

echo "╔══════════════════════════════════════════════════╗"
echo "║  Cursor Chip Design Rules Installer             ║"
echo "╚══════════════════════════════════════════════════╝"
echo ""
echo "Source : $RULES_SRC"
echo "Target : $RULES_DST"
echo "Rules  : $RULE_COUNT files"
echo ""

mkdir -p "$RULES_DST"

INSTALLED=0
for f in "$RULES_SRC"/*.mdc; do
  fname=$(basename "$f")
  cp "$f" "$RULES_DST/$fname"
  echo "  [OK] $fname"
  INSTALLED=$((INSTALLED + 1))
done

echo ""
echo "Done! $INSTALLED rule files installed to $RULES_DST"
echo ""
echo "The rules will activate automatically when you:"
echo "  - Open .sv/.v files    → RTL Design rules"
echo "  - Open tb/*_tb.sv      → Verification rules"
echo "  - Open .sdc files      → STA/Synthesis rules"
echo "  - Open fpga/*.xdc      → FPGA rules"
echo "  - ... and more (see README.md for full list)"
echo ""
echo "Overview rule (chip-design-overview) is always active."
