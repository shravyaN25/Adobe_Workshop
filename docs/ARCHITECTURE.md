# Workshop Application Architecture

## System Overview

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        Workshop Application                             │
│                  AI-Powered Exam Generation & Grading System            │
└─────────────────────────────────────────────────────────────────────────┘

                                    ▼

┌─────────────────────────────────────────────────────────────────────────┐
│                          PRESENTATION LAYER                             │
├─────────────────────────────────────────────────────────────────────────┤
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌─────────────┐  │
│  │ index.html   │  │exam-generator│  │ exam-grader  │  │tools-demo   │  │
│  │ (Landing)    │  │  .html       │  │  .html       │  │ .html       │  │
│  └──────────────┘  └──────────────┘  └──────────────┘  └─────────────┘  │
│                                                                         │
│  ┌─────────────────────────────────────────────────────────────────┐    │
│  │ workshop.css (Unified Styling)                                  │    │
│  └─────────────────────────────────────────────────────────────────┘    │
│                                                                         │
│  ┌─────────────────────────────────────────────────────────────────┐    │
│  │ app.js (jQuery AJAX + Event Handlers)                           │    │
│  └─────────────────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────────────────┘
                                    │
                                    │ HTTP/AJAX Requests
                                    ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                          API LAYER (ColdFusion)                         │
├─────────────────────────────────────────────────────────────────────────┤
│  Configuration                                                          │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │ Application.cfc (API Keys, Default Model, Curriculum Content)   │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                                                                         │
│  Workshop Endpoints (api/workshop/)                                     │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐     │
│  │ workshop-1-*.cfm │  │ workshop-2-*.cfm │  │ workshop-3-*.cfm │     │
│  │ Generate Exam    │  │ Grade Answers    │  │ Tools + PDF      │     │
│  │ (starter/solution)│  │ (starter/solution)│  │ (starter/solution)│   │
│  └──────────────────┘  └──────────────────┘  └──────────────────┘     │
│                                                                         │
│  ┌──────────────────┐                                                   │
│  │ workshop-4-*.cfm │  MCP Storage                                      │
│  │ (starter/solution)│                                                   │
│  └──────────────────┘                                                   │
│                                                                         │
│  Utility Endpoints                                                      │
│  ┌────────────┐  ┌─────────────┐  ┌──────────────┐  ┌─────────────┐  │
│  │ config.cfm │  │list-exams   │  │get-exam-by-  │  │generate-pdf │  │
│  │            │  │.cfm         │  │filename.cfm  │  │.cfm         │  │
│  └────────────┘  └─────────────┘  └──────────────┘  └─────────────┘  │
└─────────────────────────────────────────────────────────────────────────┘
                                    │
                                    │ AI Service Calls
                                    ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                     AI SERVICE LAYER (ColdFusion AI Module)            │
├─────────────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────────────┐  │
│  │ getChatModel(config) → ChatModel Instance                       │  │
│  │   - Provider: OpenAI                                            │  │
│  │   - Model: gpt-4, gpt-3.5-turbo, etc.                          │  │
│  │   - API Key from Application.cfc                                │  │
│  └─────────────────────────────────────────────────────────────────┘  │
│                                                                         │
│  ┌─────────────────────────────────────────────────────────────────┐  │
│  │ getAiService(config) → AI Service Instance                      │  │
│  │   - Chat Model                                                  │  │
│  │   - Chat Memory (Application Scoped - Persistent)               │  │
│  │   - Tools (Function Tools / MCP Client)                         │  │
│  └─────────────────────────────────────────────────────────────────┘  │
│                                                                         │
│  Application Scoped Services (Persistent Across Requests)              │
│  ┌─────────────────────────────────────────────────────────────────┐  │
│  │ application.examGeneratorAiService  (Workshop 1)                │  │
│  │ application.gradeAllAiService       (Workshop 2)                │  │
│  │ application.pdfGeneratorAiService   (Workshop 3)                │  │
│  │ application.mcpStorageAiService     (Workshop 4)                │  │
│  └─────────────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────────────┘
                                    │
                      ┌─────────────┴─────────────┐
                      │                           │
                      ▼                           ▼
