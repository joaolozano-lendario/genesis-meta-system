---
task-id: OP-4.4
name: Apply Formatting
purpose: Apply semantic emphasis and visual hierarchy to make system documentation scannable, navigable, and professional
workflow-mode: sequential
inputs:
  - refined_system: "Output from OP-4.1"
  - quick_guide: "Output from OP-4.2"
  - system_dna: "Output from OP-4.3"
  - All system outputs: "Final versions from all phases"
outputs:
  - formatted_system:
      document_structure: "Organization and navigation"
      visual_hierarchy: "Headings, emphasis, white space"
      semantic_formatting: "Meaningful visual distinctions"
      style_guide: "Formatting rules for consistency"
validation:
  - Key information findable in <5 seconds
  - Visual hierarchy reveals document structure
  - Formatting is consistent across all documents
  - System is ready for deployment
---

# OP-4.4: Apply Formatting

## Purpose
Transform refined content into professionally formatted documentation with clear visual hierarchy, semantic emphasis, and effortless navigation. This is the final polish that makes the system look as good as it works.

## Philosophy
**"Design is not decoration. Design is about making information accessible."**

Good formatting doesn't just look nice—it reduces cognitive load, speeds comprehension, and signals professionalism.

## Formatting Principles

### Principle 1: Hierarchy Reveals Structure
**Visual hierarchy should match information hierarchy**
- Most important → Largest/boldest
- Less important → Smaller/lighter
- Structure should be obvious at a glance

### Principle 2: Semantic Emphasis
**Formatting should convey meaning, not just style**
- Bold = key term or critical point
- Italic = subtle emphasis or distinction
- Code formatting = literal syntax or identifiers
- Color/callouts = warnings, notes, examples

### Principle 3: Consistency Builds Trust
**Same thing should look the same everywhere**
- Consistent formatting signals professionalism
- Inconsistency creates cognitive friction
- Style guide ensures consistency across documents

### Principle 4: White Space is Content
**Emptiness improves comprehension**
- Dense pages are intimidating and hard to scan
- White space gives eyes rest and creates rhythm
- Grouping via spacing reveals relationships

## Process

### Step 1: Design Document Structure
**Action:** Organize all system outputs into coherent document hierarchy.

**Document organization patterns:**

**Single Document (all-in-one):**
```yaml
pattern: "Single comprehensive document"
when_to_use: "System is small (<20 pages) or needs to be self-contained"

structure:
  - "Cover/title page"
  - "Table of contents"
  - "Quick guide (1-2 pages)"
  - "System DNA"
  - "Phase 1: Decode (all tasks)"
  - "Phase 2: Architect (all tasks)"
  - "Phase 3: Forge (all tasks)"
  - "Phase 4: Crystallize (all tasks)"
  - "Appendices (templates, examples)"

pros: ["Self-contained", "Easy to distribute", "Search within document"]
cons: ["Can be overwhelming", "Harder to update parts independently"]
```

**Modular Documents (linked set):**
```yaml
pattern: "Separate documents for each component"
when_to_use: "System is large (>20 pages) or will be updated frequently"

structure:
  - "README.md (overview + navigation)"
  - "QUICK-GUIDE.md (1-2 page reference)"
  - "SYSTEM-DNA.md (principles, trade-offs, evolution)"
  - "tasks/01-decode/*.md (one file per task)"
  - "tasks/02-architect/*.md"
  - "tasks/03-forge/*.md"
  - "tasks/04-crystallize/*.md"
  - "templates/ (task templates, output templates)"
  - "examples/ (sample systems)"

pros: ["Easier to navigate", "Update parts independently", "Better for web/git"]
cons: ["Need good navigation", "Multiple files to manage"]
```

**Hybrid (guide + reference):**
```yaml
pattern: "Lightweight guide + comprehensive reference"
when_to_use: "Most use cases"

structure:
  - "QUICK-GUIDE.md (start here, 1-2 pages)"
  - "SYSTEM-DNA.md (principles and values)"
  - "REFERENCE.md or tasks/ (full task specifications)"
  - "EXAMPLES.md (sample applications)"

pros: ["Best of both", "Progressive disclosure", "Flexible access"]
cons: ["Need clear navigation between guide and reference"]
```

