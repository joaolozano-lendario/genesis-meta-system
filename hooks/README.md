# GENESIS Hooks

**Version:** 1.0
**Purpose:** Automated quality and validation for GENESIS
**Story:** 1.3 - Hooks de Automacao

---

## Overview

GENESIS uses Git hooks and validation scripts to ensure quality at two levels:

1. **Development-time**: Validates GENESIS expansion pack structure on commit
2. **Generation-time**: Validates systems produced by GENESIS

---

## Available Hooks

### 1. Pre-Commit Validation (`pre-commit-validate.sh`)

**Purpose:** Validates GENESIS expansion pack structure before commits

**Checks:**
- STATE.yaml exists and has required sections
- Required directories exist (agents/, tasks/, workflows/, etc.)
- YAML syntax is valid (no tabs, proper formatting)
- Templates have required sections
- No placeholder content in final files
- Cross-references between components are valid

**When it runs:** Automatically on `git commit` (after installation)

**Example output:**
```
============================================
   GENESIS Structure Validation
============================================

Checking Rule 1: STATE.yaml integrity...
  STATE.yaml structure valid

Checking Rule 2: Required directories...
  All required directories exist

Checking Rule 3: YAML syntax validation...
  YAML syntax appears valid

...

Violations: 0
Warnings: 2

COMMIT ALLOWED with 2 warning(s)
```

---

### 2. Post-Generate Validation (`post-generate-check.sh`)

**Purpose:** Validates a generated system meets quality standards

**Checks:**
- Core structure (CLAUDE.md, config.yaml, required dirs)
- CLAUDE.md quality (required sections, no placeholders, substantial content)
- Agent validation (IDE-FILE-RESOLUTION, devLoadAlwaysFiles, persona)
- Task validation (inputs, outputs, validation criteria)
- Workflow validation (phases, gates/checkpoints)
- Cross-reference integrity (references match actual files)

**When it runs:** Manually after GENESIS generates a system

**Usage:**
```bash
./expansion-packs/meta-sistema/hooks/post-generate-check.sh outputs/systems/my-system
```

**Example output:**
```
============================================
   GENESIS Post-Generate Validation
============================================

Validating: outputs/systems/my-system

[1/6] Core Structure
  PASS CLAUDE.md exists
  PASS config.yaml exists
  PASS agents/ directory exists
  ...

[2/6] CLAUDE.md Quality
  PASS CLAUDE.md has '## Overview'
  PASS CLAUDE.md has '## Agents'
  ...

...

============================================
   Validation Report
============================================

Total Checks: 28
  Passed:   25
  Failed:   0
  Warnings: 3

Quality Score: 89%

GOOD - System is functional but has room for improvement

VALIDATION PASSED
```

---

## Installation

### Install All Hooks (Recommended)

```bash
# From project root
./expansion-packs/meta-sistema/hooks/install-hooks.sh
```

This will:
1. Create pre-commit-genesis hook in `.git/hooks/`
2. Chain with existing pre-commit hooks (if any)
3. Make all hooks executable

### Manual Installation

```bash
# Link pre-commit hook
ln -sf ../../../expansion-packs/meta-sistema/hooks/pre-commit-validate.sh \
       .git/hooks/pre-commit-genesis
chmod +x .git/hooks/pre-commit-genesis

# Add to pre-commit (or create it)
echo '#!/bin/bash
.git/hooks/pre-commit-genesis || exit 1
exit 0' > .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
```

---

## Usage

### Development Workflow

Once installed, hooks run automatically:

```bash
# Make changes to GENESIS
vim expansion-packs/meta-sistema/agents/new-agent.md

# Stage changes
git add .

# Commit (hook runs automatically)
git commit -m "feat: add new agent"

# If violations found:
# ============================================
#    GENESIS Structure Validation
# ============================================
# ...
# COMMIT REJECTED: 1 violation(s) found
# Fix the violations above and try again.

# Fix issues and retry
vim expansion-packs/meta-sistema/agents/new-agent.md
git add .
git commit -m "feat: add new agent"
```

### Validating Generated Systems

After GENESIS generates a system:

```bash
# Run validation
./expansion-packs/meta-sistema/hooks/post-generate-check.sh \
    outputs/systems/customer-support-ai

# Review report and fix issues if needed
```

### Manual Testing

Test hooks without committing:

```bash
# Test pre-commit validation
./expansion-packs/meta-sistema/hooks/pre-commit-validate.sh

# Test post-generate validation
./expansion-packs/meta-sistema/hooks/post-generate-check.sh \
    path/to/system
```

---

## Bypassing Hooks

**Use with extreme caution:**

```bash
# Skip pre-commit hooks (NOT recommended)
git commit --no-verify -m "message"
```

**Note:** Even if bypassed locally, CI/CD pipelines should run the same validations.

---

## Hook Development Guidelines

### Creating New Hooks

1. Follow the script template:

```bash
#!/bin/bash
# ============================================
# GENESIS - Hook Name
# ============================================
# Version: 1.0
# Purpose: What this hook validates
# ============================================

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo ""
echo -e "${CYAN}============================================${NC}"
echo -e "${CYAN}   Hook Title${NC}"
echo -e "${CYAN}============================================${NC}"
echo ""

# Track issues
violations=0
warnings=0

# Validation logic here...

# Exit with appropriate code
if [ $violations -gt 0 ]; then
    echo -e "${RED}FAILED: $violations violation(s)${NC}"
    exit 1
else
    echo -e "${GREEN}PASSED${NC}"
    exit 0
fi
```

2. Add to `install-hooks.sh`
3. Update this README
4. Test thoroughly before merging

### Exit Codes

- `0` - Success (commit allowed / validation passed)
- `1` - Failure (commit rejected / validation failed)

### Output Guidelines

- Use colors for visibility
- Clear section headers
- Provide specific error messages
- Include fix suggestions
- Show summary at the end

---

## Validation Rules Reference

### Pre-Commit Rules

| Rule | Check | Severity |
|------|-------|----------|
| 1 | STATE.yaml exists with required sections | Violation |
| 2 | Required directories exist | Warning |
| 3 | YAML syntax valid (no tabs) | Violation |
| 4 | Templates have required sections | Warning |
| 5 | No placeholder content | Warning |
| 6 | Cross-references valid | Warning |

### Post-Generate Rules

| Section | Check | Severity |
|---------|-------|----------|
| Core | CLAUDE.md exists | Fail |
| Core | config.yaml exists | Fail |
| Core | Required dirs exist | Fail |
| CLAUDE.md | Has required sections | Fail |
| CLAUDE.md | No placeholders | Fail |
| CLAUDE.md | Substantial content | Warning |
| Agents | IDE-FILE-RESOLUTION | Warning |
| Agents | devLoadAlwaysFiles | Warning |
| Agents | Persona/role defined | Warning |
| Tasks | Inputs defined | Warning |
| Tasks | Outputs defined | Warning |
| Tasks | Validation criteria | Warning |
| Workflows | Phases/steps defined | Warning |
| Workflows | Gates/checkpoints | Warning |
| Cross-ref | References match files | Fail |

---

## Troubleshooting

### Hook Not Running

```bash
# Check if installed
ls -la .git/hooks/pre-commit*

# Reinstall
./expansion-packs/meta-sistema/hooks/install-hooks.sh
```

### Permission Denied

```bash
# Make hooks executable
chmod +x expansion-packs/meta-sistema/hooks/*.sh
chmod +x .git/hooks/pre-commit*
```

### False Positives

If a check fails incorrectly:

1. Review the specific rule in this README
2. Check if your file follows the expected format
3. If the rule needs adjustment, update the hook script
4. Create an issue if it's a bug

### Testing Individual Checks

```bash
# Test specific validation
grep -q "IDE-FILE-RESOLUTION" path/to/agent.md && echo "Found" || echo "Missing"
```

---

## Related Documentation

- **GENESIS STATE:** `expansion-packs/meta-sistema/STATE.yaml`
- **Templates:** `expansion-packs/meta-sistema/templates/`
- **Knowledge:** `expansion-packs/meta-sistema/knowledge/`
- **AIOS Hooks Reference:** `.aios-core/hooks/`

---

## Principles Applied

These hooks embody GENESIS principles:

- **P13: Validation-Layered** - Multiple validation points (dev-time, gen-time)
- **P16: Never-Trust-Generated** - Always validate generated output
- **P18: Elicitation-Non-Negotiable** - Enforce checkpoints through gates validation
- **M2: Meta-Systemic Consistency** - Same quality standards applied recursively

---

*GENESIS Hooks v1.0*
*Story 1.3 - Hooks de Automacao*
*Last Updated: 2025-12-04*