┌──────────────────────────────────┐  ┌─────────────────────────────────┐
│  TOOLS LAYER                     │  │  MCP LAYER                      │
├──────────────────────────────────┤  ├─────────────────────────────────┤
│  Function Tools (Workshop 3)     │  │  MCP Client/Server (Workshop 4) │
│  ┌────────────────────────────┐  │  │  ┌───────────────────────────┐ │
│  │ tool/pdfTool.cfc           │  │  │  │ MCP Client                │ │
│  │  - generateFullExamPDF()  │  │  │  │  - HTTP Transport         │ │
│  │  - generateQuestionPaper()│  │  │  │  - Capabilities Builder   │ │
│  └────────────────────────────┘  │  │  └───────────────────────────┘ │
│                                   │  │              │                  │
│  ┌────────────────────────────┐  │  │              ▼                  │
│  │ tool/studentTool.cfc      │  │  │  ┌───────────────────────────┐ │
│  │  - getStudentProfile()    │  │  │  │ MCP Server                │ │
│  │  - getTestHistory()       │  │  │  │  mcp/resultStorageServer  │ │
│  └────────────────────────────┘  │  │  └───────────────────────────┘ │
│                                   │  │              │                  │
│  AI calls these functions via    │  │              ▼                  │
│  tool execution requests          │  │  ┌───────────────────────────┐ │
│                                   │  │  │ mcp/resultStorageTool.cfc │ │
│                                   │  │  │  - storeGradingResults()  │ │
│                                   │  │  └───────────────────────────┘ │
└──────────────────────────────────┘  └─────────────────────────────────┘
                      │                           │
                      └─────────────┬─────────────┘
                                    ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                          STORAGE LAYER                                  │
├─────────────────────────────────────────────────────────────────────────┤
│  File System (JSON)                                                     │
│  ┌─────────────────────────────────────────────────────────────────┐  │
│  │ resources/                                                       │  │
│  │   ├── questionspaper.json  (Latest exam for grading)            │  │
│  │   ├── exam_YYYYMMDD_HHMMSS.json  (Timestamped exams)           │  │
│  │   └── result/                                                    │  │
│  │       └── grading_result_YYYYMMDD_HHMMSS.json                   │  │
│  └─────────────────────────────────────────────────────────────────┘  │
│                                                                         │
│  Generated PDFs                                                         │
│  ┌─────────────────────────────────────────────────────────────────┐  │
│  │ resources/pdf/                                                   │  │
│  │   ├── exam_full_YYYYMMDD_HHMMSS.pdf                            │  │
│  │   └── exam_questions_YYYYMMDD_HHMMSS.pdf                       │  │
│  └─────────────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────────────┘
                                    │
                                    │ API Calls
                                    ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                      EXTERNAL SERVICES                                  │
├─────────────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────────────┐  │
│  │ OpenAI API                                                       │  │
│  │   - GPT-4 / GPT-3.5-turbo                                       │  │
│  │   - JSON Mode                                                    │  │
│  │   - Function Calling                                             │  │
│  │   - Token Usage Tracking                                         │  │
│  └─────────────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## Workshop Flow Architecture