**Output format:**
```yaml
document_structure:
  organization_pattern: "Single|Modular|Hybrid"

  document_map:
    - document: "File name"
      purpose: "What this document contains"
      audience: "Who reads this"
      length: "Page count or word count"

  navigation:
    - from: "Document A"
      to: "Document B"
      link_text: "What link says"
      context: "When user follows this link"

  entry_points:
    - entry: "README or main landing page"
      paths:
        - path: "Quick start path"
          description: "For users who want to start fast"
        - path: "Comprehensive path"
          description: "For users who want full details"
        - path: "Reference path"
          description: "For users looking up specific task"
```

### Step 2: Apply Visual Hierarchy
**Action:** Use headings, emphasis, and spacing to reveal structure.

**Heading hierarchy:**
```yaml
structure:
  h1: "Document title (once per document)"
  h2: "Major sections (phases, main topics)"
  h3: "Subsections (tasks, subtopics)"
  h4: "Minor divisions (process steps, components)"
  h5_h6: "Rarely used (avoid if possible)"

rules:
  - "Never skip levels (H1 → H3)"
  - "Never use more than 4 levels in practice"
  - "Each heading should be followed by content, not immediately another heading"
  - "Use parallel structure (all H2s should be similar grammatical form)"

example:
  h1: "# ATHENAS System"
  h2: "## Phase 1: Decode"
  h3: "### OP-1.1: Parse Brief"
  h4: "#### Step 1: Extract Objective"
```

**Emphasis patterns:**
```yaml
bold:
  use_for:
    - "Key terms on first use"
    - "Critical warnings (⚠️ WARNING:)"
    - "Important outcomes or decisions"
  dont_use_for:
    - "Every term you want to emphasize (dilutes impact)"
    - "Entire sentences (use callout instead)"

italic:
  use_for:
    - "Subtle emphasis or distinction"
    - "Example labels (Example:, Note:)"
    - "Internal cross-references (see Phase 2)"
  dont_use_for:
    - "Critical information (use bold or callout)"
    - "Just for style (should have semantic meaning)"

code_formatting:
  use_for:
    - "Literal identifiers (task_id, file_name)"
    - "Technical syntax or commands"
    - "YAML/code blocks"
  dont_use_for:
    - "Emphasis (use bold or italic)"
    - "Headings (use heading syntax)"
```

**White space patterns:**
```yaml
paragraph_spacing:
  - "Blank line between paragraphs"
  - "Blank line before and after headings"
  - "Blank line before and after lists"
  - "Blank line before and after code blocks"

paragraph_length:
  - "Max 4-5 lines per paragraph"
  - "Break longer paragraphs into smaller chunks"
  - "One idea per paragraph"

list_spacing:
  - "Blank line before list"
  - "No blank lines between list items (unless items are multi-paragraph)"
  - "Blank line after list"

section_spacing:
  - "Significant white space (2-3 blank lines) between major sections"
  - "Less white space (1 blank line) between subsections"
```

**Output format:**
```yaml
visual_hierarchy:
  heading_structure:
    - document: "Document name"
      levels_used: [1, 2, 3, 4]
      h1_count: 1
      h2_count: 4
      h3_count: 12
      max_depth: 3

  emphasis_usage:
    bold_count: 45
    italic_count: 23
    code_count: 67
    callouts_count: 12

  white_space:
    avg_paragraph_lines: 3.5
    blank_lines_between_sections: 2
    density: "Light|Moderate|Dense"
```

### Step 3: Apply Semantic Formatting
**Action:** Use formatting to convey meaning consistently.

**Semantic patterns:**

**Callout Boxes:**
```yaml
types:
  - type: "Note"
    symbol: "ℹ️ or 💡"
    meaning: "Additional context or tip"
    example: "💡 **Note:** Most users choose Fast Track for first attempt"

  - type: "Warning"
    symbol: "⚠️"
    meaning: "Important caution or risk"
    example: "⚠️ **Warning:** This decision is irreversible"

  - type: "Example"
    symbol: "📝"
    meaning: "Concrete illustration"
    example: "📝 **Example:** If user says 'make onboarding better,' ask..."

  - type: "Critical"
    symbol: "🔴 or ❗"
    meaning: "Must-read, system-breaking issue"
    example: "🔴 **CRITICAL:** Skipping stress tests will cause production failures"

markdown_format: |
  > ℹ️ **Note:** Content here
  > Can span multiple lines
```

