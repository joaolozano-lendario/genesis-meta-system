# Getting Started with GENESIS Standalone

**Welcome to GENESIS v2.0.0 Standalone Edition!**

This guide will have you generating your first Claude Code Native system in 5 minutes.

---

## Prerequisites

- **Claude Code CLI** installed on your machine
- Basic understanding of what you want to build

---

## Step 1: Open the Project (30 seconds)

```bash
# Navigate to GENESIS directory
cd D:/deploy-ready/genesis

# Open in Claude Code
claude
```

You should see Claude Code start up with the GENESIS project loaded.

---

## Step 2: Verify Installation (1 minute)

### Check System State
```bash
# In Claude Code, type:
cat STATE.yaml
```

You should see:
- Version: 2.0.0
- Status: CERTIFIED
- Edition: State-of-Art Standalone
- Deployment: STANDALONE

### Verify Commands Available
```bash
# Type "/" to see available commands
# You should see 10 GENESIS commands:
/GENESIS:tasks:generate-system
/GENESIS:tasks:validate-system
/GENESIS:tasks:list-systems
# ... and 7 more
```

---

## Step 3: Generate Your First System (3 minutes)

### Start the Generator
```bash
/GENESIS:tasks:generate-system
```

### Follow the Interactive Wizard

**Phase 1: Describe Your System (G0)**

Claude will ask: *"What system do you want to create?"*

Example response:
```
I want to create a Content Pipeline system.

It should:
- Collect content ideas from various sources
- Organize ideas by topic and priority
- Generate content outlines
- Track content production status
- Measure content performance

Domain type: CREATIVE/OPERATIONAL hybrid
```

**Phase 2: Confirm Classification (G1)**

Claude analyzes and classifies your system, then asks for confirmation.

Example:
```
Classification:
- Domain: CREATIVE (with OPERATIONAL elements)
- Complexity: MEDIUM
- Agents needed: 4-5
- Depth: MEDIUM (4 sub-phases, 3 checkpoints)

Approve? (yes/no)
```

Type: `yes`

**Phase 3: Approve Architecture (G2)**

Claude designs the system architecture and asks for approval.

Example:
```
Architecture:
Agents:
  - @orchestrator - Coordinates pipeline
  - @collector - Gathers content ideas
  - @organizer - Structures and prioritizes
  - @generator - Creates outlines
  - @tracker - Measures performance

Phases:
  P0: Collect ideas
  P1: Organize & prioritize
  P2: Generate outlines
  P3: Track production
  P4: Measure impact

Approve? (yes/no)
```

Type: `yes`

**Phase 4: Watch Progress**

TodoWrite shows 11 items of progress as Claude generates:
- [x] P0: Interpret domain brief
- [x] G0: Validate brief understanding
- [x] P1: Classify domain type
- [x] G1: Confirm classification
- [x] P2: Design system architecture
- [x] G2: Approve architecture
- [in_progress] P3-P6: Generate components
- [ ] G7: Pre-assembly validation
- [ ] P7: Assemble system
- [ ] P8: Validate and certify
- [ ] G8: Final approval

**Phase 5: Final Approval (G8)**

After validation, Claude shows final score and asks for approval.

Example:
```
System Generation Complete!

Quality Scores:
- Completeness: 96%
- Consistency: 100%
- Principles: 94%
- Overall: 97%

System Location: outputs/systems/content-pipeline/

Approve and finalize? (yes/no)
```

Type: `yes`

---

## Step 4: Explore Your Generated System (1 minute)

```bash
# Navigate to your system
cd outputs/systems/content-pipeline/

# View main configuration
cat CLAUDE.md

# List generated files
ls -la

# You should see:
# - CLAUDE.md (system config)
# - config.yaml (settings)
# - agents/ (4-5 agents)
# - tasks/ (organized by phase)
# - workflows/ (orchestration)
# - templates/ (if any)
# - checklists/ (quality gates)
# - knowledge/ (domain knowledge)
```

---

## Step 5: Use Your System

### Open Your Generated System
```bash
# Close GENESIS
# Navigate to your system
cd outputs/systems/content-pipeline/

# Open in Claude Code
claude
```

### Your System is Ready!

