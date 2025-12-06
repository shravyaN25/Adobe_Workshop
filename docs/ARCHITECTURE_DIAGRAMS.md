# Workshop Architecture - Visual Diagrams

This document contains Mermaid diagrams that can be rendered as images. Copy the code blocks into any Mermaid renderer (GitHub, Mermaid Live Editor, VS Code extensions, etc.).

---

## 1. System Architecture Overview

```mermaid
graph TB
    subgraph "Presentation Layer"
        A[index.html<br/>Landing Page]
        B[exam-generator.html<br/>Workshop 1]
        C[exam-grader.html<br/>Workshop 2]
        D[tools-demo.html<br/>Workshop 3]
        E[app.js<br/>AJAX Handler]
        F[workshop.css<br/>Styling]
    end
    
    subgraph "API Layer - ColdFusion"
        G[Application.cfc<br/>Config & Setup]
        H[workshop-1-generate-exam]
        I[workshop-2-grade-all]
        J[workshop-3-tools]
        K[workshop-3-ai-generate-pdf]
        L[workshop-4-store-results-mcp]
    end
    
    subgraph "AI Service Layer"
        M[application.examGeneratorAiService<br/>Chat Memory Enabled]
        N[application.gradeAllAiService<br/>Stateless Grading]
        O[application.pdfGeneratorAiService<br/>With Function Tools]
        P[application.mcpStorageAiService<br/>With MCP Client]
    end
    
    subgraph "Tools & Extensions"
        Q[tool/pdfTool.cfc<br/>PDF Generation]
        R[tool/studentTool.cfc<br/>Student Data]
        S[MCP Client<br/>HTTP Transport]
        T[MCP Server<br/>resultStorageServer]
        U[mcp/resultStorageTool.cfc<br/>Storage Handler]
    end
    
    subgraph "Storage Layer"
        V[resources/exam_*.json<br/>Generated Exams]
        W[resources/questionspaper.json<br/>Latest Exam]
        X[resources/result/*.json<br/>Grading Results]
        Y[resources/pdf/*.pdf<br/>Generated PDFs]
    end
    
    subgraph "External Services"
        Z[OpenAI API<br/>GPT-4 / GPT-3.5-turbo]
    end
    
    B --> E
    C --> E
    D --> E
    E --> H
    E --> I
    E --> J
    E --> K
    E --> L
    
    H --> M
    I --> N
    J --> O
    K --> O
    L --> P
    
    M --> Z
    N --> Z
    O --> Z
    O --> Q
    O --> R
    P --> Z
    P --> S
    
    S --> T
    T --> U
    
    H --> V
    H --> W
    U --> X
    Q --> Y
    
    G -.-> H
    G -.-> I
    G -.-> J
    G -.-> K
    G -.-> L
    
    style M fill:#e3f2fd
    style N fill:#e3f2fd
    style O fill:#e3f2fd
    style P fill:#e3f2fd
    style Z fill:#fff3e0
    style G fill:#f0f4c3
```

---

## 2. Workshop 1: Exam Generation Flow

```mermaid
sequenceDiagram
    actor User
    participant UI as exam-generator.html
    participant JS as app.js
    participant API as workshop-1-generate-exam
    participant App as Application Scope
    participant AI as AI Service
    participant OpenAI as OpenAI API
    participant FS as File System
    
    User->>UI: Enter subject, chapter, difficulty
    User->>UI: Click "Generate Exam"
    UI->>JS: generateExam(true)
    JS->>API: POST /api/workshop/workshop-1-generate-exam-starter.cfm
    
    API->>App: Check application.examGeneratorAiService
    
    alt First Request
        API->>API: Create ChatModel
        API->>API: Create AI Service with Chat Memory
        API->>App: Store as application.examGeneratorAiService
    else Subsequent Request
        App->>API: Return existing service
    end
    
    API->>API: Build System Prompt (JSON schema)
    API->>API: Build User Request (curriculum + requirements)
    API->>AI: chat({ SYSTEMMESSAGE, USERMESSAGE })
    
    AI->>AI: Check Chat Memory (previous questions)
    AI->>OpenAI: Generate exam with unique questions
    OpenAI->>AI: Return JSON response
    
    AI->>API: Response with exam JSON
    API->>API: Parse & Validate JSON
    API->>FS: Save exam_20251127_123456.json
    API->>FS: Save questionspaper.json
    
    API->>JS: Return success + exam data
    JS->>UI: Display formatted exam
    UI->>User: Show exam with collapsible JSON
    
    Note over AI: Chat Memory persists in<br/>application.examGeneratorAiService<br/>for next request
```

