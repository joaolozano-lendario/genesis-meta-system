#!/bin/bash
# ============================================
# GENESIS - Post-Generate System Validation
# ============================================
# Version: 1.0
# Purpose: Validate a generated system meets quality standards
# Story: 1.3 - Hooks de Automacao
#
# Usage: ./post-generate-check.sh <system-directory>
# Example: ./post-generate-check.sh outputs/systems/my-new-system
#
# Validates:
# - Required structure exists
# - CLAUDE.md has required sections
# - All referenced files exist
# - Agents have proper format
# - Tasks reference valid agents
# - Workflows are complete
# ============================================

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# ============================================
# ARGUMENT PARSING
# ============================================

if [ -z "$1" ]; then
    echo ""
    echo -e "${RED}ERROR: System directory required${NC}"
    echo ""
    echo "Usage: $0 <system-directory>"
    echo "Example: $0 outputs/systems/my-new-system"
    echo ""
    exit 1
fi

SYSTEM_DIR="$1"

if [ ! -d "$SYSTEM_DIR" ]; then
    echo -e "${RED}ERROR: Directory not found: $SYSTEM_DIR${NC}"
    exit 1
fi

echo ""
echo -e "${CYAN}============================================${NC}"
echo -e "${CYAN}   GENESIS Post-Generate Validation${NC}"
echo -e "${CYAN}============================================${NC}"
echo ""
echo "Validating: $SYSTEM_DIR"
echo ""

# Tracking
total_checks=0
passed_checks=0
failed_checks=0
warnings=0

# Helper function
check() {
    local name="$1"
    local result="$2"  # 0 = pass, 1 = fail, 2 = warning

    total_checks=$((total_checks + 1))

    if [ "$result" -eq 0 ]; then
        echo -e "${GREEN}  PASS${NC} $name"
        passed_checks=$((passed_checks + 1))
    elif [ "$result" -eq 1 ]; then
        echo -e "${RED}  FAIL${NC} $name"
        failed_checks=$((failed_checks + 1))
    else
        echo -e "${YELLOW}  WARN${NC} $name"
        warnings=$((warnings + 1))
    fi
}

# ============================================
# SECTION 1: Core Structure
# ============================================
echo -e "${BLUE}[1/6] Core Structure${NC}"

# Check CLAUDE.md exists
if [ -f "$SYSTEM_DIR/CLAUDE.md" ]; then
    check "CLAUDE.md exists" 0
else
    check "CLAUDE.md exists" 1
fi

# Check config.yaml exists
if [ -f "$SYSTEM_DIR/config.yaml" ]; then
    check "config.yaml exists" 0
else
    check "config.yaml exists" 1
fi

# Check required directories
required_dirs=("agents" "tasks" "workflows")
for dir in "${required_dirs[@]}"; do
    if [ -d "$SYSTEM_DIR/$dir" ]; then
        check "$dir/ directory exists" 0
    else
        check "$dir/ directory exists" 1
    fi
done

# Optional but recommended directories
optional_dirs=("templates" "knowledge" "checklists" "ops")
for dir in "${optional_dirs[@]}"; do
    if [ -d "$SYSTEM_DIR/$dir" ]; then
        check "$dir/ directory exists" 0
    else
        check "$dir/ directory exists (optional)" 2
    fi
done

# ============================================
# SECTION 2: CLAUDE.md Quality
# ============================================
echo ""
echo -e "${BLUE}[2/6] CLAUDE.md Quality${NC}"

CLAUDE_FILE="$SYSTEM_DIR/CLAUDE.md"

if [ -f "$CLAUDE_FILE" ]; then
    # Required sections in CLAUDE.md
    claude_sections=(
        "## Overview"
        "## Agents"
        "## Workflows"
        "## Tasks"
    )

    for section in "${claude_sections[@]}"; do
        if grep -q "$section" "$CLAUDE_FILE" 2>/dev/null; then
            check "CLAUDE.md has '$section'" 0
        else
            check "CLAUDE.md has '$section'" 1
        fi
    done

    # Check for placeholder content
    if grep -E "(TODO|FIXME|XXX|\{\{|\[TBD\])" "$CLAUDE_FILE" > /dev/null 2>&1; then
        check "CLAUDE.md has no placeholders" 1
    else
        check "CLAUDE.md has no placeholders" 0
    fi

    # Check minimum length (should be substantial)
    line_count=$(wc -l < "$CLAUDE_FILE")
    if [ "$line_count" -ge 50 ]; then
        check "CLAUDE.md has substantial content ($line_count lines)" 0
    else
        check "CLAUDE.md has substantial content ($line_count lines)" 2
    fi
