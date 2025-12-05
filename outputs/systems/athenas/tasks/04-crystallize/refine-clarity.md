---
task-id: OP-4.1
name: Refine Clarity
purpose: Refine all outputs for absolute clarity - zero jargon, concrete language, unambiguous instructions
workflow-mode: sequential
inputs:
  - All prior outputs: "From OP-1 through OP-3"
outputs:
  - refined_system:
      clarity_audit: "Assessment of current clarity level"
      jargon_elimination: "Replacements for technical terms"
      concreteness_improvements: "Abstract → concrete transformations"
      ambiguity_resolution: "Vague → specific conversions"
validation:
  - Every instruction passable to someone unfamiliar with system
  - Technical terms either eliminated or explicitly defined
  - Examples provided for abstract concepts
---

# OP-4.1: Refine Clarity

## Purpose
Transform system documentation from technically correct to genuinely understandable. Eliminate jargon, abstract language, and ambiguity. Make every instruction concrete enough that a newcomer can execute without confusion.

## Philosophy
**"If you can't explain it simply, you don't understand it well enough."** - Einstein

Clarity is not about dumbing down—it's about respecting the user's time and cognitive load. Jargon is a tax on understanding.

## The 3 Clarity Principles

### Principle 1: No Unexplained Jargon
**Bad:** "Instantiate the archetype pattern"
**Good:** "Turn the general pattern into specific steps for your situation"

### Principle 2: Concrete Over Abstract
**Bad:** "Consider the implications"
**Good:** "Ask: What happens if this fails? Who is affected? What's the cost?"

### Principle 3: Show, Don't Just Tell
**Bad:** "Use appropriate heuristics"
**Good:** "Example heuristic: 'If a step takes >5 minutes, you're overthinking it'"

## Process

### Step 1: Audit Current Clarity
**Action:** Systematically assess clarity of all system outputs.

**Clarity assessment dimensions:**

**Jargon Density:**
```yaml
metric: "Technical terms per 100 words"
scoring:
  - excellent: 0-2 terms
  - good: 3-5 terms
  - acceptable: 6-10 terms
  - poor: 11+ terms

assessment_method:
  - "Highlight every term that requires domain knowledge"
  - "Count frequency"
  - "Prioritize elimination or definition"
```

**Concreteness Level:**
```yaml
metric: "Abstract vs concrete language"
scoring:
  - excellent: "All instructions have concrete examples"
  - good: "Most instructions are specific"
  - acceptable: "Some vagueness but navigable"
  - poor: "Requires interpretation to execute"

assessment_method:
  - "Can a novice execute this without asking questions?"
  - "Are there concrete examples?"
  - "Are quantities specific (not 'some', 'several', 'adequate')?"
```

**Ambiguity Level:**
```yaml
metric: "Potential for misinterpretation"
scoring:
  - excellent: "Single interpretation possible"
  - good: "Minor ambiguities, unlikely to cause confusion"
  - acceptable: "Some ambiguity but recoverable"
  - poor: "Multiple interpretations likely"

assessment_method:
  - "Could two people interpret this differently?"
  - "Are conditionals clear (when, if, unless)?"
  - "Are pronouns unambiguous?"
```

**Output format:**
```yaml
clarity_audit:
  - component: "Which part of system (phase, task, output)"

    jargon_density:
      score: "Excellent|Good|Acceptable|Poor"
      count: "Number of jargon terms"
      examples: ["term1", "term2"]

    concreteness:
      score: "Excellent|Good|Acceptable|Poor"
      abstract_passages: ["quote1", "quote2"]

    ambiguity:
      score: "Excellent|Good|Acceptable|Poor"
      ambiguous_passages: ["quote1", "quote2"]

    overall_clarity: "Excellent|Good|Acceptable|Poor"
    priority: "Critical|High|Medium|Low (for refinement)"
```

### Step 2: Eliminate or Define Jargon
**Action:** Replace jargon with plain language or define it explicitly.

**Jargon handling strategies:**

**Strategy 1: Eliminate (best option):**
```yaml
jargon: "Instantiate"
plain_language: "Turn into specific steps"
context: "Instantiate the archetype → Turn the pattern into specific steps for your situation"
```

**Strategy 2: Replace with Analogy:**
```yaml
jargon: "Bounded exploration"
analogy: "Like a playground with fences - you can explore freely within safe boundaries"
context: "FRAMEWORK archetype uses bounded exploration → FRAMEWORK is like a playground..."
```

**Strategy 3: Define on First Use:**
```yaml
jargon: "Archetype"
definition: "A fundamental pattern that repeats across different situations"
first_use: "We'll select an archetype (a repeating pattern) that matches your problem..."
subsequent_use: "Can use 'archetype' without explanation"
```