---

## 3. Workshop 2: AI Grading Flow

```mermaid
sequenceDiagram
    actor User
    participant UI as exam-grader.html
    participant JS as app.js
    participant API as workshop-2-grade-all
    participant App as Application Scope
    participant AI as AI Service
    participant OpenAI as OpenAI API
    
    User->>UI: Load exam (from Workshop 1)
    UI->>UI: Display all questions
    User->>UI: Enter answers for each question
    User->>UI: Enter student name
    User->>UI: Click "Grade All Answers"
    
    UI->>JS: gradeAllAnswers(true)
    JS->>JS: Collect all answers from form
    JS->>API: POST exam + answers + metadata
    
    API->>API: Validate inputs
    API->>API: Parse exam & answers JSON
    
    API->>App: Check application.gradeAllAiService
    
    alt First Request
        API->>API: Create ChatModel
        API->>API: Create AI Service
        API->>App: Store as application.gradeAllAiService
    else Subsequent Request
        App->>API: Return existing service
    end
    
    API->>API: Build comprehensive grading prompt
    Note over API: ALL questions + answers<br/>in ONE prompt<br/>Type-specific rubrics
    
    API->>AI: chat(gradingPrompt)
    AI->>OpenAI: Grade all 5 questions at once
    OpenAI->>AI: Return JSON array with grades
    
    AI->>API: Grading results
    API->>API: Parse results
    API->>API: Calculate final score
    
    API->>JS: Return grades + feedback + score
    JS->>UI: Display individual results
    UI->>User: Show grades, feedback, final score
    UI->>User: Show "Store via MCP" button
```

---

## 4. Workshop 3: PDF Generation with Function Tools

```mermaid
sequenceDiagram
    actor User
    participant UI as exam-generator.html
    participant JS as app.js
    participant API as workshop-3-ai-generate-pdf
    participant App as Application Scope
    participant AI as AI Service with Tools
    participant Tool as tool/pdfTool.cfc
    participant OpenAI as OpenAI API
    participant FS as File System
    
    User->>UI: Natural language request
    Note over User: "Generate a question paper<br/>for students"
    
    UI->>JS: aiGeneratePDF(true)
    JS->>API: POST request + examFilename
    
    API->>App: Check application.pdfGeneratorAiService
    
    alt First Request
        API->>API: Create ChatModel
        API->>API: Create AI Service with Tools
        Note over API: TOOLS: [{ CFC: "tool.pdfTool" }]
        API->>App: Store in application scope
    else Subsequent Request
        App->>API: Return existing service with tools
    end
    
    API->>API: Set system message
    Note over API: Explain available tools:<br/>- generateFullExamPDF()<br/>- generateQuestionPaperPDF()
    
    API->>AI: chat(userRequest)
    
    AI->>AI: Analyze request
    Note over AI: User wants question paper<br/>Decision: Call generateQuestionPaperPDF()
    
    AI->>Tool: toolExecutionRequest
    Note over AI,Tool: generateQuestionPaperPDF(examFilename)
    
    Tool->>FS: Load exam JSON
    Tool->>Tool: Generate PDF with cfDocument
    Tool->>FS: Save to resources/pdf/
    Tool->>AI: Return file path
    
    AI->>OpenAI: (Optional) Formulate response
    AI->>API: Tool result + friendly message
    
    API->>JS: Success + PDF filename
    JS->>UI: Display confirmation + download link
    UI->>User: Show PDF ready for download
```

---

## 5. Workshop 4: MCP Storage Flow