```
┌────────────────────────────────────────────────────────────────────────┐
│                        WORKSHOP PROGRESSION                             │
└────────────────────────────────────────────────────────────────────────┘

PHASE 1: Foundation (25 min)
┌─────────────────────────────────────────────────────────────────┐
│ LLM Basics Examples                                             │
├─────────────────────────────────────────────────────────────────┤
│  Example 1: Simple Model                                        │
│    └─> Stateless AI calls, basic prompting                     │
│                                                                  │
│  Example 2: AI Service                                          │
│    └─> System messages, context, chat requests                 │
│                                                                  │
│  Example 3: Chat Memory                                         │
│    └─> Conversation state, context persistence                 │
└─────────────────────────────────────────────────────────────────┘
                              ▼
PHASE 2: Core Workshops (50 min)
┌─────────────────────────────────────────────────────────────────┐
│ Workshop 1: Exam Generation (20 min)                           │
├─────────────────────────────────────────────────────────────────┤
│  BASIC:                                                         │
│  ┌────────────────────────────────────────────────────────────┐│
│  │ 1. Configure Chat Model                                    ││
│  │ 2. Create AI Service with Chat Memory (App Scoped)        ││
│  │ 3. Define System Prompt (JSON schema)                     ││
│  │ 4. Build User Request                                      ││
│  │ 5. Call AI                                                 ││
│  │ 6. Parse & Save JSON Response                             ││
│  │                                                            ││
│  │ Input:  Subject, Chapter, Difficulty                      ││
│  │ Output: 5-question exam (2 MCQ, 3 Subjective)            ││
│  │ Saved:  resources/exam_*.json                             ││
│  └────────────────────────────────────────────────────────────┘│
└─────────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│ Workshop 2: AI Grading (30 min)                                │
├─────────────────────────────────────────────────────────────────┤
│  BASIC:                                                         │
│  ┌────────────────────────────────────────────────────────────┐│
│  │ 1. Load Exam from Workshop 1                              ││
│  │ 2. Create AI Service (App Scoped)                         ││
│  │ 3. Build Comprehensive Grading Prompt                     ││
│  │    - All questions in ONE AI call                         ││
│  │    - Syllabus context                                     ││
│  │    - Type-specific rubrics                                ││
│  │ 4. Call AI for Grading                                    ││
│  │ 5. Parse Results & Calculate Score                        ││
│  │                                                            ││
│  │ Input:  Exam + Student Answers                            ││
│  │ Output: Grades + Feedback + Score                         ││
│  └────────────────────────────────────────────────────────────┘│
└─────────────────────────────────────────────────────────────────┘
                              ▼
PHASE 3: Advanced Features (20 min)
┌─────────────────────────────────────────────────────────────────┐
│ Example 4: Function Tools Concept                              │
├─────────────────────────────────────────────────────────────────┤
│  Learn: AI can call external functions                         │
│  Demo:  Student profile lookup, test history                   │
└─────────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│ Workshop 1 ADVANCED: PDF Generation (5 min)                    │
├─────────────────────────────────────────────────────────────────┤
│  ┌────────────────────────────────────────────────────────────┐│
│  │ 1. AI Service with Function Tools (pdfTool.cfc)          ││
│  │ 2. Natural language request                               ││
│  │ 3. AI decides which function to call                      ││
│  │ 4. PDF generated via tool execution                       ││
│  │                                                            ││
│  │ Tools Available:                                           ││
│  │  - generateFullExamPDF()                                  ││
│  │  - generateQuestionPaperPDF()                             ││
│  └────────────────────────────────────────────────────────────┘│
└─────────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│ Example 5: MCP Demo                                            │
├─────────────────────────────────────────────────────────────────┤
│  Learn: AI + MCP client/server protocol                        │
│  Demo:  Standalone MCP workflow                                │
└─────────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│ Workshop 2 ADVANCED: MCP Storage (5 min)                       │
├─────────────────────────────────────────────────────────────────┤
│  ┌────────────────────────────────────────────────────────────┐│
│  │ 1. AI Service with MCP Client                             ││
│  │ 2. Natural language storage request                       ││
│  │ 3. AI calls storeGradingResults via MCP                   ││
│  │ 4. MCP Server routes to tool                              ││
│  │ 5. Results saved to resources/result/                     ││
│  │                                                            ││
│  │ MCP Architecture:                                          ││
│  │  AI Service → MCP Client → HTTP → MCP Server → Tool      ││
│  └────────────────────────────────────────────────────────────┘│
└─────────────────────────────────────────────────────────────────┘
```

---

## Request Flow Diagram

### Workshop 1: Generate Exam

```
User (Browser)
    │
    │ 1. Click "Generate Exam"
    │    Subject: "Class 10 Physics"
    │    Chapter: "Light - Reflection"
    │    Difficulty: "Medium"
    ▼
app.js (AJAX Handler)
    │
    │ 2. POST to API
    ▼
workshop-1-generate-exam-solution.cfm
    │
    │ 3. Check Application Scope
    ├─> application.examGeneratorAiService exists? ─┐
    │                                                │
    │ NO                                          YES│
    │ 4a. Create Chat Model                          │
    │ 4b. Create AI Service with Memory              │
    │ 4c. Store in Application Scope                 │
    │                                                 │
    └─────────────────────────────────────────────┬─┘
    │                                             │
    │ 5. Build System Prompt                      │
    │    - Define JSON schema                     │
    │    - Set role (expert teacher)              │
    │    - Instruct: avoid duplicate questions    │
    │                                             │
    │ 6. Build User Request                       │
    │    - Curriculum content                     │
    │    - Question requirements                  │
    ▼                                             │
AI Service (Application Scoped)                  │
    │                                             │
    │ 7. Chat Memory Check                        │
    │    - Review previous questions              │
    │                                             │
    │ 8. Call OpenAI API                          │
    ▼                                             │
OpenAI (GPT-4)                                   │
    │                                             │
    │ 9. Generate JSON Response                   │
    │    {                                        │
    │      "questions": [...],                    │
    │      "totalPoints": 50                      │
    │    }                                        │
    ▼                                             │
workshop-1-generate-exam-solution.cfm            │
    │                                             │
    │ 10. Parse JSON                              │
    │ 11. Validate Structure                      │
    │ 12. Save to Files:                          │
    │     - resources/exam_20251127_123456.json   │
    │     - resources/questionspaper.json         │
    ▼                                             │
Response JSON                                    │
    │                                             │
    │ 13. Return to Client                        │
    ▼                                             │
app.js                                           │
    │                                             │
    │ 14. Display Results:                        │
    │     - Collapsible JSON view                 │
    │     - Formatted exam display                │
    ▼                                             │
User (Browser) sees generated exam               │
                                                  │
Memory persists in application.examGeneratorAiService
for subsequent requests
```

