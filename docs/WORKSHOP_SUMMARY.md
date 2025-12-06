# Workshop Package: Complete Summary

## Overview

**Beyond Manual Grading: Build an AI-Powered Exam Generation and Grading System for ColdFusion Devs**

Educational assessment is evolving, and AI is leading the transformation. This workshop teaches ColdFusion developers to build intelligent exam generation and grading systems using Large Language Models. You'll discover how to automate the entire assessment lifecycle: generating pedagogically sound questions across multiple formats (MCQs, numerical problems, subjective questions), implementing fair and consistent AI-powered grading with detailed feedback, and extending functionality using function tools for tasks like PDF generation, exam storage, and bulk grading. No AI experience needed—we start with LLM fundamentals and progress through structured prompting, JSON output validation, and error handling. Leave with practical skills and adaptable code that can dramatically reduce assessment workload while maintaining quality standards.

---

## Key Takeaways

### 1. Build an AI-Driven Exam Generation & Grading System

Participants will develop a complete workflow that generates ColdFusion-focused exams and automatically grades all question types.

**Showcases:** How LLMs can automate time-consuming educational tasks end-to-end.

### 2. Learn Core LLM Concepts Through Guided, Hands-On Coding

Attendees explore prompts, system messages, memory, and evaluation as they build exam generation, answer grading, and feedback flows step-by-step in ColdFusion.

**Showcases:** How fundamental LLM behaviors work by seeing them applied in real workflows during live code-along exercises.

### 3. Create Adaptive Assessments with Real-Time Data Tools

Developers will use LLM function tools to fetch curriculum or student data and generate personalized assessments.

**Showcases:** How AI can integrate with existing systems to build dynamic, context-aware workflows.

---

## Deliverables

### Workshop Materials (Ready to Use)

| File | Purpose | Type |
|------|---------|------|
| **index.html** | Visual workshop landing page | Entry Point |
| **ui/exam-generator.html** | Workshop 1 UI | UI |
| **ui/exam-grader.html** | Workshop 2 UI | UI |
| **ui/tools-demo.html** | Workshop 3 UI | UI |
| **ui/rag-demo.html** | Workshop 4 UI (optional) | UI |
| **ui/js/app.js** | jQuery AJAX handlers | Frontend |
| **api/workshop/workshop-1-generate-exam-starter.cfm** | Workshop 1 backend starter | API |
| **api/workshop/workshop-1-generate-exam-solution.cfm** | Workshop 1 backend solution | API |
| **api/workshop/workshop-2-grade-all-starter.cfm** | Workshop 2 backend starter | API |
| **api/workshop/workshop-2-grade-all-solution.cfm** | Workshop 2 backend solution | API |
| **api/workshop/workshop-3-tools-starter.cfm** | Workshop 3 backend starter | API |
| **api/workshop/workshop-3-tools-solution.cfm** | Workshop 3 backend solution | API |
| **api/workshop/workshop-3-ai-generate-pdf-starter.cfm** | Workshop 3 PDF generation starter | API |
| **api/workshop/workshop-3-ai-generate-pdf-solution.cfm** | Workshop 3 PDF generation solution | API |
| **api/workshop/workshop-4-store-results-mcp-starter.cfm** | Workshop 4 MCP storage starter | API |
| **api/workshop/workshop-4-store-results-mcp-solution.cfm** | Workshop 4 MCP storage solution | API |
| **api/rag-demo.cfm** | Workshop 4 backend (demo only) | API |
| **tool/studentTool.cfc** | Supporting tool for Workshop 3 | Supporting |
| **hands_on_guide.cfm** | Attendee instructions | Guide |
| **curriculum_content.cfm** | Copy-paste content for attendees | Reference |
| **Application.cfc** | Centralized API key and config | Configuration |
| **css/workshop.css** | Unified stylesheet for all pages | Styling |

### Facilitator Resources

| File | Purpose |
|------|---------|
| **hands_on_guide.cfm** | Attendee instructions for code-along |
| **docs/facilitator_guide.cfm** | Complete presenter notes with scripts |
| **docs/FACILITATOR_CHEATSHEET.md** | Quick reference during workshop |
| **docs/REVIEW_RESPONSES.md** | Design principles and approach |
| **docs/PRESENTATION_SLIDES.md** | Ready-to-present slides |
| **README.md** | Complete package documentation |

---

## Workshop Flow

```
[0:00-0:10]  HOOK: Show finished demo + ROI
[0:10-0:35]  LLM BASICS: Examples 1-3 + Extended Q&A
[0:35-0:55]  BUILD: Exam Generator (Hardcoded Content)
[0:55-1:25]  BUILD: AI Grader (All Question Types)
[1:25-1:45]  ADVANCED: Function Tools
[1:45-2:00]  PRODUCTION: Best Practices + Q&A + Wrap

Note: Workshop 4 (RAG) is beyond scope - available as self-study material.
```

---

## How to Use This Package

### Step 1: Review (30 minutes)
1. Open `workshop/index.html` - See the visual landing page
2. Read `docs/REVIEW_RESPONSES.md` - Understand design principles
3. Skim `README.md` - Get the big picture