```mermaid
sequenceDiagram
    actor User
    participant UI as exam-grader.html
    participant JS as app.js
    participant API as workshop-4-store-results-mcp
    participant App as Application Scope
    participant AI as AI Service with MCP
    participant MCP_C as MCP Client
    participant MCP_S as MCP Server
    participant Tool as resultStorageTool.cfc
    participant FS as File System
    
    Note over User: Grading complete from Workshop 2
    
    User->>UI: Enter storage request
    Note over User: "Store the grading results"
    
    User->>UI: Click "Store via MCP"
    UI->>JS: storeMcpResults(true)
    JS->>API: POST request + grading data
    
    API->>App: Check application.mcpStorageAiService
    
    alt First Request
        API->>API: Create ChatModel
        API->>API: Build MCP Transport (HTTP)
        API->>API: Build MCP Client with capabilities
        API->>API: Create AI Service with MCP Client
        Note over API: TOOLS: [{ MCPCLIENT: mcpClient }]
        API->>App: Store in application scope
    else Subsequent Request
        App->>API: Return existing service with MCP
    end
    
    API->>API: Set system message
    Note over API: Explain MCP tool:<br/>storeGradingResults(studentName,<br/>examFilename, gradingResults, finalScore)
    
    API->>AI: chat(userRequest + data)
    
    AI->>AI: Analyze request
    Note over AI: User wants to store results<br/>Decision: Call storeGradingResults()
    
    AI->>MCP_C: MCP tool execution request
    MCP_C->>MCP_S: HTTP POST with tool call
    Note over MCP_C,MCP_S: JSON-RPC 2.0 Protocol
    
    MCP_S->>MCP_S: Route to tool handler
    MCP_S->>Tool: storeGradingResults(params)
    
    Tool->>Tool: Build result JSON
    Tool->>FS: Save to resources/result/
    Tool->>MCP_S: Return success
    
    MCP_S->>MCP_C: MCP response
    MCP_C->>AI: Tool result
    
    AI->>AI: Formulate friendly confirmation
    AI->>API: Response + tool execution details
    
    API->>JS: Success + AI message + tool calls
    JS->>UI: Display confirmation
    UI->>User: "Results stored successfully!"
```

---

## 6. Application Lifecycle

```mermaid
stateDiagram-v2
    [*] --> ApplicationStart
    
    ApplicationStart --> LoadConfiguration
    LoadConfiguration --> ApplicationReady
    
    state ApplicationReady {
        [*] --> Idle
        
        Idle --> Workshop1Request: User generates exam
        Workshop1Request --> CheckExamService: Check app scope
        
        state CheckExamService <<choice>>
        CheckExamService --> CreateExamService: Not exists
        CheckExamService --> ReuseExamService: Exists
        
        CreateExamService --> StoreExamService: Store in app scope
        StoreExamService --> ExamGeneration
        ReuseExamService --> ExamGeneration
        
        ExamGeneration --> Idle: Return exam
        
        Idle --> Workshop2Request: User grades exam
        Workshop2Request --> CheckGradeService: Check app scope
        
        state CheckGradeService <<choice>>
        CheckGradeService --> CreateGradeService: Not exists
        CheckGradeService --> ReuseGradeService: Exists
        
        CreateGradeService --> StoreGradeService: Store in app scope
        StoreGradeService --> Grading
        ReuseGradeService --> Grading
        
        Grading --> Idle: Return grades
        
        Idle --> Workshop3Request: User generates PDF
        Workshop3Request --> CheckPDFService: Check app scope
        
        state CheckPDFService <<choice>>
        CheckPDFService --> CreatePDFService: Not exists
        CheckPDFService --> ReusePDFService: Exists
        
        CreatePDFService --> StorePDFService: Store in app scope
        StorePDFService --> PDFGeneration
        ReusePDFService --> PDFGeneration
        
        PDFGeneration --> Idle: Return PDF
        
        Idle --> Workshop4Request: User stores results
        Workshop4Request --> CheckMCPService: Check app scope
        
        state CheckMCPService <<choice>>
        CheckMCPService --> CreateMCPService: Not exists
        CheckMCPService --> ReuseMCPService: Exists
        
        CreateMCPService --> StoreMCPService: Store in app scope
        StoreMCPService --> MCPStorage
        ReuseMCPService --> MCPStorage
        
        MCPStorage --> Idle: Return confirmation
    }
    
    ApplicationReady --> ApplicationTimeout: 2 days idle
    ApplicationTimeout --> [*]
    
    note right of ApplicationReady
        AI Services persist in
        application scope until
        timeout or restart
    end note
```