**Strategy 4: Progressive Disclosure:**
```yaml
jargon: "Second-order effects"
simple_version: "What happens because of what happens"
detailed_version: "Available on hover/click: 'Second-order effects are indirect consequences...'"
context: "Use simple version in body, detailed in footnote/tooltip"
```

**Jargon replacement checklist:**
- [ ] ATHENAS-specific terms (archetype, stress test, etc.)
- [ ] Domain-specific terms (JTBD, heuristic, etc.)
- [ ] Technical terms (instantiate, synthesize, etc.)
- [ ] Business jargon (stakeholder, leverage, optimize)
- [ ] Academic language (methodology, framework, paradigm)

**Output format:**
```yaml
jargon_elimination:
  - jargon_term: "Technical term to address"
    frequency: "How often it appears"
    strategy: "Eliminate|Analogy|Define|ProgressiveDisclosure"

    replacement:
      original_usage: "Example of jargon in context"
      refined_usage: "Example with jargon removed/explained"

    definition_if_keeping:
      simple: "One-sentence explanation"
      detailed: "Longer explanation for reference"
      analogy: "Comparison to familiar concept"
```

### Step 3: Make Abstract Concrete
**Action:** Transform abstract instructions into concrete, executable steps.

**Concreteness transformations:**

**Add Specificity:**
```yaml
abstract: "Consider various options"
concrete: "List 3-5 specific options with pros/cons for each"

abstract: "Ensure quality"
concrete: "Check: (1) Does it answer the question? (2) Is it under 2 pages? (3) Can a stranger understand it?"

abstract: "Think about implications"
concrete: "Ask: What breaks if this fails? Who's affected? What does recovery cost?"
```

**Add Examples:**
```yaml
abstract: "Use appropriate heuristics"
concrete: "Use appropriate heuristics. Example: 'If a step takes >5 minutes, you're overthinking it.' Example: 'Changed last, check first when troubleshooting.'"

abstract: "Select relevant archetype"
concrete: "Select relevant archetype. For example, if your problem is 'figure out what's wrong,' that's DIAGNOSTIC. If it's 'go from A to B in steps,' that's SEQUENCER."
```

**Add Quantities:**
```yaml
abstract: "Provide some examples"
concrete: "Provide 2-3 examples"

abstract: "Allow sufficient time"
concrete: "Allow 30-60 minutes for this phase"

abstract: "Keep descriptions brief"
concrete: "Keep descriptions under 2 sentences each"
```

**Add Conditionals:**
```yaml
abstract: "Adjust as needed"
concrete: "If time-pressured, use Fast Track mode. If high-stakes, use Thorough Track mode."

abstract: "Consider context"
concrete: "If you're designing for experts, reduce guidance. If designing for novices, add examples and explanations."
```

**Output format:**
```yaml
concreteness_improvements:
  - component: "Where this appears"

    abstract_version: "Original abstract passage"
    concrete_version: "Refined concrete passage"

    improvements_made:
      specificity: "Added specific quantities, criteria, etc."
      examples: "Added concrete examples"
      quantities: "Added numbers where vague"
      conditionals: "Added clear if-then logic"

    executability_test: "Can a novice execute this without asking questions?"
```

### Step 4: Resolve Ambiguity
**Action:** Eliminate multiple interpretations by being explicit.

**Ambiguity resolution techniques:**

**Specify Pronouns:**
```yaml
ambiguous: "Review it and make sure it's clear"
clear: "Review your draft and make sure your writing is clear"

ambiguous: "They should align"
clear: "The three values (speed, quality, cost) should align"
```

**Clarify Conditionals:**
```yaml
ambiguous: "When appropriate, skip this step"
clear: "Skip this step if: (1) You're an expert user AND (2) You've done this before AND (3) Time is limited"

ambiguous: "Use this unless it doesn't apply"
clear: "Don't use this if: (1) Your problem involves branching decisions (use DIAGNOSTIC instead) OR (2) Multiple parallel workstreams (use ORCHESTRATOR instead)"
```

**Make Sequences Explicit:**
```yaml
ambiguous: "Set up the system and configure it"
clear: "First, set up the system (install and initialize). Then, configure it (adjust settings for your use case)."

ambiguous: "Review and revise"
clear: "Step 1: Review (read through once without editing). Step 2: Revise (make changes based on review)."
```

**Specify Quantities:**
```yaml
ambiguous: "Several options"
clear: "3-5 options"

ambiguous: "Brief description"
clear: "1-2 sentence description"

ambiguous: "Adequate time"
clear: "30-60 minutes"
```