You now have a complete Claude Code Native system with:
- Specialized agents for your domain
- Executable tasks with clear inputs/outputs
- Orchestrated workflows
- Knowledge base
- Slash commands (if configured)
- Quality checklists

---

## Next Steps

### Learn More
- Read `docs/QUICK-START.md` for detailed features
- Read `docs/USER-GUIDE.md` for comprehensive documentation
- Read `docs/EXAMPLES.md` for more example systems

### Validate Your System
```bash
# Back in GENESIS project
/GENESIS:tasks:validate-system outputs/systems/content-pipeline/
```

### Generate More Systems
```bash
/GENESIS:tasks:generate-system
```

Each system is independent and can be customized.

---

## Common Commands

| Command | Purpose |
|---------|---------|
| `/GENESIS:tasks:generate-system` | Generate new system |
| `/GENESIS:tasks:validate-system` | Validate existing system |
| `/GENESIS:tasks:list-systems` | List all generated systems |
| `/GENESIS:tasks:show-system` | Show system details |
| `/GENESIS:tasks:export-system` | Export for deployment |
| `/GENESIS:tasks:delete-system` | Delete system |
| `/GENESIS:tasks:run-tests` | Run 20 automated tests |

---

## Tips for Success

### 1. Be Specific in Your Description
Instead of: "A project management system"
Better: "A system for managing creative projects with clients, tracking deliverables, handling feedback rounds, and invoicing"

### 2. Specify Domain Type if You Know It
- COGNITIVE: Deep reasoning, personality modeling
- CREATIVE: Content generation, design
- TECHNICAL: Automation, DevOps
- OPERATIONAL: Business processes, workflows
- HYBRID: Combination

### 3. Think About Transformation
Describe the "FROM → TO" transformation:
- FROM: Scattered ideas, lost notes
- TO: Organized system with actionable tasks

### 4. Trust the Process
GENESIS asks questions at critical points (G0, G1, G2, G8). Take time to review and approve.

### 5. Iterate if Needed
If the first generation isn't perfect:
- Generate again with more detail
- Or generate base system, then customize manually

---

## Troubleshooting

### "Command not found"
- Verify you're in GENESIS directory: `pwd`
- Check commands exist: `ls .claude/commands/GENESIS/tasks/`

### "Generation failed"
- Check STATE.yaml for errors
- Read error message carefully
- Try `/GENESIS:tasks:resume-generation`

### "Low quality score"
- This is normal for first generation
- Manually refine the system
- Re-validate with `/GENESIS:tasks:validate-system`

---

## Example Domain Briefs

### Example 1: Growth OS
```
A personal growth management system.

Transforms scattered insights and vague goals into an organized
system for continuous improvement.

Key features:
- Weekly review workflow
- Capture insights from books, podcasts, conversations
- Analyze patterns across life areas
- Generate prioritized actions
- Track progress over time

Domain: OPERATIONAL
Users: Individuals focused on personal development
```

### Example 2: Research Assistant
```
An AI-powered research assistant for academic work.

Transforms literature review chaos into structured knowledge.

Key features:
- Ingest papers (PDF, web)
- Extract key findings
- Build knowledge graph
- Generate literature summaries
- Suggest research gaps

Domain: COGNITIVE
Users: Researchers, PhD students
```

### Example 3: Content Factory
```
A content generation and distribution system.

Transforms ideas into published, optimized content across platforms.

Key features:
- Ideation and brainstorming
- Research and outline generation
- Multi-format creation (blog, social, video scripts)
- SEO optimization
- Cross-platform distribution
- Performance analytics

Domain: CREATIVE + OPERATIONAL
Users: Content creators, marketing teams
```

---

## Success!

You've now:
- [x] Opened GENESIS
- [x] Verified installation
- [x] Generated your first system
- [x] Explored the output
- [x] Learned next steps

**Congratulations!** You're ready to generate sophisticated Claude Code Native systems.

---

## Get Help

- **Documentation:** docs/
- **FAQ:** docs/FAQ.md
- **Troubleshooting:** docs/TROUBLESHOOTING.md
- **Examples:** docs/EXAMPLES.md
- **Architecture:** docs/ARCHITECTURE.md

---

*GENESIS v2.0.0 Standalone Edition*
*Meta-Sistema Claude Code Native*
*From Brief to System in Minutes*