### Workshop 2: Grade Answers

```
User (Browser)
    │
    │ 1. Enter answers for each question
    │    Student Name: "John_Doe"
    ▼
app.js
    │
    │ 2. Collect all answers
    │ 3. POST to API
    ▼
workshop-2-grade-all-solution.cfm
    │
    │ 4. Load exam (questionspaper.json)
    │ 5. Parse student answers
    │
    │ 6. Check Application Scope
    ├─> application.gradeAllAiService exists? ─┐
    │                                           │
    │ NO                                     YES│
    │ 7a. Create Chat Model                     │
    │ 7b. Create AI Service                     │
    │ 7c. Store in Application Scope            │
    │                                            │
    └────────────────────────────────────────┬──┘
    │                                        │
    │ 8. Build Comprehensive Prompt          │
    │    - Syllabus context                  │
    │    - ALL questions + answers           │
    │    - Grading rubrics                   │
    │    - JSON response schema              │
    ▼                                        │
AI Service                                  │
    │                                        │
    │ 9. Single AI call for ALL questions    │
    ▼                                        │
OpenAI (GPT-4)                              │
    │                                        │
    │ 10. Evaluate all answers               │
    │     - Check correctness                │
    │     - Generate feedback                │
    │     - Assign points                    │
    ▼                                        │
workshop-2-grade-all-solution.cfm            │
    │                                        │
    │ 11. Parse grading results              │
    │ 12. Calculate final score              │
    │     earnedPoints / totalPoints          │
    │                                        │
    │ 13. Return JSON                         │
    ▼                                        │
app.js                                      │
    │                                        │
    │ 14. Display results:                   │
    │     - Individual question grades        │
    │     - Feedback for each                │
    │     - Final score                      │
    │     - Show MCP Storage button          │
    ▼                                        │
User sees grading results                   │
    │                                        │
    │ Optional: Click "Store via MCP"        │
    ▼                                        │
Workshop 4 Flow (MCP Storage)
```

### Workshop 3: PDF Generation with Function Tools

```
User (Browser)
    │
    │ 1. Natural language request:
    │    "Generate a question paper for students"
    ▼
app.js
    │
    │ 2. POST to API
    ▼
workshop-3-ai-generate-pdf-solution.cfm
    │
    │ 3. Check Application Scope
    ├─> application.pdfGeneratorAiService exists? ─┐
    │                                               │
    │ NO                                         YES│
    │ 4a. Create Chat Model                         │
    │ 4b. Create AI Service with Tools:             │
    │     TOOLS: [{ CFC: "tool.pdfTool" }]          │
    │ 4c. Store in Application Scope                │
    │                                                │
    └────────────────────────────────────────────┬──┘
    │                                            │
    │ 5. Set System Message                      │
    │    - Explain available tools               │
    │    - When to use each                      │
    │                                            │
    │ 6. Send user request                       │
    ▼                                            │
AI Service with Tools                          │
    │                                            │
    │ 7. AI analyzes request                     │
    │ 8. Decides to call tool:                   │
    │    generateQuestionPaperPDF(examFilename)  │
    ▼                                            │
tool/pdfTool.cfc                                │
    │                                            │
    │ 9. Load exam from resources/               │
    │ 10. Generate PDF                           │
    │ 11. Save to resources/pdf/                 │
    │ 12. Return file path                       │
    ▼                                            │
AI Service                                      │
    │                                            │
    │ 13. Receives tool result                   │
    │ 14. Formulates friendly response           │
    ▼                                            │
workshop-3-ai-generate-pdf-solution.cfm         │
    │                                            │
    │ 15. Return response + file info            │
    ▼                                            │
app.js                                          │
    │                                            │
    │ 16. Display success message                │
    │ 17. Provide download link                  │
    ▼                                            │
User downloads PDF
```

### Workshop 4: MCP Storage