---

## 7. Data Flow Diagram

```mermaid
graph LR
    subgraph "Input Sources"
        A1[User Form Input]
        A2[Application Config]
        A3[Curriculum Content]
    end
    
    subgraph "Processing"
        B1[Workshop 1<br/>Generate Exam]
        B2[Workshop 2<br/>Grade Answers]
        B3[Workshop 3<br/>PDF Tools]
        B4[Workshop 4<br/>MCP Storage]
    end
    
    subgraph "AI Services"
        C1[Exam Generator<br/>with Memory]
        C2[Grader<br/>Stateless]
        C3[PDF Generator<br/>with Tools]
        C4[MCP Storage<br/>with MCP Client]
    end
    
    subgraph "External"
        D1[OpenAI API]
    end
    
    subgraph "Storage"
        E1[Exam Files<br/>JSON]
        E2[Result Files<br/>JSON]
        E3[PDF Files]
    end
    
    A1 --> B1
    A2 --> B1
    A3 --> B1
    
    B1 --> C1
    C1 --> D1
    D1 --> C1
    C1 --> E1
    E1 --> B2
    
    A1 --> B2
    B2 --> C2
    C2 --> D1
    D1 --> C2
    C2 --> B3
    C2 --> B4
    
    B3 --> C3
    C3 --> D1
    D1 --> C3
    C3 --> E3
    
    B4 --> C4
    C4 --> D1
    C4 --> E2
    
    style C1 fill:#bbdefb
    style C2 fill:#bbdefb
    style C3 fill:#bbdefb
    style C4 fill:#bbdefb
    style D1 fill:#ffe0b2
```

---

## 8. Workshop Progression

```mermaid
graph TD
    Start([Start Workshop]) --> Phase1[Phase 1: LLM Basics<br/>25 min]
    
    Phase1 --> Ex1[Example 1: Simple Model<br/>Stateless AI calls]
    Ex1 --> Ex2[Example 2: AI Service<br/>System messages]
    Ex2 --> Ex3[Example 3: Chat Memory<br/>Conversation state]
    
    Ex3 --> W1B[Workshop 1 BASIC<br/>Exam Generation<br/>20 min]
    
    W1B --> Concept1{Learn:<br/>Structured prompting<br/>JSON output<br/>Chat memory}
    Concept1 --> Output1[Output:<br/>5-question exam saved]
    
    Output1 --> W2B[Workshop 2 BASIC<br/>AI Grading<br/>30 min]
    
    W2B --> Concept2{Learn:<br/>Bulk grading<br/>Type-specific rubrics<br/>Fair evaluation}
    Concept2 --> Output2[Output:<br/>Grades + Feedback + Score]
    
    Output2 --> Ex4[Example 4: Function Tools<br/>AI calling functions]
    
    Ex4 --> W1A[Workshop 1 ADVANCED<br/>PDF Generation<br/>5 min]
    
    W1A --> Concept3{Learn:<br/>Function tools<br/>Natural language to action}
    Concept3 --> Output3[Output:<br/>PDF files generated]
    
    Output3 --> Ex5[Example 5: MCP Demo<br/>Client/Server protocol]
    
    Ex5 --> W2A[Workshop 2 ADVANCED<br/>MCP Storage<br/>5 min]
    
    W2A --> Concept4{Learn:<br/>MCP architecture<br/>Tool orchestration}
    Concept4 --> Output4[Output:<br/>Results stored via MCP]
    
    Output4 --> Complete([Workshop Complete])
    
    style W1B fill:#e3f2fd
    style W2B fill:#e3f2fd
    style W1A fill:#c8e6c9
    style W2A fill:#c8e6c9
    style Ex1 fill:#fff9c4
    style Ex2 fill:#fff9c4
    style Ex3 fill:#fff9c4
    style Ex4 fill:#fff9c4
    style Ex5 fill:#fff9c4
```