else
    check "CLAUDE.md validation (file missing)" 1
fi

# ============================================
# SECTION 3: Agent Validation
# ============================================
echo ""
echo -e "${BLUE}[3/6] Agent Validation${NC}"

AGENTS_DIR="$SYSTEM_DIR/agents"

if [ -d "$AGENTS_DIR" ]; then
    agent_count=$(ls -1 "$AGENTS_DIR"/*.md 2>/dev/null | wc -l)

    if [ "$agent_count" -ge 1 ]; then
        check "At least 1 agent defined ($agent_count found)" 0
    else
        check "At least 1 agent defined" 1
    fi

    # Check each agent file
    for agent_file in "$AGENTS_DIR"/*.md; do
        if [ -f "$agent_file" ]; then
            agent_name=$(basename "$agent_file" .md)

            # Check for IDE-FILE-RESOLUTION
            if grep -q "IDE-FILE-RESOLUTION" "$agent_file" 2>/dev/null; then
                check "Agent '$agent_name' has IDE-FILE-RESOLUTION" 0
            else
                check "Agent '$agent_name' has IDE-FILE-RESOLUTION" 2
            fi

            # Check for devLoadAlwaysFiles
            if grep -q "devLoadAlwaysFiles" "$agent_file" 2>/dev/null; then
                check "Agent '$agent_name' has devLoadAlwaysFiles" 0
            else
                check "Agent '$agent_name' has devLoadAlwaysFiles" 2
            fi

            # Check for persona section
            if grep -q -E "(## Persona|persona:|## Role)" "$agent_file" 2>/dev/null; then
                check "Agent '$agent_name' has persona/role" 0
            else
                check "Agent '$agent_name' has persona/role" 2
            fi
        fi
    done
else
    check "Agents directory validation" 1
fi

# ============================================
# SECTION 4: Task Validation
# ============================================
echo ""
echo -e "${BLUE}[4/6] Task Validation${NC}"

TASKS_DIR="$SYSTEM_DIR/tasks"

if [ -d "$TASKS_DIR" ]; then
    task_count=$(ls -1 "$TASKS_DIR"/*.md 2>/dev/null | wc -l)

    if [ "$task_count" -ge 1 ]; then
        check "At least 1 task defined ($task_count found)" 0
    else
        check "At least 1 task defined" 1
    fi

    # Check each task file
    for task_file in "$TASKS_DIR"/*.md; do
        if [ -f "$task_file" ]; then
            task_name=$(basename "$task_file" .md)

            # Check for inputs section
            if grep -q -E "(## Inputs|inputs:|## Input)" "$task_file" 2>/dev/null; then
                check "Task '$task_name' has inputs defined" 0
            else
                check "Task '$task_name' has inputs defined" 2
            fi

            # Check for outputs section
            if grep -q -E "(## Outputs|outputs:|## Output)" "$task_file" 2>/dev/null; then
                check "Task '$task_name' has outputs defined" 0
            else
                check "Task '$task_name' has outputs defined" 2
            fi

            # Check for validation section
            if grep -q -E "(## Validation|validation:|## Success)" "$task_file" 2>/dev/null; then
                check "Task '$task_name' has validation criteria" 0
            else
                check "Task '$task_name' has validation criteria" 2
            fi
        fi
    done
else
    check "Tasks directory validation" 1
fi

# ============================================
# SECTION 5: Workflow Validation
# ============================================
echo ""
echo -e "${BLUE}[5/6] Workflow Validation${NC}"

WORKFLOWS_DIR="$SYSTEM_DIR/workflows"

if [ -d "$WORKFLOWS_DIR" ]; then
    workflow_count=$(ls -1 "$WORKFLOWS_DIR"/*.yaml "$WORKFLOWS_DIR"/*.yml 2>/dev/null | wc -l)

    if [ "$workflow_count" -ge 1 ]; then
        check "At least 1 workflow defined ($workflow_count found)" 0
    else
        check "At least 1 workflow defined" 1
    fi

    # Check main workflow
    main_workflow=""
    for ext in yaml yml; do
        if [ -f "$WORKFLOWS_DIR/main-workflow.$ext" ]; then
            main_workflow="$WORKFLOWS_DIR/main-workflow.$ext"
            break
        fi
    done

    if [ -n "$main_workflow" ]; then
        check "main-workflow.yaml exists" 0

        # Check for phases/steps
        if grep -q -E "(phases:|steps:|sequence:)" "$main_workflow" 2>/dev/null; then
            check "Main workflow has phases/steps" 0
        else
            check "Main workflow has phases/steps" 2
        fi

        # Check for gates/checkpoints
        if grep -q -E "(gates:|checkpoints:|gate:)" "$main_workflow" 2>/dev/null; then
            check "Main workflow has gates/checkpoints" 0
        else
            check "Main workflow has gates/checkpoints" 2
        fi
    else
        check "main-workflow.yaml exists" 2
    fi
else
    check "Workflows directory validation" 1
fi

# ============================================
# SECTION 6: Cross-Reference Integrity
# ============================================
echo ""
echo -e "${BLUE}[6/6] Cross-Reference Integrity${NC}"

# Check that CLAUDE.md references match actual files
if [ -f "$CLAUDE_FILE" ]; then
    # Extract agent references from CLAUDE.md
    agent_refs=$(grep -oE "@[a-z-]+" "$CLAUDE_FILE" 2>/dev/null | sort -u || true)

    for ref in $agent_refs; do
        agent_name=$(echo "$ref" | sed 's/@//')
        # Look for matching agent file
        if [ -f "$AGENTS_DIR/$agent_name.md" ]; then
            check "Reference $ref has matching agent file" 0
        else
            # Try case-insensitive match
            found=$(find "$AGENTS_DIR" -iname "$agent_name.md" 2>/dev/null | head -1)
            if [ -n "$found" ]; then
                check "Reference $ref has matching agent file (case mismatch)" 2
            else
                check "Reference $ref has matching agent file" 1
            fi
        fi
    done
fi

# Check that tasks reference valid agents
if [ -d "$TASKS_DIR" ]; then
    for task_file in "$TASKS_DIR"/*.md; do
        if [ -f "$task_file" ]; then
            agent_ref=$(grep -E "^agent:" "$task_file" 2>/dev/null | sed 's/agent: *//' | tr -d '"' || true)

            if [ -n "$agent_ref" ]; then
                # Normalize agent name
                agent_file_name=$(echo "$agent_ref" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')

                if [ -f "$AGENTS_DIR/$agent_file_name.md" ]; then
                    check "Task $(basename $task_file) -> agent valid" 0
                else
                    check "Task $(basename $task_file) -> agent valid" 2
                fi
            fi
        fi
    done
fi

# ============================================
# FINAL REPORT
# ============================================
echo ""
echo -e "${CYAN}============================================${NC}"
echo -e "${CYAN}   Validation Report${NC}"
echo -e "${CYAN}============================================${NC}"
echo ""
echo "System: $SYSTEM_DIR"
echo ""
echo "Total Checks: $total_checks"
echo -e "  ${GREEN}Passed:   $passed_checks${NC}"
echo -e "  ${RED}Failed:   $failed_checks${NC}"
echo -e "  ${YELLOW}Warnings: $warnings${NC}"
echo ""

# Calculate score
if [ $total_checks -gt 0 ]; then
    score=$((passed_checks * 100 / total_checks))
    echo "Quality Score: $score%"
    echo ""

    if [ $score -ge 90 ]; then
        echo -e "${GREEN}EXCELLENT - System meets high quality standards${NC}"
    elif [ $score -ge 70 ]; then
        echo -e "${YELLOW}GOOD - System is functional but has room for improvement${NC}"
    elif [ $score -ge 50 ]; then
        echo -e "${YELLOW}FAIR - System needs attention to several areas${NC}"
    else
        echo -e "${RED}POOR - System requires significant improvements${NC}"
    fi
fi

echo ""

# Final verdict
if [ $failed_checks -gt 0 ]; then
    echo -e "${RED}VALIDATION FAILED: $failed_checks critical issue(s)${NC}"
    echo ""
    echo "Review failed checks and fix before using the system."
    exit 1
else
    echo -e "${GREEN}VALIDATION PASSED${NC}"

    if [ $warnings -gt 0 ]; then
        echo ""
        echo -e "${YELLOW}Consider addressing $warnings warning(s) for better quality.${NC}"
    fi

    exit 0
fi
