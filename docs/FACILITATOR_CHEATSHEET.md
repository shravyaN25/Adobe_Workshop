# Workshop Facilitator Cheat Sheet
**Beyond Manual Grading: Build an AI-Powered Exam Generation and Grading System for ColdFusion Devs - 2 Hours**

---

## TIMELINE AT A GLANCE

| Time | Phase | Core Activity | Files |
|------|-------|---------------|-------|
| **0:00-0:10** | Hook | Show finished demo + ROI | index.html |
| **0:10-0:35** | LLM Basics | Live: Examples 1-3 + Extended Q&A | examples/ folder |
| **0:35-0:55** | Build | Workshop 1: Exam Generator | ui/exam-generator.html |
| **0:55-1:25** | Build | Workshop 2: Grader | ui/exam-grader.html |
| **1:25-1:45** | Advanced | Workshop 3: Function Tools | ui/tools-demo.html |
| **1:45-2:00** | Production | Best practices + Q&A + Recap | - |

**Note:** Workshop 4 (RAG) is beyond the scope of this 2-hour session. Provide as self-study material.

---

## KEY MESSAGES TO REPEAT

### Every 15 Minutes, Tie Back To:
1. **Time Saved:** "This task took 2-3 hours manually, now 2 minutes with AI"
2. **Teacher Impact:** "20 hours/month saved per teacher = more time for teaching"
3. **Start Simple:** "Don't need RAG for 1-5 documents - hardcode it!"

---

## IF RUNNING BEHIND

### Cut in This Order:
1. **Workshop 3 (Tools)** - Explain conceptually: "LLMs can call functions for personalization"
2. **Example 3 (Memory)** - Skip per-user memory demo
3. **Compress Q&A buffers** - Move questions to end
4. **Never cut:** Workshop 1 & 2 (the core value prop!)

### Speedrun Version (90 min):
- Phase 1: 30 min (compress Q&A)
- Workshop 1: 15 min
- Workshop 2: 25 min
- Skip Workshop 3 (Tools)
- Production: 20 min

**Note:** Workshop 4 (RAG) is not part of the 2-hour session plan.

---

## TALKING POINTS BY PHASE

### Phase 1: Hook (0-10 min)
**Script:** "Today we're building an AI exam generator for Class 10 Physics. But first, let me show you what we'll have built..."  
[Demo pre-built system]  
**Message:** "That was 30 seconds. Manually: 3 hours. Let's build it."

**ROI Slide:**
- Manual exam creation: 2-3 hours
- Manual grading (40 students): 2 hours
- With AI: 2 minutes total each
- **Teacher time saved: ~20 hours/month**

**Engagement:** "Show of hands - who spends hours grading exams?"

---

### Phase 1: LLM Basics (10-30 min)

**Example 1 - Simple Model (5 min)**
- "Stateless = no memory between calls"
- Audience: "What should we ask it?" [Take suggestions]

**Example 2 - System Messages (8 min)**
- "System message = personality/role"
- Demo: Poet to Scientist to Pirate
- Business tie: "For exams, we'll use 'You are a Class 10 Physics teacher'"

**Example 3 - Memory (7 min)**
- "Global vs per-user memory"
- Production note: "RAM = fast but lost on restart. Redis = persistent."

**Expected Questions:**
- "Cost?" - "$0.15 per 1M tokens. 100 exams = ~$3"
- "Hallucinations?" - "We'll use rubrics and validation"
- "Own models?" - "Yes! Works with Azure, Anthropic, local"

---

### Workshop 1: Exam Generator (30-45 min)

**Key Concepts:**
1. **Structured prompting:** "We define exact JSON schema"
2. **Hardcoded content:** "No RAG needed for 1-2 chapters"
3. **Error handling:** "LLMs break - use try/catch"

**Business Value:** "Parseable output means you can store in database and integrate with any LMS"

**Hands-On Flow:**
1. Open starter file together
2. Walk through each TODO section
3. Code along with attendees
4. Run and verify checkpoints
5. Discuss what was learned

