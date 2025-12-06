# Beyond Manual Grading: Build an AI-Powered Exam Generation and Grading System for ColdFusion Devs

## Workshop Overview

**Duration:** 2 hours  
**Audience:** ColdFusion developers new to LLMs

Educational assessment is evolving, and AI is leading the transformation. This workshop teaches ColdFusion developers to build intelligent exam generation and grading systems using Large Language Models. You'll discover how to automate the entire assessment lifecycle: generating pedagogically sound questions across multiple formats (MCQs, numerical problems, subjective questions), implementing fair and consistent AI-powered grading with detailed feedback, and extending functionality using function tools for tasks like PDF generation, exam storage, and bulk grading. No AI experience needed—we start with LLM fundamentals and progress through structured prompting, JSON output validation, and error handling. Leave with practical skills and adaptable code that can dramatically reduce assessment workload while maintaining quality standards.

---

## Quick Navigation

| Document | Purpose | Read Time |
|----------|---------|-----------|
| **[index.html](./index.html)** | Visual workshop landing page | 5 min |
| **[hands_on_guide.cfm](./hands_on_guide.cfm)** | Attendee instructions for code-along | 10 min |
| **[WORKSHOP_SUMMARY.md](./docs/WORKSHOP_SUMMARY.md)** | Complete package summary and overview | 15 min |
| **[ARCHITECTURE.md](./docs/ARCHITECTURE.md)** | System architecture and flow diagrams | 20 min |
| **[ARCHITECTURE_DIAGRAMS.md](./docs/ARCHITECTURE_DIAGRAMS.md)** | Visual Mermaid diagrams (12 diagrams) | 15 min |
| **[facilitator_guide.cfm](./docs/facilitator_guide.cfm)** | Detailed presenter notes with scripts | 30 min |
| **[FACILITATOR_CHEATSHEET.md](./docs/FACILITATOR_CHEATSHEET.md)** | Quick reference during workshop | 5 min |
| **[REVIEW_RESPONSES.md](./docs/REVIEW_RESPONSES.md)** | Design principles and approach | 10 min |
| **[PRESENTATION_SLIDES.md](./docs/PRESENTATION_SLIDES.md)** | Presentation slides for workshop | 10 min |

---

## Workshop Materials

### Core Workshops (Hands-On Code-Along)

**Workshop 1: Structured Exam Generation**
- UI: `ui/exam-generator.html`
- API: `api/workshop/workshop-1-generate-exam-starter.cfm`, `api/workshop/workshop-1-generate-exam-solution.cfm`
- Generate 5-question exam from hardcoded content (NO RAG required)

**Workshop 2: AI-Powered Grading**
- UI: `ui/exam-grader.html`
- API: `api/workshop/workshop-2-grade-all-starter.cfm`, `api/workshop/workshop-2-grade-all-solution.cfm`
- Grade ALL question types (MCQ, subjective) using AI

**Workshop 3: Function Tools**
- UI: `ui/tools-demo.html`
- API: `api/workshop/workshop-3-tools-starter.cfm`, `api/workshop/workshop-3-tools-solution.cfm`, `api/workshop/workshop-3-ai-generate-pdf-starter.cfm`, `api/workshop/workshop-3-ai-generate-pdf-solution.cfm`
- Personalized exams using database lookups via function tools, AI-powered PDF generation

**Workshop 4: MCP Storage**
- UI: `ui/exam-grader.html` (integrated)
- API: `api/workshop/workshop-4-store-results-mcp-starter.cfm`, `api/workshop/workshop-4-store-results-mcp-solution.cfm`
- Store grading results using AI with MCP client/server architecture

### Optional (Beyond 2-Hour Session)

**Workshop 4: RAG Integration**
- UI: `ui/rag-demo.html`
- API: `api/rag-demo.cfm`
- Scaling to 100+ documents with Retrieval-Augmented Generation

### Supporting Files
- `Application.cfc` - Centralized configuration (API key, model settings)
- `css/workshop.css` - Unified stylesheet for all workshop pages
- `ui/js/app.js` - jQuery-based AJAX handlers for all API calls
- `hands_on_guide.cfm` - Step-by-step attendee instructions
- `curriculum_content.cfm` - Hardcoded curriculum for easy copy-paste
- `tool/studentTool.cfc` - Mock student data for Workshop 3
- `examples/` - LLM basics examples (simple model, system messages, memory)
- `resources/` - Generated exam papers (Workshop 1 saves here, Workshop 2 reads from here)

---

## Workshop Flow (2 Hours)

```
Phase 1: Foundation (35 min)
├── Hook: Show completed demo (ROI + working solution)
├── LLM Basics: Examples 1-3 (Stateless, Memory, System Messages)
└── Extended Q&A for fundamentals

Phase 2: Hands-On Build (50 min) - CORE VALUE
├── Workshop 1: Exam Generator (20 min code-along)
└── Workshop 2: AI Grader (30 min code-along)

Phase 3: Advanced Tools (20 min)
└── Workshop 3: Function Tools (real-time data integration)

Phase 4 & 5: Production + Wrap (15 min)
├── Best Practices
├── Q&A
└── Recap + Call to Action

Note: Workshop 4 (RAG) is self-study material, not covered in session.
```

---

## Progressive Learning Approach