---

## 9. AI Service Persistence Model

```mermaid
graph TB
    subgraph "Request Lifecycle"
        R1[Request 1<br/>Generate Exam]
        R2[Request 2<br/>Generate Another Exam]
        R3[Request 3<br/>Generate Third Exam]
    end
    
    subgraph "Application Scope (Persistent)"
        AS[application.examGeneratorAiService]
        
        subgraph "AI Service Components"
            CM[Chat Model<br/>OpenAI Connection]
            MEM[Chat Memory<br/>Last 100 Messages]
            CFG[Configuration<br/>API Key, Model]
        end
    end
    
    R1 --> Check1{Service<br/>Exists?}
    Check1 -->|No| Create[Create New Service<br/>~3 seconds]
    Check1 -->|Yes| Use1[Reuse Service<br/>~500ms]
    Create --> AS
    Use1 --> AS
    
    AS --> CM
    AS --> MEM
    AS --> CFG
    
    MEM --> AI1[AI Call 1<br/>Memory: Empty]
    AI1 --> Store1[Store in Memory:<br/>Q1, Q2, Q3, Q4, Q5]
    
    R2 --> Check2{Service<br/>Exists?}
    Check2 -->|Yes| Use2[Reuse Service<br/>~500ms]
    Use2 --> AS
    
    Store1 --> AI2[AI Call 2<br/>Memory: 5 questions]
    AI2 --> Store2[Store in Memory:<br/>Q6, Q7, Q8, Q9, Q10]
    
    R3 --> Check3{Service<br/>Exists?}
    Check3 -->|Yes| Use3[Reuse Service<br/>~500ms]
    Use3 --> AS
    
    Store2 --> AI3[AI Call 3<br/>Memory: 10 questions]
    AI3 --> Store3[Store in Memory:<br/>Q11, Q12, Q13, Q14, Q15]
    
    style AS fill:#e1f5fe
    style MEM fill:#fff9c4
    style Create fill:#ffcdd2
    style Use1 fill:#c8e6c9
    style Use2 fill:#c8e6c9
    style Use3 fill:#c8e6c9
```

---

## 10. MCP Architecture (Workshop 4)

```mermaid
graph TB
    subgraph "Client Side - Workshop 4 API"
        A[workshop-4-store-results-mcp]
        B[AI Service]
        C[MCP Client]
        D[HTTP Transport]
    end
    
    subgraph "MCP Protocol Layer"
        E[JSON-RPC 2.0<br/>Request/Response]
    end
    
    subgraph "Server Side - MCP Server"
        F[resultStorageServer.cfm]
        G[Tool Registry]
        H[Request Router]
    end
    
    subgraph "Tool Implementation"
        I[resultStorageTool.cfc]
        J[storeGradingResults method]
    end
    
    subgraph "Storage"
        K[resources/result/<br/>grading_result_*.json]
    end
    
    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    
    F --> G
    G --> H
    H --> I
    
    I --> J
    J --> K
    
    K --> J
    J --> H
    H --> F
    F --> E
    E --> D
    D --> C
    C --> B
    B --> A
    
    Note over A,K: Complete round trip<br/>AI decides → MCP protocol → Tool execution → Result
    
    style B fill:#e3f2fd
    style C fill:#fff9c4
    style E fill:#ffe0b2
    style F fill:#fff9c4
    style I fill:#c8e6c9
```

---

## 11. Component Interaction Matrix

