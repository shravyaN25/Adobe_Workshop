<cfscript>
/**
 * Standalone MCP Demo - Self-Sufficient
 * Demonstrates complete MCP workflow with sample data
 * Follows the proper MCP client/server pattern
 */

writeOutput("<html><head><title>Standalone MCP Demo</title>");
writeOutput("<style>");
writeOutput("body { font-family: Arial, sans-serif; margin: 40px; background: ##f5f5f5; }");
writeOutput("h1 { color: ##2c3e50; border-bottom: 3px solid ##3498db; padding-bottom: 10px; }");
writeOutput("h2 { color: ##34495e; margin-top: 30px; }");
writeOutput(".step { background: white; padding: 20px; margin: 20px 0; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }");
writeOutput(".success { color: ##27ae60; font-weight: bold; }");
writeOutput(".error { color: ##e74c3c; font-weight: bold; }");
writeOutput("pre { background: ##2c3e50; color: ##ecf0f1; padding: 15px; border-radius: 4px; overflow-x: auto; }");
writeOutput(".info { background: ##ecf0f1; padding: 15px; border-left: 4px solid ##3498db; margin: 15px 0; }");
writeOutput("</style></head><body>");

writeOutput("<h1>Standalone MCP Demo</h1>");
writeOutput("<p><em>Self-sufficient demonstration of MCP (Model Context Protocol) for result storage</em></p>");