```
User (Browser)
    │
    │ After grading complete
    │ 1. Click "Store via MCP"
    │    Request: "Store the grading results"
    ▼
app.js
    │
    │ 2. POST grading data + request
    ▼
workshop-4-store-results-mcp-solution.cfm
    │
    │ 3. Check Application Scope
    ├─> application.mcpStorageAiService exists? ─┐
    │                                             │
    │ NO                                       YES│
    │ 4a. Create Chat Model                       │
    │ 4b. Build MCP Client:                       │
    │     - HTTP Transport                        │
    │     - Capabilities (sampling, roots)        │
    │     - Connect to MCP Server                 │
    │ 4c. Create AI Service with MCP:             │
    │     TOOLS: [{ MCPCLIENT: mcpClient }]       │
    │ 4d. Store in Application Scope              │
    │                                              │
    └─────────────────────────────────────────┬───┘
    │                                         │
    │ 5. Set System Message                   │
    │    - Explain MCP tool                   │
    │    - Parameter order                    │
    │                                         │
    │ 6. Build request with data:             │
    │    - Student name                       │
    │    - Exam filename                      │
    │    - Grading results                    │
    │    - Final score                        │
    ▼                                         │
AI Service with MCP Client                  │
    │                                         │
    │ 7. AI decides to call MCP tool:         │
    │    storeGradingResults(...)             │
    ▼                                         │
MCP Client                                  │
    │                                         │
    │ 8. Send HTTP request to MCP Server      │
    ▼                                         │
mcp/resultStorageServer.cfm                 │
    │                                         │
    │ 9. Route tool request                   │
    ▼                                         │
mcp/resultStorageTool.cfc                   │
    │                                         │
    │ 10. storeGradingResults()               │
    │     - Create JSON file                  │
    │     - Save to resources/result/         │
    │     - Return success                    │
    ▼                                         │
MCP Server → MCP Client → AI Service        │
    │                                         │
    │ 11. AI formulates response              │
    ▼                                         │
workshop-4-store-results-mcp-solution.cfm   │
    │                                         │
    │ 12. Return success + AI message         │
    ▼                                         │
app.js                                      │
    │                                         │
    │ 13. Display confirmation                │
    ▼                                         │
User sees "Results stored successfully"
```

---

## Data Flow

```
┌────────────────────────────────────────────────────────────┐
│                      DATA FLOW                             │
└────────────────────────────────────────────────────────────┘

Workshop 1: Exam Generation
────────────────────────────
Input (UI):
  ├─ subject: "Class 10 Physics"
  ├─ chapter: "Light - Reflection and Refraction"
  └─ difficulty: "medium"
        │
        ▼
AI Processing:
  ├─ System Prompt: JSON schema + role
  ├─ User Request: curriculum content + requirements
  └─ Chat Memory: previous questions (if any)
        │
        ▼
Output (JSON):
  {
    "title": "Exam on Light...",
    "subject": "Class 10 Physics",
    "chapter": "Light - Reflection...",
    "totalPoints": 50,
    "questions": [
      { "number": 1, "type": "mcq", "points": 10, ... },
      { "number": 2, "type": "mcq", "points": 10, ... },
      { "number": 3, "type": "subjective", "points": 10, ... },
      { "number": 4, "type": "subjective", "points": 10, ... },
      { "number": 5, "type": "subjective", "points": 10, ... }
    ]
  }
        │
        ▼
Storage:
  ├─ resources/exam_20251127_123456.json (timestamped)
  └─ resources/questionspaper.json (latest)


Workshop 2: Grading
───────────────────
Input (UI):
  ├─ examData (from Workshop 1)
  ├─ studentName: "John_Doe"
  └─ answers: {
      "1": "a) The angle of incidence...",
      "2": "c) Virtual",
      ...
    }
        │
        ▼
AI Processing:
  ├─ Comprehensive prompt with ALL questions
  ├─ Type-specific rubrics
  └─ Syllabus context
        │
        ▼
Output (JSON):
  {
    "gradingResults": [
      {
        "questionNumber": 1,
        "studentAnswer": "a) The angle...",
        "isCorrect": true,
        "pointsEarned": 10,
        "feedback": "Correct! Well done."
      },
      ...
    ],
    "finalScore": "45/50 (90%)"
  }
        │
        ▼
Display:
  └─ Individual grades + feedback + final score


Workshop 3: PDF Generation
──────────────────────────
Input (UI):
  ├─ examFilename: "exam_20251127_123456.json"
  └─ request: "Generate a question paper for students"
        │
        ▼
AI Processing:
  ├─ Analyze natural language request
  └─ Decide which tool to call
        │
        ▼
Tool Execution:
  ├─ tool/pdfTool.cfc
  ├─ Load exam data
  ├─ Generate PDF with cfDocument
  └─ Save to resources/pdf/
        │
        ▼
Output:
  ├─ PDF file path
  └─ AI-generated confirmation message


Workshop 4: MCP Storage
───────────────────────
Input (UI):
  ├─ studentName: "John_Doe"
  ├─ examFilename: "exam_20251127_123456.json"
  ├─ gradingResults: {...}
  ├─ finalScore: "45/50 (90%)"
  └─ userRequest: "Store the grading results"
        │
        ▼
AI Processing:
  ├─ Analyze storage request
  └─ Decide to call MCP tool
        │
        ▼
MCP Flow:
  AI → MCP Client → HTTP → MCP Server → Tool
        │
        ▼
Tool Execution:
  ├─ mcp/resultStorageTool.cfc
  ├─ storeGradingResults()
  └─ Save JSON to resources/result/
        │
        ▼
Output:
  ├─ Success confirmation
  └─ AI-generated friendly message
```

