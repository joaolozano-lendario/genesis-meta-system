#!/bin/bash
# ============================================
# GENESIS - Pre-Commit Structure Validation
# ============================================
# Version: 1.0
# Purpose: Validate GENESIS expansion pack structure and files
# Story: 1.3 - Hooks de Automacao
#
# Validates:
# - Required files exist
# - YAML syntax is valid
# - Templates have required sections
# - No broken references between components
# ============================================

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo ""
echo -e "${CYAN}============================================${NC}"
echo -e "${CYAN}   GENESIS Structure Validation${NC}"
echo -e "${CYAN}============================================${NC}"
echo ""

# Track violations
violations=0
warnings=0

# Get staged files
staged_files=$(git diff --cached --name-only --diff-filter=ACM 2>/dev/null || echo "")

# ============================================
# RULE 1: STATE.yaml must exist and be valid
# ============================================
echo "Checking Rule 1: STATE.yaml integrity..."

STATE_FILE="expansion-packs/meta-sistema/STATE.yaml"

if [ ! -f "$STATE_FILE" ]; then
    echo -e "${RED}VIOLATION: STATE.yaml not found${NC}"
    echo "  GENESIS requires STATE.yaml for consciousness"
    violations=$((violations + 1))
else
    # Check for required fields in STATE.yaml
    required_fields=("system:" "current:" "components:" "scores:")

    for field in "${required_fields[@]}"; do
        if ! grep -q "^$field" "$STATE_FILE"; then
            echo -e "${RED}VIOLATION: STATE.yaml missing '$field' section${NC}"
            violations=$((violations + 1))
        fi
    done

    if [ $violations -eq 0 ]; then
        echo -e "${GREEN}STATE.yaml structure valid${NC}"
    fi
fi

# ============================================
# RULE 2: Required directories must exist
# ============================================
echo ""
echo "Checking Rule 2: Required directories..."

required_dirs=(
    "expansion-packs/meta-sistema/agents"
    "expansion-packs/meta-sistema/tasks"
    "expansion-packs/meta-sistema/workflows"
    "expansion-packs/meta-sistema/templates"
    "expansion-packs/meta-sistema/knowledge"
    "expansion-packs/meta-sistema/checklists"
)

for dir in "${required_dirs[@]}"; do
    if [ ! -d "$dir" ]; then
        echo -e "${YELLOW}WARNING: Directory missing: $dir${NC}"
        warnings=$((warnings + 1))
    fi
done

if [ $warnings -eq 0 ]; then
    echo -e "${GREEN}All required directories exist${NC}"
fi

# ============================================
# RULE 3: Validate YAML files in staged changes
# ============================================
echo ""
echo "Checking Rule 3: YAML syntax validation..."

yaml_errors=0

# Filter for YAML files in meta-sistema
yaml_files=$(echo "$staged_files" | grep -E "expansion-packs/meta-sistema/.*\.ya?ml$" || true)

if [ -n "$yaml_files" ]; then
    for file in $yaml_files; do
        if [ -f "$file" ]; then
            # Basic YAML syntax check using grep patterns
            # Check for common YAML errors

            # Check for tabs (YAML should use spaces)
            if grep -P "^\t" "$file" > /dev/null 2>&1; then
                echo -e "${RED}VIOLATION: $file contains tabs (use spaces)${NC}"
                yaml_errors=$((yaml_errors + 1))
            fi

            # Check for trailing colons without values on simple keys
            if grep -E "^[a-zA-Z_-]+:$" "$file" | grep -v ":" > /dev/null 2>&1; then
                # This is actually valid for nested structures, skip
                :
            fi

            # Check for obvious syntax errors (missing space after colon)
            if grep -E ":[^ \n\"]" "$file" | grep -v "://" | grep -v "::" > /dev/null 2>&1; then
                echo -e "${YELLOW}WARNING: $file may have missing space after colon${NC}"
                warnings=$((warnings + 1))
            fi
        fi
    done

    if [ $yaml_errors -eq 0 ]; then
        echo -e "${GREEN}YAML syntax appears valid${NC}"
    fi
else
    echo -e "${GREEN}No YAML files staged for meta-sistema${NC}"
fi

violations=$((violations + yaml_errors))

# ============================================
# RULE 4: Templates must have required sections
# ============================================
echo ""
echo "Checking Rule 4: Template completeness..."

template_dir="expansion-packs/meta-sistema/templates/system-output"

