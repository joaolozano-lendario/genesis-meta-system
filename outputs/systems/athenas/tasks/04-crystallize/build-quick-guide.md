---
task-id: OP-4.2
name: Build Quick Guide
purpose: Create a quick implementation guide - the essential 1-2 page reference that gets users started fast
workflow-mode: sequential
inputs:
  - refined_system: "Output from OP-4.1"
  - All system outputs: "From OP-1 through OP-3"
outputs:
  - quick_guide:
      one_page_summary: "Ultra-compressed system overview"
      quick_start: "Fastest path to first result"
      decision_matrix: "Fast reference for key choices"
      troubleshooting: "Common problems and fixes"
validation:
  - Guide fits on 1-2 pages (or screens)
  - User can start executing within 5 minutes of reading
  - All critical information present, no fluff
---

# OP-4.2: Build Quick Guide

## Purpose
Distill the entire system into a 1-2 page quick reference that gets users started fast. This is the difference between a system that gets used and one that gets shelved.

## Philosophy
**"The best documentation is the documentation that doesn't need to be read."**

Most users won't read full documentation. Give them the minimum viable reference to start successfully.

## Quick Guide Principles

### Principle 1: Ruthless Prioritization
**Include:** What's absolutely necessary to start
**Exclude:** Everything else (even if valuable)

### Principle 2: Action-Oriented
**Focus on:** What to DO
**Minimize:** Background, theory, rationale (link to full docs)

### Principle 3: Scannable
**Structure:** Headers, lists, bold, tables
**Avoid:** Dense paragraphs, long sentences

### Principle 4: Progressive Disclosure
**Level 1:** Ultra-compressed overview (30 seconds)
**Level 2:** Quick start (5 minutes)
**Level 3:** Full documentation (when needed)

## Process

### Step 1: Create One-Page Summary
**Action:** Compress entire system into single-page overview.

**One-page structure:**

**What This Is (2-3 sentences):**
```yaml
content:
  - "One sentence: What problem this solves"
  - "One sentence: How it solves it"
  - "One sentence: Who it's for"

example: |
  ATHENAS helps you design systems that solve the right problem the right way.
  It guides you from vague brief → battle-tested system in 4 phases.
  For anyone building processes, workflows, or decision frameworks.
```

**When to Use This (3-5 bullets):**
```yaml
content:
  - "Use case 1"
  - "Use case 2"
  - "Use case 3"
  - "DON'T use for: [anti-use-case]"

example: |
  Use this when:
  - Someone asks you to "build a process" but requirements are fuzzy
  - You need a system that actually gets used (not shelf-ware)
  - You're designing workflows, decision frameworks, or onboarding

  Don't use this for:
  - Quick fixes or one-off problems (use simpler approach)
```

**The 4 Phases (1 sentence each):**
```yaml
content:
  - "Phase 1: [name] - [what happens]"
  - "Phase 2: [name] - [what happens]"
  - "Phase 3: [name] - [what happens]"
  - "Phase 4: [name] - [what happens]"

example: |
  1. Decode: Figure out what you're really solving (problem → job → pattern)
  2. Architect: Design the system structure (pattern → flow → decisions)
  3. Forge: Stress test and adapt (break it before users do)
  4. Crystallize: Make it clear and usable (refine → document → ship)
```

**Quick Start Pointer:**
```yaml
content: "Where to go next"
example: "→ See Quick Start below to begin in 5 minutes"
```

**Output format:**
```yaml
one_page_summary:
  what_this_is: "2-3 sentence description"

  when_to_use:
    use_cases: []
    anti_use_cases: []

  four_phases:
    - phase: "Phase name"
      description: "One sentence what happens"

  quick_start_pointer: "Where to go next"

  total_word_count: 0  # Target: 150-250 words
  reading_time: "30 seconds"
```

### Step 2: Create Quick Start Guide
**Action:** Design fastest path to first result.

**Quick start structure:**

**Start Here (setup):**
```yaml
content:
  - "What you need before starting"
  - "Any prerequisites or preparation"

example: |
  You'll need:
  - A problem to solve (e.g., user brief, process request)
  - 30-60 minutes for first pass
  - Optional: Someone to validate your thinking
```