---

## Technology Stack

```
┌────────────────────────────────────────────────────────────┐
│                    TECHNOLOGY STACK                        │
└────────────────────────────────────────────────────────────┘

Frontend
────────
├─ HTML5
├─ CSS3 (workshop.css - unified styling)
├─ JavaScript (ES6)
└─ jQuery 3.6.0 (AJAX, DOM manipulation)

Backend
───────
├─ ColdFusion (CFML)
│   ├─ Application.cfc (configuration)
│   ├─ CF Components (.cfc) for tools
│   └─ CF Pages (.cfm) for endpoints
│
├─ ColdFusion AI Module
│   ├─ getChatModel()
│   ├─ getAiService()
│   ├─ Function Tools support
│   └─ MCP Client/Server support

AI/ML
─────
├─ OpenAI API
│   ├─ GPT-4 (primary)
│   ├─ GPT-3.5-turbo (alternative)
│   ├─ JSON mode
│   └─ Function calling

Protocols
─────────
├─ HTTP/HTTPS (REST APIs)
├─ MCP (Model Context Protocol)
│   ├─ HTTP transport
│   ├─ Client/Server architecture
│   └─ Tool orchestration

Storage
───────
├─ File System
│   ├─ JSON files (exam data, results)
│   └─ PDF files (generated documents)

Architecture Patterns
────────────────────
├─ Layered Architecture (Presentation, API, Service, Storage)
├─ Singleton Pattern (Application-scoped AI services)
├─ Factory Pattern (AI service creation)
├─ Strategy Pattern (Different workshop implementations)
└─ Client-Server Pattern (MCP architecture)
```

---

## Deployment Architecture

```
┌────────────────────────────────────────────────────────────┐
│                  DEPLOYMENT ARCHITECTURE                   │
└────────────────────────────────────────────────────────────┘

Production Environment
──────────────────────

┌─────────────────────────────────────────────────────────┐
│ Web Server (ColdFusion Server)                          │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  ┌────────────────────────────────────────────────────┐ │
│  │ Application: /workshop/                            │ │
│  │                                                    │ │
│  │  Port: 8500                                        │ │
│  │  Context Root: /workshop                           │ │
│  │                                                    │ │
│  │  Configuration:                                    │ │
│  │  ├─ Application.cfc                                │ │
│  │  │   ├─ API Key (environment variable)            │ │
│  │  │   ├─ Default Model                             │ │
│  │  │   └─ Curriculum Content                        │ │
│  │  │                                                 │ │
│  │  └─ Application Scope Settings                    │ │
│  │      ├─ Timeout: 2 days                           │ │
│  │      ├─ Session Management: enabled               │ │
│  │      └─ AI Services: persistent                   │ │
│  └────────────────────────────────────────────────────┘ │
│                                                          │
│  ┌────────────────────────────────────────────────────┐ │
│  │ Resources                                          │ │
│  │                                                    │ │
│  │  File System:                                      │ │
│  │  ├─ /workshop/resources/ (read/write)             │ │
│  │  ├─ /workshop/resources/pdf/ (write)              │ │
│  │  └─ /workshop/resources/result/ (write)           │ │
│  │                                                    │ │
│  │  Permissions:                                      │ │
│  │  └─ CF user has read/write access                 │ │
│  └────────────────────────────────────────────────────┘ │
│                                                          │
└─────────────────────────────────────────────────────────┘
                        │
                        │ HTTPS
                        ▼
┌─────────────────────────────────────────────────────────┐
│ External Services                                        │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  ┌────────────────────────────────────────────────────┐ │
│  │ OpenAI API                                         │ │
│  │  Endpoint: api.openai.com                         │ │
│  │  Protocol: HTTPS/REST                             │ │
│  │  Auth: Bearer Token                               │ │
│  └────────────────────────────────────────────────────┘ │
│                                                          │
└─────────────────────────────────────────────────────────┘

Environment Variables (Production)
──────────────────────────────────
├─ OPENAI_API_KEY: sk-...
├─ DEFAULT_MODEL: gpt-4
├─ LOG_REQUESTS: false
└─ LOG_RESPONSES: false

Security Considerations
───────────────────────
├─ API Key stored in environment variables (not code)
├─ HTTPS for all external API calls
├─ Input validation on all form submissions
├─ Output encoding to prevent XSS
├─ File write operations restricted to /resources/
└─ No SQL injection risk (no database)
```