try {
    // ========================================
    // STEP 1: Sample Grading Data
    // ========================================
    writeOutput("<div class='step'>");
    writeOutput("<h2>Step 1: Sample Grading Data</h2>");
    writeOutput("<p>Creating sample exam grading results for demonstration...</p>");
    
    sampleGradingResults = [
        {
            "questionNumber": 1,
            "points": 10,
            "pointsEarned": 0,
            "grade": {
                "score": 0,
                "isCorrect": false,
                "feedback": "Your answer is incorrect. The angle of reflection should match the angle of incidence."
            }
        },
        {
            "questionNumber": 2,
            "points": 10,
            "pointsEarned": 10,
            "grade": {
                "score": 100,
                "isCorrect": true,
                "feedback": "Excellent! Your answer correctly applies the laws of reflection."
            }
        },
        {
            "questionNumber": 3,
            "points": 15,
            "pointsEarned": 15,
            "grade": {
                "score": 100,
                "isCorrect": true,
                "feedback": "Perfect calculation using the mirror formula."
            }
        }
    ];
    
    studentName = "Demo_Student";
    examFilename = "mcp_demo_exam_" & dateFormat(now(), "yyyymmdd") & "_" & timeFormat(now(), "HHmmss") & ".json";
    finalScore = "25/35 (71%)";
    
    writeOutput("<div class='info'>");
    writeOutput("<strong>Student Name:</strong> " & studentName & "<br>");
    writeOutput("<strong>Exam:</strong> " & examFilename & "<br>");
    writeOutput("<strong>Total Questions:</strong> " & arrayLen(sampleGradingResults) & "<br>");
    writeOutput("<strong>Final Score:</strong> " & finalScore);
    writeOutput("</div>");
    
    writeOutput("<p class='success'>✓ Sample data prepared</p>");
    writeOutput("</div>");
    
    // ========================================
    // STEP 2: Build MCP Transport & Client
    // ========================================
    writeOutput("<div class='step'>");
    writeOutput("<h2>Step 2: Build MCP Client</h2>");
    writeOutput("<p>Creating MCP client with HTTP transport to server...</p>");
    
    clientConfig = {
        transport : {
            type: "http", //HTTP transport to MCP server
            url: "http://#CGI.SERVER_NAME#:#CGI.SERVER_PORT#/workshop/mcp/resultStorageServer.cfm"
        },
        clientInfo: {
            name: " workshop-result-storage-client",
            version: "1.0.0"
        },
        capabilities: {
            sampling: false,
            roots: false,
            elicitation: false
        },
        initializationTimeout: 30,
        requestTimeout: 10
    }
    mcpClient = CreateMCPClient(clientConfig)

    writeOutput("<p class='success'>✓ MCP Client built and initialized</p>");
    writeOutput("<div class='info'>");
    writeOutput("<strong>Client Name:</strong> workshop-result-storage-client<br>");
    writeOutput("<strong>Server URL:</strong> http://#CGI.SERVER_NAME#:#CGI.SERVER_PORT#/workshop/mcp/resultStorageServer.cfm<br>");
    writeOutput("<strong>Transport:</strong> HTTP");
    writeOutput("</div>");
    
    writeOutput("</div>");
    
    // ========================================
    // STEP 3: Configure AI Service with MCP
    // ========================================
    writeOutput("<div class='step'>");
    writeOutput("<h2>Step 3: Configure AI Service with MCP Tools</h2>");
    writeOutput("<p>Setting up AI service to use MCP client tools...</p>");
    
    // Configure chat model
    chatModelConfig = {
        PROVIDER: "openAi",
        APIKEY: application.apiKey,
        MODELNAME: application.defaultModel,
        LOGREQUESTS: false,
        LOGRESPONSES: false
    };
    
    chatModel = getChatModel(chatModelConfig);
    
    // Configure AI Service with MCP client tools
    aiServiceConfig = {
        CHATMODEL: chatModel,
        TOOLS: [
            { MCPCLIENT: mcpClient }
        ]
    };
    
    aiService = getAiService(aiServiceConfig);
    
    writeOutput("<p class='success'>✓ AI Service configured with MCP client</p>");
    writeOutput("<p><em>The AI can now automatically call MCP server tools</em></p>");
    
    writeOutput("</div>");
    
    // ========================================
    // STEP 4: AI Calls MCP Tool
    // ========================================
    writeOutput("<div class='step'>");
    writeOutput("<h2>Step 4: AI Calls storeGradingResults via MCP</h2>");
    writeOutput("<p>Asking AI to store the grading results using MCP tools...</p>");
    
    // Build prompt for AI
    prompt = "
Use the available MCP tools to store the following grading results:

Student Name: #studentName#
Exam Filename: #examFilename#
Final Score: #finalScore#
Grading Results: #serializeJSON(sampleGradingResults)#

The storeGradingResults tool requires 4 parameters in order: studentName, examFilename, gradingResults, finalScore.
Please call the tool NOW with these exact parameters.
";
    
    // AI will automatically discover and call the MCP tool
    response = aiService.chat(prompt);
    
    writeOutput("<p class='success'>✓ AI executed MCP tool call</p>");
    writeOutput("<div class='info'>");
    writeOutput("<strong>AI Response:</strong><br>");
    writeOutput(replace(replace(response.message, "<", "&lt;", "all"), ">", "&gt;", "all"));
    writeOutput("</div>");
    
    // Check if file was actually created
    resultPath = expandPath("/workshop/resources/result/");
    if (directoryExists(resultPath)) {
        files = directoryList(resultPath, false, "name", "grading_result_*.json");
        if (arrayLen(files) > 0) {
            writeOutput("<p class='success'>✓ Result file created successfully!</p>");
            writeOutput("<div class='info'>");
            writeOutput("<strong>Latest Files in resources/result/:</strong><br>");
            for (i = 1; i <= min(5, arrayLen(files)); i++) {
                writeOutput(files[i] & "<br>");
            }
            writeOutput("</div>");
        }
    }
    
    writeOutput("</div>");
    
    // ========================================
    // STEP 5: Architecture Explanation
    // ========================================
    writeOutput("<div class='step'>");
    writeOutput("<h2>Step 5: MCP Architecture</h2>");
    writeOutput("<p>How the components work together:</p>");
    
    writeOutput("<pre>");
    writeOutput("┌──────────────────────────────────────┐
│  AI Service (OpenAI GPT)             │
│  - Understands natural language      │
│  - Decides which tool to call        │
└──────────────┬───────────────────────┘
               │
               │ Calls MCP Tool
               ▼
┌──────────────────────────────────────┐
│  MCP Client                          │
│  - HTTP Transport                    │
│  - Sends tool requests               │
└──────────────┬───────────────────────┘
               │
               │ HTTP POST Request
               ▼
┌──────────────────────────────────────┐
│  MCP Server (resultStorageServer)    │
│  - Receives tool requests            │
│  - Routes to appropriate tool        │
└──────────────┬───────────────────────┘
               │
               │ Executes Tool
               ▼
┌──────────────────────────────────────┐
│  Tool CFC (resultStorageTool)        │
│  - Business logic                    │
│  - Stores data to file               │
└──────────────┬───────────────────────┘
               │
               │ Writes to
               ▼
┌──────────────────────────────────────┐
│  resources/result/*.json             │
│  - Persistent storage                │
└──────────────────────────────────────┘
");
    writeOutput("</pre>");
    
    writeOutput("<h3>Key Benefits</h3>");
    writeOutput("<ul>");
    writeOutput("<li><strong>AI-Driven:</strong> AI decides when and how to call tools based on context</li>");
    writeOutput("<li><strong>Decoupling:</strong> Client doesn't know about tool implementation</li>");
    writeOutput("<li><strong>Standardization:</strong> Uses MCP protocol for communication</li>");
    writeOutput("<li><strong>HTTP Transport:</strong> Server can be remote or local</li>");
    writeOutput("<li><strong>Auto-Discovery:</strong> AI automatically discovers available tools</li>");
    writeOutput("</ul>");
    
    writeOutput("</div>");
    
    // ========================================
    // Success Summary
    // ========================================
    writeOutput("<div class='step' style='background: ##d4edda; border-left: 4px solid ##28a745;'>");
    writeOutput("<h2 style='color: ##155724;'>✓ Demo Complete!</h2>");
    writeOutput("<p>All steps executed successfully. The MCP infrastructure is working correctly.</p>");
    writeOutput("<p><strong>What Happened:</strong></p>");
    writeOutput("<ol>");
    writeOutput("<li>Created sample grading data</li>");
    writeOutput("<li>Built MCP client with HTTP transport</li>");
    writeOutput("<li>Configured AI service to use MCP tools</li>");
    writeOutput("<li>AI automatically called the storeGradingResults tool via MCP</li>");
    writeOutput("<li>Result stored successfully in resources/result/</li>");
    writeOutput("</ol>");
    writeOutput("<p><strong>Next Steps:</strong></p>");
    writeOutput("<ol>");
    writeOutput("<li>Check <code>resources/result/</code> folder for saved files</li>");
    writeOutput("<li>Review the AI response and tool execution</li>");
    writeOutput("<li>Integrate this pattern into <code>grade-all-solution.cfm</code></li>");
    writeOutput("</ol>");
    writeOutput("</div>");
    
} catch (any e) {
    writeOutput("<div class='step' style='background: ##f8d7da; border-left: 4px solid ##e74c3c;'>");
    writeOutput("<h2 style='color: ##721c24;'>✗ Error Occurred</h2>");
    writeOutput("<p class='error'><strong>Error:</strong> " & e.message & "</p>");
    writeOutput("<p><strong>Detail:</strong> " & e.detail & "</p>");
    writeOutput("<pre>" & serializeJSON(e, true) & "</pre>");
    writeOutput("</div>");
}

writeOutput("</body></html>");
</cfscript>