**Lists and Tables:**
```yaml
unordered_lists:
  use_for: "Items without inherent order"
  symbol: "-" # Consistent (not *, +, -)
  example: |
    - First item
    - Second item
    - Third item

ordered_lists:
  use_for: "Sequential steps or ranked items"
  format: "1., 2., 3." # Markdown auto-numbers
  example: |
    1. First step
    2. Second step
    3. Third step

definition_lists:
  use_for: "Term-definition pairs"
  format: "**Term:** Definition"
  example: |
    **Archetype:** A repeating pattern across problems
    **JTBD:** Job to be Done, the real underlying need

tables:
  use_for: "Structured comparisons or data"
  format: "Markdown tables with header row"
  example: |
    | Column 1 | Column 2 | Column 3 |
    |----------|----------|----------|
    | Value    | Value    | Value    |
```

**YAML Frontmatter:**
```yaml
use_for: "Task metadata, structured data"
format: "YAML block at top of file"
example: |
  ---
  task-id: OP-1.1
  name: Parse Brief
  purpose: Extract structured components
  ---
```

**Code Blocks:**
```yaml
use_for: "Multi-line code, YAML examples, templates"
format: "Fenced code blocks with language"
example: |
  ```yaml
  task-id: OP-1.1
  name: Parse Brief
  ```
```

**Output format:**
```yaml
semantic_formatting:
  callout_usage:
    - type: "Note|Warning|Example|Critical"
      count: 0
      locations: []

  list_usage:
    unordered_count: 0
    ordered_count: 0
    definition_count: 0
    table_count: 0

  code_block_usage:
    yaml_count: 0
    markdown_count: 0
    other_count: 0

  consistency_check:
    - pattern: "Semantic element"
      consistent: true|false
      violations: []
```

### Step 4: Create Style Guide
**Action:** Document formatting rules for consistency.

**Style guide contents:**

**Heading Style:**
```yaml
rules:
  - "Use sentence case: 'Parse brief' not 'Parse Brief'"
  - "No punctuation at end of headings"
  - "Use parallel structure within level"
  - "H1 only at document top"

examples:
  good:
    - "## Phase 1: Decode"
    - "### Extract objective"
  bad:
    - "## phase 1: decode" # Not sentence case
    - "### Extract objective." # Has punctuation
```

**Emphasis Style:**
```yaml
rules:
  - "Bold for first use of key terms"
  - "Bold for critical warnings"
  - "Italic for subtle emphasis"
  - "Code format for identifiers"
  - "Don't combine bold + italic"

examples:
  good:
    - "The **archetype** (repeating pattern) guides design"
    - "⚠️ **WARNING:** Irreversible decision"
    - "Use `task-id` as unique identifier"
  bad:
    - "The **_archetype_** is important" # Don't combine
    - "This is **very very important**" # Overuse
```

**List Style:**
```yaml
rules:
  - "Use `-` for bullets (not *, +)"
  - "Capitalize first word of list item"
  - "End with period if item is complete sentence"
  - "No period if item is fragment"

examples:
  good:
    - "- First item (fragment)"
    - "- This is complete sentence."
  bad:
    - "* First item" # Wrong bullet
    - "- first item" # Not capitalized
    - "- Fragment." # Don't punctuate fragments
```

**YAML Style:**
```yaml
rules:
  - "Use 2-space indentation"
  - "Quote strings with special characters"
  - "Use folded scalars (>) for multi-line text"
  - "Use literal scalars (|) for preserved formatting"

example: |
  task-id: OP-1.1
  name: Parse Brief
  description: >
    This is a folded scalar.
    Line breaks become spaces.

  template: |
    This is literal scalar.
    Line breaks preserved.
```

**File Naming:**
```yaml
rules:
  - "Lowercase with hyphens: `parse-brief.md`"
  - "Not underscores or spaces"
  - "Descriptive names, not codes"

examples:
  good:
    - "parse-brief.md"
    - "quick-guide.md"
  bad:
    - "Parse_Brief.md" # Wrong case, underscore
    - "op-1-1.md" # Not descriptive
    - "parse brief.md" # Has space
```

**Output format:**
```yaml
style_guide:
  heading_rules: []
  emphasis_rules: []
  list_rules: []
  yaml_rules: []
  naming_rules: []

  formatting_checklist:
    - [ ] "All headings use sentence case"
    - [ ] "Bold only for key terms and warnings"
    - [ ] "Lists use consistent bullet style"
    - [ ] "YAML uses 2-space indentation"
    - [ ] "File names are lowercase-hyphenated"
    - [ ] "White space between major sections"
    - [ ] "Code blocks have language specified"
```