---

## Memory & Performance Architecture

```
┌────────────────────────────────────────────────────────────┐
│              MEMORY & PERFORMANCE MODEL                    │
└────────────────────────────────────────────────────────────┘

Application Scope (Persistent Across Requests)
───────────────────────────────────────────────

┌─────────────────────────────────────────────────────────┐
│ application.examGeneratorAiService                       │
├─────────────────────────────────────────────────────────┤
│  Created on: First request to Workshop 1                │
│  Lifespan: Until application restart                    │
│  Memory: ~5-10 MB                                        │
│  Contains:                                               │
│   ├─ Chat Model                                         │
│   ├─ Chat Memory (last 100 messages)                    │
│   └─ Configuration                                      │
│                                                          │
│  Benefits:                                               │
│   ├─ No need to recreate model on each request          │
│   ├─ Conversation history preserved                     │
│   └─ Questions from previous exams remembered           │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│ application.gradeAllAiService                            │
├─────────────────────────────────────────────────────────┤
│  Created on: First request to Workshop 2                │
│  Lifespan: Until application restart                    │
│  Memory: ~3-5 MB                                         │
│  Contains:                                               │
│   ├─ Chat Model                                         │
│   └─ Configuration (no memory needed)                   │
│                                                          │
│  Benefits:                                               │
│   └─ Faster grading (no model initialization)           │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│ application.pdfGeneratorAiService                        │
├─────────────────────────────────────────────────────────┤
│  Created on: First request to Workshop 3                │
│  Lifespan: Until application restart                    │
│  Memory: ~5-10 MB                                        │
│  Contains:                                               │
│   ├─ Chat Model                                         │
│   ├─ Function Tools (pdfTool.cfc)                       │
│   └─ Chat Memory                                        │
│                                                          │
│  Benefits:                                               │
│   ├─ Tool configuration cached                          │
│   └─ Faster PDF generation                              │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│ application.mcpStorageAiService                          │
├─────────────────────────────────────────────────────────┤
│  Created on: First request to Workshop 4                │
│  Lifespan: Until application restart                    │
│  Memory: ~10-15 MB (includes MCP client)                │
│  Contains:                                               │
│   ├─ Chat Model                                         │
│   ├─ MCP Client (expensive to create)                   │
│   ├─ MCP Transport (HTTP)                               │
│   └─ Chat Memory                                        │
│                                                          │
│  Benefits:                                               │
│   ├─ MCP client connection pooled                       │
│   ├─ No transport overhead on each request              │
│   └─ Much faster than creating client each time         │
└─────────────────────────────────────────────────────────┘

Performance Metrics
───────────────────

First Request (Cold Start):
├─ Workshop 1: ~2-3 seconds (model + service creation)
├─ Workshop 2: ~1-2 seconds (model creation)
├─ Workshop 3: ~2-3 seconds (model + tools)
└─ Workshop 4: ~3-5 seconds (model + MCP client)

Subsequent Requests (Warm):
├─ Workshop 1: ~500ms (service lookup only)
├─ Workshop 2: ~500ms (service lookup only)
├─ Workshop 3: ~500ms (service lookup only)
└─ Workshop 4: ~500ms (service lookup only)

AI API Call Times (varies by complexity):
├─ Exam Generation: 10-20 seconds
├─ Grading (5 questions): 15-25 seconds
├─ PDF Tool Decision: 2-5 seconds
└─ MCP Tool Decision: 2-5 seconds

Total Request Times:
├─ Generate Exam (first): 12-23 seconds
├─ Generate Exam (subsequent): 10-20 seconds
├─ Grade Exam (first): 16-27 seconds
└─ Grade Exam (subsequent): 15-25 seconds
```

---

## Security Architecture