if [ -d "$template_dir" ]; then
    # Check agent-template.md for required sections
    agent_template="$template_dir/agent-template.md"
    if [ -f "$agent_template" ]; then
        required_sections=("IDE-FILE-RESOLUTION" "devLoadAlwaysFiles" "Tools Available")

        for section in "${required_sections[@]}"; do
            if ! grep -q "$section" "$agent_template" 2>/dev/null; then
                echo -e "${YELLOW}WARNING: agent-template.md missing '$section'${NC}"
                warnings=$((warnings + 1))
            fi
        done
    fi

    # Check task-template.md for required sections
    task_template="$template_dir/task-template.md"
    if [ -f "$task_template" ]; then
        required_task_sections=("inputs:" "outputs:" "validation:")

        for section in "${required_task_sections[@]}"; do
            if ! grep -q "$section" "$task_template" 2>/dev/null; then
                echo -e "${YELLOW}WARNING: task-template.md missing '$section'${NC}"
                warnings=$((warnings + 1))
            fi
        done
    fi

    echo -e "${GREEN}Template validation complete${NC}"
else
    echo -e "${YELLOW}WARNING: Templates directory not found${NC}"
    warnings=$((warnings + 1))
fi

# ============================================
# RULE 5: Check for placeholder content
# ============================================
echo ""
echo "Checking Rule 5: No placeholders in final files..."

# Look for common placeholder patterns in staged files
meta_files=$(echo "$staged_files" | grep -E "expansion-packs/meta-sistema/" || true)

if [ -n "$meta_files" ]; then
    for file in $meta_files; do
        if [ -f "$file" ]; then
            # Skip README files (they can have example placeholders)
            if [[ "$file" == *"README"* ]]; then
                continue
            fi

            # Check for placeholder patterns
            if grep -E "(TODO|FIXME|XXX|PLACEHOLDER|\{\{[^}]+\}\}|\[TBD\]|\[INSERT\])" "$file" > /dev/null 2>&1; then
                echo -e "${YELLOW}WARNING: $file may contain placeholders${NC}"
                warnings=$((warnings + 1))
            fi
        fi
    done
fi

echo -e "${GREEN}Placeholder check complete${NC}"

# ============================================
# RULE 6: Cross-reference validation
# ============================================
echo ""
echo "Checking Rule 6: Cross-references..."

# Check if tasks reference existing agents
tasks_dir="expansion-packs/meta-sistema/tasks"
agents_dir="expansion-packs/meta-sistema/agents"

if [ -d "$tasks_dir" ] && [ -d "$agents_dir" ]; then
    agent_files=$(ls "$agents_dir"/*.md 2>/dev/null | xargs -n1 basename 2>/dev/null | sed 's/\.md$//' || true)

    for task_file in "$tasks_dir"/*.md; do
        if [ -f "$task_file" ]; then
            # Extract agent reference from task
            agent_ref=$(grep -E "^agent:" "$task_file" 2>/dev/null | sed 's/agent: *//' | tr -d '"' || true)

            if [ -n "$agent_ref" ]; then
                # Convert to filename format
                agent_file_name=$(echo "$agent_ref" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')

                # Check if agent file exists
                if [ ! -f "$agents_dir/$agent_file_name.md" ]; then
                    # Try exact match
                    if ! echo "$agent_files" | grep -q "$agent_file_name"; then
                        echo -e "${YELLOW}WARNING: Task $(basename $task_file) references unknown agent: $agent_ref${NC}"
                        warnings=$((warnings + 1))
                    fi
                fi
            fi
        fi
    done
fi

echo -e "${GREEN}Cross-reference check complete${NC}"

# ============================================
# FINAL VERDICT
# ============================================
echo ""
echo -e "${CYAN}============================================${NC}"
echo -e "${CYAN}   Validation Summary${NC}"
echo -e "${CYAN}============================================${NC}"
echo ""
echo "Violations: $violations"
echo "Warnings: $warnings"
echo ""

if [ $violations -gt 0 ]; then
    echo -e "${RED}COMMIT REJECTED: $violations violation(s) found${NC}"
    echo ""
    echo "Fix the violations above and try again."
    echo ""
    echo "To bypass (NOT recommended):"
    echo "  git commit --no-verify"
    echo ""
    exit 1
fi

if [ $warnings -gt 0 ]; then
    echo -e "${YELLOW}COMMIT ALLOWED with $warnings warning(s)${NC}"
    echo "Consider addressing warnings for better quality."
else
    echo -e "${GREEN}All validations passed!${NC}"
fi

echo ""
exit 0