**Define Success Criteria:**
```yaml
ambiguous: "Make it good enough"
clear: "Good enough means: (1) Answers the question, (2) No jargon without definition, (3) Under 2 pages"

ambiguous: "Ensure completeness"
clear: "Complete means: all four sections (objective, audience, constraints, context) have content"
```

**Output format:**
```yaml
ambiguity_resolution:
  - component: "Where ambiguity appears"

    ambiguous_version: "Original unclear passage"
    clear_version: "Refined unambiguous passage"

    ambiguity_type: "Pronoun|Conditional|Sequence|Quantity|Criteria"
    resolution_technique: "How ambiguity was resolved"

    interpretation_test:
      question: "Could this be interpreted multiple ways?"
      answer: "Yes|No"
      if_yes: "What interpretations are possible?"
```

### Step 5: Add Visual Structure
**Action:** Use formatting to make structure visible and scannable.

**Visual clarity techniques:**

**Hierarchical Structure:**
```yaml
technique: "Clear heading hierarchy"
example: |
  # Phase Name (H1)
  ## Step Name (H2)
  ### Sub-step Name (H3)

  Never skip levels (H1 → H3)
  Never use more than 4 levels
```

**Lists for Parallel Items:**
```yaml
technique: "Use bulleted/numbered lists"
when_to_use:
  - "More than 2 parallel items"
  - "Sequence matters (numbered)"
  - "Order doesn't matter (bulleted)"

bad: "You need to consider speed, quality, and cost when making this decision."
good: |
  "When making this decision, consider:
  - Speed: How fast do you need this?
  - Quality: What quality level is acceptable?
  - Cost: What's your budget?"
```

**Tables for Comparisons:**
```yaml
technique: "Use tables for structured comparisons"
example: |
  | Option | Pros | Cons | Best For |
  |--------|------|------|----------|
  | Fast   | Quick | Less thorough | Time pressure |
  | Thorough | Comprehensive | Takes longer | High stakes |
```

**Emphasis for Key Points:**
```yaml
technique: "Use bold, italic, or callouts sparingly"
rules:
  - Bold: Key terms on first use, critical warnings
  - Italic: Emphasis, subtle distinction
  - Callout box: Critical warnings, important notes
  - ALL CAPS: Never (reads as shouting)
```

**White Space:**
```yaml
technique: "Use white space to create breathing room"
rules:
  - Blank line between paragraphs
  - Blank line before/after lists
  - Blank line before/after headings
  - Break long paragraphs (max 4-5 lines)
```

**Output format:**
```yaml
visual_structure:
  - component: "Which part improved"

    before: "Original formatting"
    after: "Improved formatting"

    techniques_applied:
      - "Hierarchy"
      - "Lists"
      - "Tables"
      - "Emphasis"
      - "White space"

    scannability_improvement: "Can user find key info in <5 seconds?"
```

## Human Checkpoint
**When:** After clarity refinement, before quick guide creation

**Present to user:**
```
I've refined the system for clarity:

JARGON ELIMINATED: [count] terms
Examples:
- "[jargon]" → "[plain language]"
- "[jargon]" → "[plain language]"

CONCRETENESS ADDED:
Before: "[abstract example]"
After: "[concrete example]"

AMBIGUITY RESOLVED:
Before: "[ambiguous example]"
After: "[clear example]"

CLARITY TEST:
I gave this to someone unfamiliar with ATHENAS.
They could execute [X out of Y] steps without questions.

Does this clarity level feel right?
Any parts still confusing?
```

## Output Template
```yaml
refined_system:
  clarity_audit: []

  jargon_elimination: []

  concreteness_improvements: []

  ambiguity_resolution: []

  visual_structure: []

  clarity_metrics:
    jargon_density_before: 0
    jargon_density_after: 0
    improvement_percentage: 0

    ambiguous_passages_before: 0
    ambiguous_passages_after: 0

    novice_executability: "Percentage of steps executable without questions"

  metadata:
    refined_at: "ISO timestamp"
    clarity_level: "Expert-friendly|Mixed|Novice-friendly"
```

## Success Criteria
- **Jargon:** Technical terms eliminated or defined on first use
- **Concreteness:** All instructions include specific criteria or examples
- **Clarity:** Single interpretation possible for all instructions
- **Scannability:** Key information findable in <5 seconds
- **Novice-friendly:** 90%+ of steps executable without asking questions

## Common Pitfalls
- ❌ Over-simplifying to the point of inaccuracy
- ❌ Removing useful technical terms without replacement
- ❌ Adding so many examples that signal is lost in noise
- ❌ Over-formatting (bold/italic/callouts everywhere)
- ❌ Making everything explicit (losing progressive disclosure)

## Next Task
→ OP-4.2: Build Quick Guide