```
┌────────────────────────────────────────────────────────────┐
│                   SECURITY MEASURES                        │
└────────────────────────────────────────────────────────────┘

1. API Key Security
   ├─ Stored in Application.cfc (not in code)
   ├─ Should use environment variables in production
   ├─ Never exposed to client-side
   └─ Never logged

2. Input Validation
   ├─ All form parameters validated
   ├─ Type checking (cfparam)
   ├─ String sanitization
   └─ File path validation (expandPath)

3. Output Encoding
   ├─ HTML: WorkshopApp.escapeHtml()
   ├─ JSON: serializeJSON() (automatic)
   └─ URL: EncodeForURL() where needed

4. File System Security
   ├─ Write operations restricted to /resources/
   ├─ No arbitrary file paths allowed
   ├─ Directory creation with error handling
   └─ File name sanitization (timestamps)

5. CORS Configuration
   ├─ Access-Control-Allow-Origin set appropriately
   └─ Limited to same-origin in production

6. Error Handling
   ├─ Try-catch blocks around all operations
   ├─ Generic error messages to users
   ├─ Detailed logging for developers
   └─ No stack traces exposed

7. Session Management
   ├─ No sensitive data in session
   ├─ Stateless API design
   └─ Application scope for shared services only

8. Third-Party API Security
   ├─ HTTPS for all OpenAI calls
   ├─ API key sent as Bearer token
   └─ No user data logged
```

---

## Scalability Considerations

```
┌────────────────────────────────────────────────────────────┐
│                    SCALABILITY MODEL                       │
└────────────────────────────────────────────────────────────┘

Current State (Single Server)
──────────────────────────────
├─ Application-scoped services (shared across sessions)
├─ File-based storage (not ideal for multi-server)
└─ Suitable for: 10-50 concurrent users

Scaling to Multiple Servers
────────────────────────────
1. Session State
   └─ Already stateless (no session dependencies)

2. AI Service Persistence
   ├─ Current: Application scope (server-specific)
   └─ Scale: Redis/Memcached for shared service cache

3. File Storage
   ├─ Current: Local file system
   └─ Scale: Shared storage (NFS, S3, database)

4. Load Balancing
   ├─ Sticky sessions: NOT required (stateless)
   └─ Round-robin: Works fine

5. Database Integration (Future)
   ├─ Replace JSON files with database
   ├─ Exam storage: Relational DB
   └─ Results storage: Time-series DB

Recommended Scaling Path:
─────────────────────────
Step 1: Add database for exam/result storage
Step 2: Add Redis for AI service caching
Step 3: Add multiple CF instances behind load balancer
Step 4: Consider containerization (Docker)
```

---

## Future Enhancements

```
┌────────────────────────────────────────────────────────────┐
│                  FUTURE ARCHITECTURE                       │
└────────────────────────────────────────────────────────────┘

Phase 1: Database Integration
──────────────────────────────
├─ Replace file storage with PostgreSQL/MySQL
├─ Exam table, Student table, Results table
└─ Better querying and reporting

Phase 2: RAG Implementation
───────────────────────────
├─ Vector database (Pinecone, Weaviate)
├─ Embed curriculum content
├─ Semantic search for exam generation
└─ Scale to 1000+ documents

Phase 3: Advanced Features
──────────────────────────
├─ Student performance analytics
├─ Adaptive difficulty adjustment
├─ Multi-language support
└─ Automated report generation

Phase 4: Microservices
──────────────────────
├─ Separate services for exam, grading, PDF, storage
├─ API Gateway
├─ Service mesh
└─ Independent scaling

Phase 5: Real-time Features
───────────────────────────
├─ WebSocket for live updates
├─ Collaborative exam creation
├─ Real-time grading feedback
└─ Live dashboards
```

---

## Conclusion

This workshop application demonstrates a **layered architecture** with clear separation of concerns:

- **Presentation Layer**: Clean HTML/CSS/JS interfaces
- **API Layer**: ColdFusion endpoints handling requests
- **Service Layer**: AI services with persistent state
- **Tools Layer**: Function tools and MCP integration
- **Storage Layer**: File-based persistence

Key architectural decisions:
1. **Application-scoped AI services** for performance
2. **Stateless API design** for scalability
3. **Progressive enhancement** (Basic → Advanced features)
4. **Tool-based extensibility** (Function Tools, MCP)

The architecture is designed for:
- **Education**: Clear, understandable code
- **Performance**: Cached services, minimal overhead
- **Extensibility**: Easy to add new workshops
- **Maintainability**: Consistent patterns throughout