```mermaid
graph LR
    subgraph "Workshop 1"
        W1[Exam Generation]
        W1 --> AI1[AI Service<br/>+ Memory]
        AI1 --> OpenAI1[OpenAI]
        AI1 --> Store1[JSON Storage]
    end
    
    subgraph "Workshop 2"
        W2[Grading]
        W2 --> AI2[AI Service]
        AI2 --> OpenAI2[OpenAI]
        W2 --> Load1[Load Exam]
        Store1 --> Load1
    end
    
    subgraph "Workshop 3"
        W3[PDF Generation]
        W3 --> AI3[AI Service<br/>+ Tools]
        AI3 --> OpenAI3[OpenAI]
        AI3 --> Tool1[pdfTool.cfc]
        Tool1 --> StorePDF[PDF Storage]
        W3 --> Load2[Load Exam]
        Store1 --> Load2
    end
    
    subgraph "Workshop 4"
        W4[MCP Storage]
        W4 --> AI4[AI Service<br/>+ MCP Client]
        AI4 --> OpenAI4[OpenAI]
        AI4 --> MCP[MCP Server]
        MCP --> Tool2[resultStorageTool]
        Tool2 --> StoreResult[Result Storage]
        W4 --> Input[Grading Data]
        W2 --> Input
    end
    
    style W1 fill:#e3f2fd
    style W2 fill:#e3f2fd
    style W3 fill:#c8e6c9
    style W4 fill:#c8e6c9
```

---

## 12. File System Structure

```mermaid
graph TD
    Root[workshop/] --> UI[ui/]
    Root --> API[api/]
    Root --> CSS[css/]
    Root --> Resources[resources/]
    Root --> Docs[docs/]
    Root --> Examples[examples/]
    Root --> Tools[tool/]
    Root --> MCP[mcp/]
    
    UI --> HTML1[exam-generator.html]
    UI --> HTML2[exam-grader.html]
    UI --> HTML3[tools-demo.html]
    UI --> JS[js/app.js]
    
    API --> Workshop[workshop/]
    API --> Utils[Utility Files]
    
    Workshop --> W1[workshop-1-*]
    Workshop --> W2[workshop-2-*]
    Workshop --> W3A[workshop-3-tools-*]
    Workshop --> W3B[workshop-3-ai-generate-pdf-*]
    Workshop --> W4[workshop-4-*]
    
    Utils --> Config[config.cfm]
    Utils --> ListExams[list-exams.cfm]
    Utils --> GetExam[get-exam-by-filename.cfm]
    
    CSS --> WorkshopCSS[workshop.css]
    
    Resources --> Exams[exam_*.json]
    Resources --> Latest[questionspaper.json]
    Resources --> PDFDir[pdf/]
    Resources --> ResultDir[result/]
    
    PDFDir --> PDFs[*.pdf files]
    ResultDir --> Results[grading_result_*.json]
    
    Tools --> PDFTool[pdfTool.cfc]
    Tools --> StudentTool[studentTool.cfc]
    
    MCP --> MCPServer[resultStorageServer.cfm]
    MCP --> MCPTool[resultStorageTool.cfc]
    
    style Workshop fill:#e3f2fd
    style Resources fill:#c8e6c9
    style Tools fill:#fff9c4
    style MCP fill:#ffe0b2
```

---

## How to Render These Diagrams

### Option 1: GitHub
Simply view this file on GitHub - Mermaid diagrams render automatically.

### Option 2: Mermaid Live Editor
1. Go to https://mermaid.live/
2. Copy any diagram code block
3. Paste into the editor
4. Export as PNG/SVG

### Option 3: VS Code
1. Install "Markdown Preview Mermaid Support" extension
2. Open this file
3. Use Markdown preview (Ctrl+Shift+V)

### Option 4: Command Line
```bash
npm install -g @mermaid-js/mermaid-cli
mmdc -i ARCHITECTURE_DIAGRAMS.md -o architecture.png
```

### Option 5: Draw.io/Diagrams.net
1. Go to https://app.diagrams.net/
2. File → Import from → Text (Mermaid)
3. Paste diagram code
4. Export as PNG/PDF

---

## Quick Reference

| Diagram | Purpose | Complexity |
|---------|---------|------------|
| System Architecture | Overall system structure | High |
| Workshop 1 Flow | Exam generation sequence | Medium |
| Workshop 2 Flow | Grading sequence | Medium |
| Workshop 3 Flow | PDF with function tools | High |
| Workshop 4 Flow | MCP storage protocol | High |
| Application Lifecycle | State management | Medium |
| Data Flow | Data movement | Medium |
| Workshop Progression | Learning path | Low |
| Service Persistence | Memory model | Medium |
| MCP Architecture | Protocol details | High |
| Component Matrix | Dependencies | Medium |
| File Structure | Organization | Low |