**Fast Track (minimal steps):**
```yaml
content:
  - "Absolute minimum steps to get a result"
  - "Each step: action + output + time"
  - "Link to full details for each step"

example: |
  1. Parse the brief (5 min)
     → Extract: objective, audience, constraints
     [Full details: OP-1.1]

  2. Identify the job (5 min)
     → Write: "When [situation], I want to [motivation], so I can [outcome]"
     [Full details: OP-1.2]

  3. Pick a pattern (5 min)
     → Select one: SEQUENCER, FRAMEWORK, DIAGNOSTIC, or [see all 9]
     [Full details: OP-1.3]

  4. Sketch the flow (10 min)
     → Draw: phases → steps → decision points
     [Full details: OP-2.2]

  5. Stress test (10 min)
     → Ask: What if inputs are unclear? What if time collapses? What if it's misused?
     [Full details: OP-3.1]

  ✓ You now have a working draft. Iterate from here.
```

**Common First-Time Mistakes:**
```yaml
content:
  - "Mistake 1 + how to avoid"
  - "Mistake 2 + how to avoid"
  - "Mistake 3 + how to avoid"

example: |
  Avoid these:
  ❌ Accepting surface request as the real job (dig deeper with "why?")
  ❌ Forcing your favorite pattern (let problem physics choose pattern)
  ❌ Skipping stress tests (they'll find problems you miss)
```

**What's Next:**
```yaml
content: "How to go deeper after quick start"

example: |
  After quick start:
  - Thorough Track: Use full process for high-stakes projects
  - Full Documentation: See complete task files in /tasks/
  - Examples: Review sample systems in /examples/
```

**Output format:**
```yaml
quick_start:
  prerequisites: []

  fast_track_steps:
    - step_number: 1
      action: "What to do"
      output: "What you get"
      time: "How long"
      details_link: "Where to learn more"

  common_mistakes:
    - mistake: "What people do wrong"
      correction: "What to do instead"

  whats_next: "Progression after quick start"

  total_time: "30-60 minutes"
```

### Step 3: Create Decision Matrix
**Action:** Build fast reference for key decisions.

**Decision matrix format:**

**Matrix structure:**
```yaml
format: "Table or decision tree"

columns:
  - "Decision point / Question"
  - "If [condition]"
  - "Then [recommendation]"
  - "Why"

example_table: |
  | If you... | Then use... | Because... |
  |-----------|-------------|------------|
  | Need it fast | Fast Track | Streamlined, smart defaults |
  | First time / high stakes | Thorough Track | More validation, less risk |
  | Have lots of data | High Data Mode | Evidence-based decisions |
  | Novel situation | Low Data Mode | First principles, iterate |
```

**Key decisions to include:**
```yaml
decisions:
  - "Time mode: Fast vs Thorough"
  - "Data mode: High vs Low"
  - "Archetype selection: Which of the 9 patterns"
  - "Adaptation triggers: When to switch modes"
  - "Stress test depth: Quick 4 vs comprehensive"
```

**Archetype selection shortcut:**
```yaml
format: "Quick decision tree"

example: |
  Which pattern fits your problem?

  Are you transforming something from A → B?
    → Linear steps? Use SEQUENCER
    → Branching based on symptoms? Use DIAGNOSTIC
    → Multiple parallel streams? Use ORCHESTRATOR

  Are you creating something new?
    → From reusable parts? Use COMPILER
    → Within boundaries? Use FRAMEWORK

  Are you improving something?
    → Iterating toward target? Use OPTIMIZER
    → Navigating uncertainty? Use NAVIGATOR

  Are you selecting from options?
    → Filtering many to few? Use FILTER
    → Multiplying impact? Use AMPLIFIER

  [See full archetype guide for details]
```

**Output format:**
```yaml
decision_matrix:
  - decision_type: "What's being decided"
    format: "Table|Tree|Flowchart"

    decision_rules:
      - condition: "If this is true"
        recommendation: "Do this"
        rationale: "Why this makes sense"

    visual_representation: "ASCII, markdown table, or description of diagram"
```

### Step 4: Create Troubleshooting Guide
**Action:** Document common problems and fast fixes.

**Troubleshooting structure:**

**"I'm stuck at..." problems:**
```yaml
format:
  symptom: "What user experiences"
  diagnosis: "What's likely wrong"
  fix: "What to try first"
  escalation: "What to try if that doesn't work"

examples:
  - symptom: "I can't figure out the real job (stuck at OP-1.2)"
    diagnosis: "Surface request and underlying job are the same"
    fix: "Ask 'why do you need this?' 3 times to get deeper"
    escalation: "Interview the user, observe their workflow"

  - symptom: "Multiple archetypes seem to fit (stuck at OP-1.3)"
    diagnosis: "Problem has multiple aspects needing different patterns"
    fix: "Consider archetype composition (e.g., DIAGNOSTIC → SEQUENCER)"
    escalation: "Start with most critical aspect, add others later"

  - symptom: "Stress tests find too many failures (stuck at OP-3.1)"
    diagnosis: "Scope too ambitious or design has fundamental issues"
    fix: "Narrow scope or revisit archetype selection"
    escalation: "Consider splitting into phases, do MVP first"
```