**Discussion:** "What else could you generate? (Practice sheets, homework, quizzes)"

---

### Workshop 2: Grader (45-60 min)

**Key Concepts:**
1. **AI for ALL types:** MCQ, numerical, subjective - all graded by AI
2. **Rubric-based:** "We define criteria, AI enforces consistently"
3. **LLM as judge:** "Better at reasoning than simple string matching"
4. **RAG-ready:** "When RAG integrated, evaluates strictly on ingested materials"

**Business Value:**
- Manual: 3 min/student
- AI: 2 sec/student
- **90x faster!**

**Hands-On Flow:**
1. Show solution output first
2. Open starter file together
3. Code through TODOs
4. Verify checkpoints
5. Discuss AI's detailed feedback

**Expected Pushback:**
- "Trust AI grading MCQs?" - "AI provides reasoning, catches edge cases"
- "Complex answers?" - "LLMs excel at natural language understanding"

**Interactive:** "Let's modify an answer - make it partially correct"

---

### Workshop 3: Tools (60-75 min) - OPTIONAL

**If Running Behind:** Skip live demo, explain: "Tools let LLMs call functions. Example: getStudentProfile() for personalization."

**If Time Allows:**

**Key Concepts:**
- "LLM decides when to call tools"
- "Real-time data beats hardcoded prompts"

**Business Value:**
- Personalized content per student level
- Dynamic content from databases
- No prompt rewriting when data changes

**Demo:** Show how AI calls functions to adapt questions

---

### Workshop 4: RAG - BEYOND SESSION SCOPE

**NOT COVERED** in the 2-hour workshop. Available as self-study material.

**CRITICAL MESSAGE:** "Don't start with RAG. Graduate to it when needed."

**Decision Framework:**
```
Hardcoded (What we built):     RAG (When to upgrade):
✓ 1-5 documents                ✓ 10+ documents
✓ Fits in prompt               ✓ Frequent updates
✓ MVP phase                    ✓ Need citations
```

**If Doing Live Demo:**

**3 Steps:**
1. **Ingestion:** "Chunk docs, create embeddings, store in vector DB"
2. **Retrieval:** "Semantic search finds relevant chunks"
3. **Generation:** "Send only relevant context, not all 1000 docs"

**ROI Table:**

| Metric | Without RAG | With RAG |
|--------|-------------|----------|
| Docs | 5 | 1000+ |
| Updates | Manual code | Auto-sync |
| Token cost | $0.05 | $0.01 |
| Maintenance | 4 hr/mo | 10 min/mo |

**Acknowledge Challenges:** "Adds complexity: Vector DB, tuning, cost. Worth it at scale."

---

### Phase 4: Production (95-110 min)

**4 Topics (2 min each):**

**1. Memory Strategy**
- RAM: Fast, ephemeral
- Redis: Persistent, multi-server

**2. Cost Optimization**
- gpt-4o-mini for routine, gpt-4o for complex
- Cache system prompts (70% token savings)
- Batch 50 requests vs 50 separate calls

**3. Error Handling**
- try/catch JSON parsing
- Retry with exponential backoff
- Manual review fallback

**4. Security**
- Sanitize inputs (no prompt injection)
- Escape HTML outputs
- Rotate API keys quarterly

**Q&A Prompts (if silent):**
- "How to start?" - Pick ONE use case
- "Which model?" - Start with gpt-4o-mini
- "Timeline?" - Workshop 1-2 can ship in 1 sprint

---

### Phase 5: Wrap-up (110-120 min)

**Recap:** "You can now build:"
- AI exam generators
- Automated grading for all question types
- Tool-enhanced LLMs
- RAG systems

**Decision Tree:**
1. Start hardcoded (Workshop 1-2)
2. Add tools if needed (Workshop 3)
3. Graduate to RAG at 10+ docs (Workshop 4)

**Call to Action:** "Tomorrow, what's ONE thing you could automate? Think small - quiz generation, homework grading."

