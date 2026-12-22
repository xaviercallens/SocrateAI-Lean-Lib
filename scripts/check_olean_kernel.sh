#!/usr/bin/env bash
# ==============================================================================
# SocrateAI-Lean-Lib: Independent Lean 4 Kernel OLean Checker
# ==============================================================================
# Leverages the Lean 4 community kernel verification pattern (lean4checker).
# Verifies that all emitted .olean files in .lake/build/lib/ are valid, sound,
# and loadable in a clean, non-interactive Lean 4 kernel environment.
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

cd "${ROOT_DIR}"

echo "══════════════════════════════════════════════════════════════════"
echo "      SocrateAI Lean 4 Kernel & OLean Integrity Verification      "
echo "══════════════════════════════════════════════════════════════════"

# 1. Check Lake build artifacts exist
if [ ! -d ".lake/build/lib" ]; then
    echo "[*] Compiling library to generate .olean binaries..."
    lake build SocrateAI Tests
fi

echo "[*] Scanning compiled .olean binaries in .lake/build/lib..."
OLEAN_COUNT=$(find .lake/build/lib -name "*.olean" | wc -l)
echo "[+] Found ${OLEAN_COUNT} compiled .olean binaries."

# Never report clean on nothing. With an empty build directory this script used to find zero
# binaries and still finish with "0 corruption, 0 memory faults".
if [ "${OLEAN_COUNT}" -eq 0 ]; then
    echo "❌ No .olean binaries found: nothing was verified. Build the library first." >&2
    exit 1
fi

# 2. Check for optional external lean4checker if installed
CHECK_PERFORMED="imported cleanly through a pristine kernel (not an olean integrity replay)"
if command -v lean4checker >/dev/null 2>&1; then
    echo "[*] Invoking external 'lean4checker' (official community tool)..."
    lean4checker
    echo "✅ lean4checker passed successfully!"
    CHECK_PERFORMED="replayed through lean4checker"
else
    echo "[*] 'lean4checker' binary not in PATH. Running native Lean 4 kernel import check..."
    
    # Verify clean import through a pristine Lean 4 kernel instance
    lake env lean --stdin << 'EOF'
import SocrateAI
import Tests
#eval IO.println "✅ Kernel environment initialized: All SocrateAI and Tests modules imported cleanly."
EOF
fi

echo ""
echo "══════════════════════════════════════════════════════════════════"
# Say what was actually done. Without lean4checker this is an import, which does not replay the
# environment through the kernel and so cannot speak about corruption or memory faults.
echo "✅ ${OLEAN_COUNT} .olean binaries: ${CHECK_PERFORMED}"
echo "══════════════════════════════════════════════════════════════════"