**"This doesn't make sense" problems:**
```yaml
examples:
  - symptom: "Archetype physics doesn't fit my problem"
    fix: "You might be forcing a pattern. Revisit problem physics in OP-1.3"

  - symptom: "Too much complexity, feeling overwhelmed"
    fix: "Use Fast Track mode, skip optional steps"

  - symptom: "Not enough detail, output feels generic"
    fix: "Use Thorough Track mode, add domain-specific examples"
```

**"How do I..." questions:**
```yaml
examples:
  - question: "How do I know if I'm done with a phase?"
    answer: "Check validation criteria in task frontmatter. All must be true."

  - question: "How do I adapt this for my specific domain?"
    answer: "Replace generic examples with domain examples, keep structure same"

  - question: "How do I convince stakeholders to use this?"
    answer: "Run quick start on a small problem, show result, then scale up"
```

**Output format:**
```yaml
troubleshooting:
  stuck_problems:
    - symptom: "What user experiences"
      diagnosis: "What's likely wrong"
      fix: "First thing to try"
      escalation: "If that doesn't work"

  confusion_problems:
    - symptom: "What doesn't make sense"
      fix: "How to resolve confusion"

  how_to_questions:
    - question: "Common how-to question"
      answer: "Clear, actionable answer"
```

### Step 5: Assemble and Test Quick Guide
**Action:** Combine components, test with real user.

**Assembly checklist:**
```yaml
components:
  - [ ] One-page summary (fits on single page/screen)
  - [ ] Quick start (5-10 minute walkthrough)
  - [ ] Decision matrix (fast reference table)
  - [ ] Troubleshooting (common problems)

layout:
  - "Order: Summary → Quick Start → Decisions → Troubleshooting"
  - "Format: Markdown, PDF, or web page"
  - "Total length: 2 pages max (or equivalent screen space)"
```

**Usability test:**
```yaml
test_protocol:
  - "Find someone unfamiliar with system"
  - "Give them only the quick guide"
  - "Ask them to start a real problem"
  - "Observe where they get stuck"
  - "Revise guide based on sticking points"

success_criteria:
  - "User can start within 5 minutes"
  - "User completes first phase without asking questions"
  - "User refers to guide, not full documentation"
```

**Output format:**
```yaml
assembled_guide:
  format: "Markdown|PDF|Web"
  page_count: 2  # Max

  components_included:
    - "One-page summary"
    - "Quick start"
    - "Decision matrix"
    - "Troubleshooting"

  usability_test_results:
    - tester: "Who tested it"
      success: "Yes|No (could they start within 5 min?)"
      sticking_points: []
      improvements_made: []
```

## Human Checkpoint
**When:** After quick guide creation, before DNA forging

**Present to user:**
```
I've created a 2-page quick guide for your system.

HERE'S THE ONE-PAGE SUMMARY:
[Display summary]

HERE'S THE 5-MINUTE QUICK START:
[Display quick start]

USABILITY TEST:
I gave this to [tester name].
They were able to: [what they accomplished]
They got stuck on: [sticking points]
I revised: [improvements made]

Can you start working from this guide alone?
What's missing or unclear?
```

## Output Template
```yaml
quick_guide:
  one_page_summary: {}

  quick_start: {}

  decision_matrix: []

  troubleshooting: {}

  assembled_guide: {}

  guide_metrics:
    total_pages: 0  # Target: 1-2
    word_count: 0  # Target: 500-1000
    reading_time: "5-10 minutes"

    usability_score:
      time_to_start: "< 5 minutes"
      questions_needed: 0  # Target: 0-2
      completion_rate: "Percentage who finish first phase"

  metadata:
    created_at: "ISO timestamp"
    tested_with: "Number of users"
```

## Success Criteria
- **Brevity:** Fits on 1-2 pages (or screens)
- **Speed:** User can start within 5 minutes of reading
- **Completeness:** All critical information present
- **Clarity:** No questions needed to begin
- **Validated:** Tested with real user successfully

## Common Pitfalls
- ❌ Including everything (guide becomes full documentation)
- ❌ Too abstract (user can't figure out what to DO)
- ❌ No examples (user can't see what good looks like)
- ❌ Not testing with real user (guide makes sense to creator only)
- ❌ Poor formatting (dense paragraphs, hard to scan)

## Next Task
→ OP-4.3: Forge DNA