**Share:** "[Link to code] + [Contact info]"

---

## AUDIENCE ENGAGEMENT TACTICS

### Every 10 Minutes:
- Ask a question ("Who would use this?")
- Take a suggestion ("What should we ask the AI?")
- Poll ("Raise hand if...")
- Relate to their work ("Like when you...")

### Energy Check:
- **30 min:** Should see nodding, note-taking
- **60 min:** Take 5-min break (bathroom, stretch)
- **90 min:** Final energy push - make it interactive

---

## EMERGENCY PROTOCOLS

### If OpenAI API Fails:
1. Use pre-recorded screenshots
2. Say: "API is slow today - here's what it returns..."
3. Show code walkthrough instead of live run

### If Question Stumps You:
1. "Great question! Let me note that down"
2. "My hypothesis is... but let's verify after"
3. Never fake it - admit uncertainty

### If Running 10+ Min Over:
- Skip to Phase 5 immediately
- Say: "We'll email workshop files - try Workshop 3-4 on your own"

---

## PRE-WORKSHOP CHECKLIST

**1 Day Before:**
- **Set API Key:** Open `Application.cfc` and replace `YOUR_API_KEY_HERE` with your OpenAI key
- Test all workshop examples end-to-end
- Take screenshots of outputs (backup)
- Verify OpenAI billing is active
- Prepare attendee access to hands_on_guide.cfm
- Print `docs/FACILITATOR_CHEATSHEET.md` for quick reference

**1 Hour Before:**
- Open all workshop files in tabs
- CF logs visible in separate window
- Mobile hotspot ready (backup internet)
- Water bottle + timer visible

**Start of Workshop:**
- Introduce yourself (30 sec)
- Set expectations: "Hands-on code-along, ask anytime, all code shared after"
- Share hands_on_guide.cfm link
- Start timer (visible to you only)

---

## SUCCESS METRICS

**During Workshop:**
- Attendees asking "Could I use this for X?" = Engaged
- Taking photos of slides = Interested
- Actually coding along = Highly engaged

**After Workshop (Survey):**
- "Could you build an AI feature now?" - Target: 80% Yes
- "Was pace right?" - Target: 80% "Just right"
- "Most valuable segment?" - Expect: Phase 2 (Workshop 1-2)

---

## IF YOU REMEMBER NOTHING ELSE

### Top 3 Messages:
1. **"Start simple, scale when needed"** (Don't overbuild)
2. **"Every feature = time/quality saved"** (Business value)
3. **"Ship small wins first"** (Momentum over perfection)

### Core Demo:
- Workshop 1 (Exam Generator) + Workshop 2 (Grader) = The value prop
- Everything else is enhancement

### Fallback Plan:
- If disaster strikes, focus 100% on Workshops 1-2
- That alone is worth the 2 hours

---

## QUICK LINKS

- **Configuration:** `Application.cfc` (SET API KEY HERE)
- **Workshop Home:** `index.html`
- **Attendee Guide:** `hands_on_guide.cfm`
- **Full Guide:** `docs/facilitator_guide.cfm`
- **Documentation:** `docs/` folder (all facilitator resources)
- **LLM Examples:** `examples/example_01/02/03_*.cfm`
- **Workshop UI:** `ui/exam-generator.html, ui/exam-grader.html, ui/tools-demo.html`
- **Workshop API:** `api/workshop/workshop-1-generate-exam-starter.cfm, api/workshop/workshop-2-grade-all-starter.cfm, api/workshop/workshop-3-tools-starter.cfm, api/workshop/workshop-3-ai-generate-pdf-starter.cfm, api/workshop/workshop-4-store-results-mcp-starter.cfm`

**Note:** All workshop files now use centralized configuration from `Application.cfc` - update API key in one place!

---

## OPENING LINE

"Welcome! In the next two hours, you're going to build an AI system that generates Physics exams and grades them automatically - including MCQs, numerical problems, and subjective questions. But before we start coding, let me show you what you'll have built by the end..."
