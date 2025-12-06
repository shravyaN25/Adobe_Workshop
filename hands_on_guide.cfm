<cfscript>
// Extract subject name from application.defaultSubject (e.g., "Class 10 Physics" -> "Physics")
subjectParts = listToArray(application.defaultSubject, " ");
subjectName = subjectParts[arrayLen(subjectParts)]; // Gets last word (e.g., "Physics")
</cfscript>
<!DOCTYPE html>
<html>
<head>
    <title>Hands-On Workshop Guide</title>
    <link rel="stylesheet" href="workshop.css">
</head>
<body>
    <div class="container">
        <h1>Hands-On Workshop Guide</h1>
        <p>AI-Powered Exam Generation & Grading for Schools</p>

        <div class="note">
            <h3>Workshop Format</h3>
            <p>This is a <strong>hands-on, code-along workshop</strong>. You'll write code step-by-step with the instructor.</p>
            <ul>
                <li>Open the <strong>starter</strong> files on your machine</li>
                <li>Follow along as instructor explains each TODO</li>
                <li>Write code in the placeholders marked with <code>???</code></li>
                <li>Test your code after each section</li>
                <li>Reference <strong>solution</strong> files if you get stuck</li>
            </ul>
        </div>

        <h2>Workshop Files Structure</h2>

        <table>
            <tr>
                <th>File Type</th>
                <th>Purpose</th>
                <th>Usage</th>
            </tr>
            <tr>
                <td><strong>*_starter.cfm</strong></td>
                <td>Your working file with TODOs</td>
                <td>Code along in these files</td>
            </tr>
            <tr>
                <td><strong>*_solution.cfm</strong></td>
                <td>Complete working example</td>
                <td>Reference if stuck; instructor shows these</td>
            </tr>
        </table>

        <h2>Workshop Roadmap</h2>

        <div style="background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 25px; border-left: 4px solid #5a67d8;">
            <h3 style="margin-top: 0; color: #2d3748;">Complete Workshop Flow (2 Hours)</h3>
            <div style="font-family: 'Courier New', monospace; font-size: 13px; line-height: 1.8; color: #4a5568;">
                <strong>Foundation (25 min):</strong><br>
                Example 1-3: LLM Basics → AI Service → Chat Memory<br>
                <br>
                <strong>Core Workshops (50 min):</strong><br>
                <span style="background: #e6f3ff; padding: 2px 6px; border-radius: 3px;">Workshop 1 Basic:</span> Exam Generation (20 min)<br>
                <span style="background: #e6f3ff; padding: 2px 6px; border-radius: 3px;">Workshop 2 Basic:</span> AI Grading (30 min)<br>
                <br>
                <strong>Advanced Features (20 min):</strong><br>
                Example 4: Function Tools → <span style="background: #e8f5e9; padding: 2px 6px; border-radius: 3px;">Workshop 1 Advanced:</span> PDF Generation<br>
                Example 5: MCP Demo → <span style="background: #e8f5e9; padding: 2px 6px; border-radius: 3px;">Workshop 2 Advanced:</span> MCP Storage<br>
                <br>
                <strong>Wrap (15 min):</strong> Best practices & Q&A
            </div>
        </div>

        <h3 style="margin-top: 30px;">Core Workshops</h3>

        <div class="card">
            <h3>Workshop 1 Basic: Exam Generation (20 min)</h3>
            <p><strong>What you'll build:</strong> Generate a 5-question <cfoutput>#subjectName#</cfoutput> exam from curriculum content using structured AI prompts</p>
            <p><strong>Key concepts:</strong></p>
            <ul>
                <li>Configuring AI chat models (getChatModel, getAiService)</li>
                <li>Writing effective system prompts for structured output</li>
                <li>Getting valid JSON from LLMs (avoiding markdown)</li>
                <li>Parsing and saving AI responses</li>
            </ul>
            <p><strong>Starter file:</strong> <code>api/workshop/workshop-1-generate-exam-starter.cfm</code></p>
            <p><strong>UI:</strong> <a href="ui/exam-generator.html">ui/exam-generator.html</a></p>
            <p>
                <a href="api/workshop/workshop-1-generate-exam-starter.cfm" class="btn">View Starter File</a>
                <a href="api/workshop/workshop-1-generate-exam-solution.cfm" target="_blank" class="btn">View Solution</a>
            </p>
        </div>

        <div class="card">
            <h3>Workshop 2 Basic: AI Grading (30 min)</h3>
            <p><strong>What you'll build:</strong> Automatically grade student answers with detailed feedback using ONE AI call</p>
            <p><strong>Key concepts:</strong></p>
            <ul>
                <li>Bulk grading strategy (all questions in one AI call)</li>
                <li>Building comprehensive grading prompts with context</li>
                <li>Using AI as an objective evaluator</li>
                <li>Parsing JSON arrays and calculating scores</li>
            </ul>
            <p><strong>Starter file:</strong> <code>api/workshop/workshop-2-grade-all-starter.cfm</code></p>
            <p><strong>UI:</strong> <a href="ui/exam-grader.html">ui/exam-grader.html</a></p>
            <p>
                <a href="api/workshop/workshop-2-grade-all-starter.cfm" class="btn">View Starter File</a>
                <a href="api/workshop/workshop-2-grade-all-solution.cfm" target="_blank" class="btn">View Solution</a>
            </p>
        </div>

        <h3 style="margin-top: 30px;">Advanced Workshops</h3>

        <div class="note">
            <p><strong>Bridge Strategy:</strong> Learn the concept through examples, then apply in short workshops</p>
        </div>

        <div class="card">
            <h3>Workshop 1 Advanced: AI-Powered PDF Generation (5-10 min)</h3>
            <p><strong>What you'll build:</strong> Let AI decide which PDF to generate based on natural language request</p>
            <p><strong>Prerequisites:</strong> Complete Example 4 (Function Tools concept)</p>
            <p><strong>Key concepts:</strong></p>
            <ul>
                <li>Configuring AI service with function tools</li>
                <li>Writing system prompts that explain available tools</li>
                <li>AI-orchestrated tool selection and execution</li>
                <li>Extracting tool execution requests from AI responses</li>
            </ul>
            <p><strong>Starter file:</strong> <code>api/workshop/workshop-3-ai-generate-pdf-starter.cfm</code></p>
            <p><strong>UI:</strong> <a href="ui/pdf-generator.html">ui/pdf-generator.html</a></p>
            <p>
                <a href="api/workshop/workshop-3-ai-generate-pdf-starter.cfm" class="btn">View Starter File</a>
                <a href="api/workshop/workshop-3-ai-generate-pdf-solution.cfm" target="_blank" class="btn">View Solution</a>
            </p>
        </div>

        <div class="card">
            <h3>Workshop 2 Advanced: Store Results via MCP (5-10 min)</h3>
            <p><strong>What you'll build:</strong> Store grading results using AI with MCP (Model Context Protocol) tools</p>
            <p><strong>Prerequisites:</strong> Complete Example 5 (MCP Demo)</p>
            <p><strong>Key concepts:</strong></p>
            <ul>
                <li>Building MCP transport, capabilities, and client</li>
                <li>Configuring AI service with MCP tools</li>
                <li>AI-orchestrated MCP tool calling</li>
                <li>Understanding MCP client/server protocol</li>
            </ul>
            <p><strong>Starter file:</strong> <code>api/workshop/workshop-4-store-results-mcp-starter.cfm</code></p>
            <p><strong>UI:</strong> Integrated in exam-grader.html</p>
            <p>
                <a href="api/workshop/workshop-4-store-results-mcp-starter.cfm" class="btn">View Starter File</a>
                <a href="api/workshop/workshop-4-store-results-mcp-solution.cfm" target="_blank" class="btn">View Solution</a>
            </p>
        </div>

        <div class="note">
            <h3>Optional: RAG Integration (Self-Study)</h3>
            <p>Beyond the 2-hour session scope. Available for advanced learners:</p>
            <ul>
                <li>Retrieval-Augmented Generation (RAG) concepts</li>
                <li>Vector databases and semantic search</li>
                <li>Scaling content sources beyond hardcoded strings</li>
                <li>Building context-aware exam generation systems</li>
            </ul>
            <p style="margin-top: 10px;">
                <a href="ui/rag-demo.html" class="btn">View RAG Demo</a>
            </p>
        </div>

        <h2>Quick Reference - Key Functions</h2>

        <div class="card">
            <h3>Core AI Functions (Workshops 1 & 2 Basic)</h3>
            
            <p><strong>1. Get Chat Model</strong></p>
            <pre style="background: #f0f0f0; padding: 8px; border-radius: 3px; font-size: 13px;">chatModel = getChatModel({
    PROVIDER: "openAi",
    APIKEY: application.apiKey,
    MODELNAME: application.defaultModel
});</pre>
            
            <p><strong>2. Get AI Service</strong></p>
            <pre style="background: #f0f0f0; padding: 8px; border-radius: 3px; font-size: 13px;">aiService = getAiService({
    CHATMODEL: chatModel
});</pre>
            
            <p><strong>3. Chat with System & User Messages</strong></p>
            <pre style="background: #f0f0f0; padding: 8px; border-radius: 3px; font-size: 13px;">chatRequest = {
    SYSTEMMESSAGE: "You are...",
    USERMESSAGE: { MESSAGE: "User request..." }
};
response = aiService.chat(chatRequest);</pre>
            
            <p><strong>4. Parse JSON Response</strong></p>
            <pre style="background: #f0f0f0; padding: 8px; border-radius: 3px; font-size: 13px;">data = deserializeJSON(preserveSingleQuotes(response.message));</pre>
            <p style="font-size: 13px; color: #666; margin-top: -8px;"><em>Note: preserveSingleQuotes prevents ## evaluation in JSON strings</em></p>
        </div>

        <div class="card">
            <h3>Advanced: Function Tools (Workshop 1 Advanced)</h3>
            
            <p><strong>AI Service with Tools</strong></p>
            <pre style="background: #f0f0f0; padding: 8px; border-radius: 3px; font-size: 13px;">aiService = getAiService({
    CHATMODEL: chatModel,
    TOOLS: ["workshop.tool.pdfTool"],
    CHATMEMORY: { MAXMESSAGES: 100 }
});</pre>
            
            <p><strong>Extract Tool Calls</strong></p>
            <pre style="background: #f0f0f0; padding: 8px; border-radius: 3px; font-size: 13px;">if (structKeyExists(response, "toolExecutionRequests")) {
    for (toolReq in response.toolExecutionRequests) {
        // toolReq.id, toolReq.name, toolReq.arguments
    }
}</pre>
        </div>

        <div class="card">
            <h3>Advanced: MCP Integration (Workshop 2 Advanced)</h3>
            
            <p><strong>Build MCP Transport</strong></p>
            <pre style="background: #f0f0f0; padding: 8px; border-radius: 3px; font-size: 13px;">transport = McpTransportBuilder('http')
    .url('http://localhost:8500/workshop/mcp/server.cfm')
    .build();</pre>
            
            <p><strong>Build MCP Client</strong></p>
            <pre style="background: #f0f0f0; padding: 8px; border-radius: 3px; font-size: 13px;">capabilities = McpClientCapabilitiesBuilder()
    .sampling().roots().build();