**50 minutes dedicated to LLM fundamentals** (vs typical 15-20 min):
- Phase 1 (20 min): Pure LLM basics
- Phase 2 (20 min): Applied concepts
- Throughout (10 min): Q&A and live experimentation

**Interactive Learning:**
- Code-along format with TODOs
- Checkpoint system at each milestone
- Live participation: "What should we try?"
- Common questions addressed: Cost, hallucinations, trust

**Built-in Flexibility:**
- Skip Workshop 3 if audience needs more time on basics
- Compress Q&A to stay on schedule
- Never cut Workshops 1 & 2 (core value)

---

## Time Management Guide

### Full Workshop (2 Hours - Fundamentals to Tools)
```
Phase 1: LLM Basics         → 35 min
Workshop 1: Exam Generator  → 20 min
Workshop 2: Grader          → 30 min
Workshop 3: Tools           → 20 min
Phase 4 & 5: Production     → 15 min
─────────────────────────────────────
TOTAL                       → 120 min
```

### Core Workshop (If Pressed for Time)
```
Phase 1: LLM Basics         → 30 min
Workshop 1: Exam Generator  → 15 min
Workshop 2: Grader          → 25 min
Phase 4 & 5: Production     → 20 min
─────────────────────────────────────
TOTAL (Minimum)             → 90 min
```

**If Running Behind:** Cut Workshop 3 (explain conceptually), compress Q&A  
**Never Cut:** Workshops 1 & 2 (the core value proposition)  
**Beyond Scope:** Workshop 4 (RAG) - Provide as self-study material

---

## Technical Requirements

**For Attendees:**
- Basic ColdFusion knowledge
- Understanding of JSON and REST APIs
- No prior LLM experience required

**For Facilitator:**
- OpenAI API key with billing enabled (set in `Application.cfc`)
- ColdFusion server running locally
- Backup: Screenshots of demo outputs

---

## Quick Start (For Facilitators)

### Setup (15 minutes before workshop)
1. **Set API Key:** Open `Application.cfc` and replace `YOUR_API_KEY_HERE` with your OpenAI API key
2. Test workshop loads: `http://localhost:8500/workshop/index.html`
3. Test examples: `http://localhost:8500/workshop/examples/example_01_simple_model.cfm`
4. Share `hands_on_guide.cfm` link with attendees

**Note:** All workshop files now use centralized configuration from `Application.cfc`. You only need to update the API key in one place!

### Preparation Checklist
**1 Day Before:**
- Test all workshop files end-to-end
- Take screenshots of expected outputs
- Review facilitator guide talking points

**1 Hour Before:**
- Open all files in browser tabs
- CF logs visible
- Timer ready
- Backup internet connection tested

**Start of Workshop:**
- Set expectations: "Hands-on, interactive, code shared after"
- Share hands_on_guide.cfm link
- Deliver opening line: "Let me show you what we'll build..."

---

## Hands-On Format Details

**Each workshop follows:**
1. Facilitator demonstrates solution output
2. Attendees code along using starter files with TODOs
3. Checkpoint verification at each step
4. Discussion: What did we learn?

**Starter files guide attendees step-by-step:**
- `// TODO 1: Create AI service` with hints
- `// CHECKPOINT: Verify service created`
- Solution files available for reference

---

## Design Philosophy

1. **Show Magic First** - Demo the finished product in first 5 minutes
2. **Simple to Complex** - Start with strings, end with tools. Gradual complexity.
3. **Business Always** - Every feature = time saved or quality improved
4. **Hands-On Learning** - Attendees write code, not just watch

---

## Success Criteria

**During Workshop:**
- Attendees asking "Could I use this for X?" (engaged)
- Taking photos/notes (interested)
- Actually coding along (highly engaged)

**Post-Workshop (1 month):**
- 80%+ say "I could build an AI feature now"
- At least 3 attendees built prototypes
- At least 1 production deployment

---

## Additional Resources

**Included in Workshop:**
- All starter and solution source code
- 3 LLM basics examples in `examples/` folder
- Curriculum content file for easy copy-paste
- Comprehensive facilitator notes in `docs/` folder

**External References:**
- [LangChain4j Documentation](https://docs.langchain4j.dev/)
- [OpenAI Best Practices](https://platform.openai.com/docs/guides/prompt-engineering)
- [OpenAI Pricing Calculator](https://openai.com/pricing)

---

## Customization

**API Configuration:** Edit `Application.cfc` to set API key and default model  
**Business Scenario:** Edit Greenwood High School scenario in workshop files to match your audience  
**Timing:** Use FACILITATOR_CHEATSHEET.md to adjust pacing  
**Content:** Update `curriculumContent` variable in Workshop 1 for different subjects

---

## Support

For detailed scripts, troubleshooting, and Q&A responses, refer to:
- `docs/facilitator_guide.cfm` - Complete presenter notes
- `docs/FACILITATOR_CHEATSHEET.md` - Quick reference during workshop
- `docs/WORKSHOP_SUMMARY.md` - Complete package overview
- `docs/PRESENTATION_SLIDES.md` - Presentation slides

---

## License & Usage

These workshop materials are designed for internal training purposes.  
Feel free to customize for your organization's needs.

---

**Workshop Created:** November 2025  
**Maintained By:** ColdFusion AI Team