### Step 2: Prepare (1 hour)
1. Read `docs/facilitator_guide.cfm` - Learn talking points
2. Print `docs/FACILITATOR_CHEATSHEET.md` - Have during workshop
3. Test run Workshop 1 & 2 via UI - Verify they work

### Step 3: Customize (30 minutes)
1. **Update API Key in `Application.cfc`** (centralized configuration)
2. Customize business scenario if needed
3. Adjust timing based on your audience

### Step 4: Deliver (2 hours)
1. Open `index.html` for attendees
2. Share `hands_on_guide.cfm` link
3. Attendees work in `api/workshop/workshop-*-starter.cfm` files, test via UI
4. Follow `docs/FACILITATOR_CHEATSHEET.md` timing
5. If behind: Skip Workshop 3 & 4
6. If ahead: Deep dive on audience questions

---

## Design Philosophy

1. **Show Magic First** - Demo the finished product in first 5 minutes
2. **Simple to Complex** - Start with strings, end with tools. Gradual complexity.
3. **Business Always** - Every feature = time saved or quality improved
4. **Hands-On Learning** - Attendees write code, not just watch
5. **Modern Architecture** - Demonstrate proper UI/API separation for production-ready patterns

---

## Key Differentiators

### Compared to Typical AI Workshops:

| Traditional Approach | This Workshop |
|---------------------|---------------|
| Jump to RAG immediately | Start simple, RAG is optional |
| "Cool tech" focus | Every feature = ROI metric |
| 15 min on LLM basics | 50 min on LLM fundamentals |
| Theory-heavy | 70% hands-on coding |
| One-size-fits-all timing | Flexible modules |
| Generic use cases | Concrete business scenario |
| Watch facilitator code | Code-along with TODOs |

---

## File Structure

```
cfusion/wwwroot/workshop/
├── index.html                         # Start here (landing page)
├── README.md                          # Package overview (start here)
├── Application.cfc                    # SET API KEY HERE (centralized config)
├── hands_on_guide.cfm                 # Attendee instructions
├── curriculum_content.cfm             # Copy-paste content for attendees
├── docs/                              # Facilitator documentation
│   ├── WORKSHOP_SUMMARY.md            # This file (package overview)
│   ├── facilitator_guide.cfm          # Detailed presenter notes
│   ├── FACILITATOR_CHEATSHEET.md      # Print this (quick ref)
│   ├── REVIEW_RESPONSES.md            # Design principles
│   └── PRESENTATION_SLIDES.md         # Ready-to-present slides
├── examples/                          # LLM basics examples
│   ├── example_01_simple_model.cfm    # Example 1: Stateless
│   ├── example_02_aiservice_basics.cfm # Example 2: System messages
│   └── example_03_chat_memory.cfm     # Example 3: Memory
├── resources/                         # Generated content (Workshop 1 → 2)
│   ├── questionspaper.json            # Auto-generated exam (Workshop 1)
│   └── README.md                      # Resources folder documentation
├── ui/                                # Frontend UI layer
│   ├── exam-generator.html            # Workshop 1 UI
│   ├── exam-grader.html               # Workshop 2 UI
│   ├── tools-demo.html                # Workshop 3 UI
│   ├── rag-demo.html                  # Workshop 4 UI
│   └── js/
│       └── app.js                     # jQuery AJAX handlers
├── api/                               # Backend API layer
│   ├── generate-exam-starter.cfm      # Workshop 1 starter
│   ├── generate-exam-solution.cfm     # Workshop 1 solution
│   ├── grade-exam-starter.cfm         # Workshop 2 starter
│   ├── grade-exam-solution.cfm        # Workshop 2 solution
│   ├── tools-starter.cfm              # Workshop 3 starter
│   ├── tools-solution.cfm             # Workshop 3 solution
│   ├── rag-demo.cfm                   # Workshop 4 (demo only)
│   └── get-saved-exam.cfm             # Retrieve saved exam
├── css/
│   └── workshop.css                   # Unified stylesheet
└── tool/
    └── studentTool.cfc                # Supporting CFC
```

---

## Success Indicators

**During Workshop:**
- Attendees asking "Could I use this for X?"
- Taking photos of code
- Testing own examples
- Actually coding along

**Post-Workshop (1 month):**
- 80%+ say "I could build an AI feature now"
- At least 3 attendees start prototypes
- At least 1 production deployment

---

## Next Steps

**Immediate (Today):**
1. Browse `workshop/index.html`
2. Read `docs/REVIEW_RESPONSES.md` for design principles
3. Test Workshop 1 & 2 via the UI

**This Week:**
1. Read full `docs/facilitator_guide.cfm`
2. Print `docs/FACILITATOR_CHEATSHEET.md`
3. Customize scenario for your audience
4. Do a 20-minute dry run

**Before Workshop:**
1. Full rehearsal (90 min version)
2. Verify all demos work
3. Prepare attendee materials

---

## Core Value Proposition

**The goal:** Get attendees to ship ONE AI feature, not teach everything about LLMs.

**Approach:** Start simple. Show value. Build momentum.

---

*Workshop Package Created: November 2025*