mcpClient = mcpClientBuilder(transport)
    .name("ClientName")
    .version("1.0.0")
    .capabilities(capabilities)
    .requestTimeout(30000)
    .initializationTimeout(10000)
    .build();</pre>
            
            <p><strong>AI Service with MCP Tools</strong></p>
            <pre style="background: #f0f0f0; padding: 8px; border-radius: 3px; font-size: 13px;">aiService = getAiService({
    CHATMODEL: chatModel,
    TOOLS: [{ MCPCLIENT: mcpClient }],
    CHATMEMORY: { MAXMESSAGES: 100 }
});</pre>
        </div>

        <h2>Quick Copy-Paste Reference</h2>

        <div class="card" style="background: #e8f5e9; border-left: 4px solid #4caf50;">
            <h3 style="margin-top: 0; color: #2e7d32;">Need Code Snippets?</h3>
            <p>All workshop code snippets are available for easy copy-paste during hands-on exercises:</p>
            <p style="margin-top: 15px;">
                <a href="curriculum_content.cfm" target="_blank" class="btn" style="background: #4caf50; border-color: #388e3c;">
                    Open Curriculum Content Page
                </a>
            </p>
            <p style="font-size: 14px; color: #555; margin-top: 10px;">
                <strong>Includes snippets for:</strong>
            </p>
            <ul style="font-size: 14px; color: #555;">
                <li>Workshop 1 Basic: Chat model config, AI service setup, system prompts, JSON parsing</li>
                <li>Workshop 2 Basic: Grading config, bulk grading prompts, result parsing</li>
                <li>Workshop 1 Advanced: PDF tool configuration, system prompts</li>
                <li>Workshop 2 Advanced: MCP transport, client, capabilities, AI service setup</li>
            </ul>
        </div>

        <h2>Tips for Success</h2>

        <div class="tip">
            <h3>During the Workshop</h3>
            <ul>
                <li><strong>Don't rush:</strong> Focus on understanding, not speed</li>
                <li><strong>Ask questions:</strong> If something is unclear, ask immediately</li>
                <li><strong>Test frequently:</strong> Run your code after each TODO section</li>
                <li><strong>Use solutions wisely:</strong> Try first, then peek if stuck</li>
                <li><strong>Take notes:</strong> Document your learnings as you go</li>
            </ul>
        </div>

        <div class="tip">
            <h3>Common Mistakes to Avoid</h3>
            <ul>
                <li><strong>Workshop 1:</strong> Forgetting to wrap dynamic values in <code>##</code> in strings (e.g., #form.subject#)</li>
                <li><strong>Workshop 1:</strong> Missing preserveSingleQuotes() when parsing JSON (causes ## evaluation errors)</li>
                <li><strong>Workshop 1:</strong> Not using SYSTEMMESSAGE in chatRequest (system prompt gets lost)</li>
                <li><strong>Workshop 2:</strong> Making N AI calls instead of ONE bulk call (slow and expensive)</li>
                <li><strong>Workshop 2:</strong> Not building syllabus context from metadata</li>
                <li><strong>Workshop 1 Advanced:</strong> Not adding TOOLS array to aiServiceConfig</li>
                <li><strong>Workshop 2 Advanced:</strong> Wrong parameter order in MCP tool calls (must match server signature)</li>
                <li><strong>All:</strong> Missing try/catch blocks (errors crash the entire response)</li>
            </ul>
        </div>

        <h2>Testing Your Code</h2>

        <div class="card">
            <h3>After Each TODO Section:</h3>
            <ol>
                <li>Save your file (Ctrl+S)</li>
                <li>Refresh your browser</li>
                <li>Check for any errors in output</li>
                <li>Verify the section checkpoint message appears</li>
                <li>If errors: Review your code, check spelling, compare with solution</li>
            </ol>
        </div>

        <h2>Troubleshooting</h2>

        <table>
            <tr>
                <th>Issue</th>
                <th>Likely Cause</th>
                <th>Solution</th>
            </tr>
            <tr>
                <td>Variable undefined error</td>
                <td>Variable name spelled wrong or not created</td>
                <td>Check variable name matches TODO instructions exactly</td>
            </tr>
            <tr>
                <td>JSON parse error: "Invalid JSON"</td>
                <td>AI returned markdown or invalid JSON</td>
                <td>Check system prompt has "CRITICAL: Return ONLY valid JSON" instruction</td>
            </tr>
            <tr>
                <td>JSON parse error with ##</td>
                <td>Missing preserveSingleQuotes()</td>
                <td>Use deserializeJSON(preserveSingleQuotes(response.message))</td>
            </tr>
            <tr>
                <td>API key error / 401 Unauthorized</td>
                <td>Invalid or missing API key</td>
                <td>Verify application.apiKey is set correctly in Application.cfc</td>
            </tr>
            <tr>
                <td>System prompt not working</td>
                <td>Not using SYSTEMMESSAGE in chatRequest</td>
                <td>Use chatRequest = { SYSTEMMESSAGE: "...", USERMESSAGE: {...} }</td>
            </tr>
            <tr>
                <td>Grading too slow (Workshop 2)</td>
                <td>Making N separate AI calls</td>
                <td>Follow TODO 4-5: Build ONE prompt with ALL questions</td>
            </tr>
            <tr>
                <td>Tool not found (Advanced)</td>
                <td>TOOLS not configured in aiServiceConfig</td>
                <td>Add TOOLS: ["workshop.tool.pdfTool"] or TOOLS: [{MCPCLIENT: mcpClient}]</td>
            </tr>
            <tr>
                <td>MCP connection error</td>
                <td>Server not running or wrong URL</td>
                <td>Verify MCP server URL is http://localhost:8500/workshop/mcp/...</td>
            </tr>
            <tr>
                <td>File not found when saving</td>
                <td>resources/ directory doesn't exist</td>
                <td>Create workshop/resources/ folder if it doesn't exist</td>
            </tr>
        </table>

        <h2>After the Workshop</h2>

        <div class="card">
            <h3>Take Home Materials</h3>
            <ul>
                <li>All starter and solution files (<code>api/workshop/workshop-*-starter.cfm</code> and <code>api/workshop/workshop-*-solution.cfm</code>)</li>
                <li>Complete working UI (<code>ui/*.html</code>)</li>
                <li>Curriculum content page for code snippets (<code>curriculum_content.cfm</code>)</li>
                <li>Facilitator guide with detailed explanations (<code>docs/facilitator_guide.cfm</code>)</li>
                <li>MCP standalone demo (<code>mcp/standaloneDemo.cfm</code>)</li>
                <li>RAG demo for self-study (<code>ui/rag-demo.html</code>)</li>
            </ul>

            <h3>Next Steps</h3>
            <ul>
                <li><strong>Adapt to other subjects:</strong> Try Math, Chemistry, History, or any educational content</li>
                <li><strong>Add question types:</strong> True/False, Fill-in-blanks, Diagram labeling</li>
                <li><strong>Enhance grading:</strong> Add partial credit logic, step-by-step marking</li>
                <li><strong>Build workflows:</strong> Combine exam generation → grading → PDF → storage in one flow</li>
                <li><strong>Explore RAG:</strong> Complete the optional RAG workshop for advanced content retrieval</li>
                <li><strong>Production readiness:</strong> Add error handling, validation, authentication, audit logging</li>
                <li><strong>Scale up:</strong> Batch process multiple students, generate exam variants, analytics dashboard</li>
            </ul>

            <h3>Resources & Documentation</h3>
            <ul>
                <li><a href="index.html">Workshop Home</a> - Complete overview and navigation</li>
                <li><a href="curriculum_content.cfm">Curriculum Content</a> - Copy-paste code snippets</li>
                <li><a href="docs/facilitator_guide.cfm">Facilitator Guide</a> - Detailed explanations</li>
                <li><a href="docs/FACILITATOR_CHEATSHEET.md">Facilitator Cheatsheet</a> - Quick reference</li>
                <li><a href="README.md">README</a> - Complete package documentation</li>
            </ul>
        </div>

        <div style="text-align: center; margin-top: 40px;">
            <a href="index.html" class="btn">Back to Workshop Home</a>
        </div>

        <div style="text-align: center; margin-top: 40px; color: #999;">
            <p>Hands-On Workshop Guide | Beyond Manual Grading: AI-Powered Exam Generation & Grading</p>
        </div>
    </div>
</body>
</html>