### Step 5: Final Polish and Validation
**Action:** Review all documents, apply formatting consistently, validate quality.

**Formatting review checklist:**
```yaml
document_level:
  - [ ] "Document has clear H1 title"
  - [ ] "Table of contents if >3 pages"
  - [ ] "Navigation links to related documents"
  - [ ] "YAML frontmatter if task file"

structure_level:
  - [ ] "Heading hierarchy is logical (no skipped levels)"
  - [ ] "Each section has meaningful content"
  - [ ] "White space between major sections"
  - [ ] "Paragraphs are <5 lines"

emphasis_level:
  - [ ] "Bold used for key terms on first use"
  - [ ] "Callouts used for notes/warnings/examples"
  - [ ] "Code formatting for identifiers"
  - [ ] "Not over-emphasized (less is more)"

consistency_level:
  - [ ] "Heading style matches style guide"
  - [ ] "List style matches style guide"
  - [ ] "YAML formatting matches style guide"
  - [ ] "File naming matches style guide"
```

**Quality validation:**
```yaml
scannability_test:
  question: "Can user find key information in <5 seconds?"
  method: "Ask someone to find specific information"
  success: "Found in <5 seconds without scrolling extensively"

comprehension_test:
  question: "Can user understand structure at a glance?"
  method: "Show document for 10 seconds, ask user to describe structure"
  success: "User can describe major sections and hierarchy"

navigation_test:
  question: "Can user move between related documents easily?"
  method: "Ask user to navigate to related content"
  success: "Found without confusion or dead ends"
```

**Output format:**
```yaml
formatted_system:
  document_structure: {}
  visual_hierarchy: {}
  semantic_formatting: {}
  style_guide: {}

  formatting_validation:
    checklist_completion: "100%"
    scannability_test: "Pass|Fail"
    comprehension_test: "Pass|Fail"
    navigation_test: "Pass|Fail"

  final_deliverables:
    - file: "File path"
      type: "Guide|Reference|Task|Example"
      status: "Complete|InProgress"
      page_count: 0
      word_count: 0

  system_metrics:
    total_documents: 0
    total_pages: 0
    total_words: 0
    avg_reading_time: "X minutes"

  metadata:
    formatted_at: "ISO timestamp"
    ready_for_deployment: true|false
```

## Human Checkpoint
**When:** After formatting completion, system ready to ship

**Present to user:**
```
Your system is formatted and ready for deployment!

DELIVERABLES:
- [N] documents totaling [X] pages
- Quick Guide (1-2 pages)
- Full Reference ([X] pages)
- Task Files ([N] files)
- Examples and Templates

QUALITY CHECKS:
✓ Visual hierarchy reveals structure
✓ Key info findable in <5 seconds
✓ Formatting consistent across all docs
✓ Navigation tested and working
✓ Style guide documented

READY TO DEPLOY?
Would you like me to create a final deployment package?
Any last refinements needed?
```

## Output Template
```yaml
formatted_system:
  document_structure: {}
  visual_hierarchy: {}
  semantic_formatting: {}
  style_guide: {}
  formatting_validation: {}
  final_deliverables: []

  deployment_readiness:
    formatting_complete: true|false
    quality_validated: true|false
    navigation_tested: true|false
    style_guide_created: true|false
    ready_to_ship: true|false

  metadata:
    formatted_at: "ISO timestamp"
    system_version: "1.0"
```

## Success Criteria
- **Scannability:** Key information findable in <5 seconds
- **Hierarchy:** Visual structure matches information structure
- **Consistency:** Formatting rules applied uniformly
- **Professionalism:** Polished, ready for external use
- **Navigability:** Users can move between documents effortlessly

## Common Pitfalls
- ❌ Over-formatting (too much bold, italic, callouts)
- ❌ Inconsistent formatting across documents
- ❌ Dense pages with no white space
- ❌ Broken navigation links
- ❌ No style guide (formatting drifts over time)

## System Complete
**🎉 Congratulations!** The ATHENAS system is now crystallized and ready for deployment.

**Next steps:**
- Deploy to target environment
- Train users with Quick Guide
- Monitor usage and gather feedback
- Iterate based on real-world use
- Maintain system DNA as it evolves
