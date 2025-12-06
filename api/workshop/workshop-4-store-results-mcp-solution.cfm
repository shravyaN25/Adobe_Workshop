<cfscript>
/**
 * Store Grading Results via MCP - SOLUTION VERSION
 * Complete implementation demonstrating AI calling MCP tools based on natural language request
 * 
 * This is the working solution for the MCP storage exercise.
 * Compare this with workshop-4-store-results-mcp-starter.cfm to see the completed TODOs.
 */

// Set response headers
cfheader(name="Content-Type", value="application/json; charset=UTF-8");
cfheader(name="Access-Control-Allow-Origin", value="*");

try {
    // Get request parameters
    param name="form.userRequest" default="";
    param name="form.gradingResults" default="";
    param name="form.finalScore" default="";
    param name="form.examFilename" default="";
    param name="form.studentName" default="anonymous";
    
    userRequest = trim(form.userRequest);
    gradingResults = trim(form.gradingResults);
    finalScore = trim(form.finalScore);
    examFilename = trim(form.examFilename);
    studentName = trim(form.studentName);
    
    if (userRequest == "") {
        writeOutput(serializeJSON({
            success: false,
            message: "User request is required"
        }));
        abort;
    }
    
    if (gradingResults == "") {
        writeOutput(serializeJSON({
            success: false,
            message: "Grading results are required"
        }));
        abort;
    }
    
    // Create or reuse AI service with MCP tools
    // Store in application scope for better performance
    if (!structKeyExists(application, "mcpStorageAiService")) {
        // Configure chat model (only needed when creating new service)
        chatModelConfig = {
            PROVIDER: "openAi",
            APIKEY: application.apiKey,
            MODELNAME: application.defaultModel,
            LOGREQUESTS: true,
            LOGRESPONSES: true
        };
        
        chatModel = getChatModel(chatModelConfig);
        
        // Create MCP client for result storage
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
        
        writeLog(type="information", text="[store-results-mcp-solution] MCP client initialized");
        
        // Create AI service with MCP tools
        application.mcpStorageAiService = getAiService({
            CHATMODEL: chatModel,
            TOOLS: [
                { MCPCLIENT: mcpClient }
            ], 
            CHATMEMORY : {
                MAXMESSAGES : 100,
            }
        });
        
        writeLog(type="information", text="[store-results-mcp-solution] Created new AI service with MCP tools and chat memory");
    }
    
    aiService = application.mcpStorageAiService;
    
    writeLog(type="information", text="[store-results-mcp-solution] Using AI service with MCP tools");
    
    // Set system message with comprehensive instructions
    systemPrompt = "
You are an intelligent result storage assistant with access to MCP tools.

The grading data that needs to be stored has been provided by the user.

Available MCP tools:
- storeGradingResults(studentName, examFilename, gradingResults, finalScore): Stores grading results to a JSON file in resources/result/ folder

CRITICAL INSTRUCTIONS:
1. DO NOT ask the user for more information
2. The user will provide student name, exam filename, grading results, and final score in their request
3. IMMEDIATELY call the storeGradingResults tool with the exact data provided in the CORRECT ORDER
4. The tool will handle all file operations automatically
5. After the tool executes, provide a brief friendly confirmation

Example: When user says 'Store the grading results' with data provided, you should IMMEDIATELY call:
storeGradingResults(studentName, examFilename, gradingResults, finalScore)

Then respond: 'I have successfully stored the grading results for [student name]. The results are now saved in the resources/result/ folder.'
";
    
    aiService.systemMessage(systemPrompt);
    
    // Build user request with all the data
    userRequestWithData = "#userRequest#

Student Name: #studentName#
Exam Filename: #examFilename#
Final Score: #finalScore#
Grading Results: #gradingResults#

Please call the storeGradingResults tool NOW with this exact data in the correct order: studentName, examFilename, gradingResults, finalScore.
";
    
    writeLog(type="information", text="[store-results-mcp-solution] Sending request to AI");
    
    // AI will automatically call the MCP tool
    response = aiService.chat(userRequestWithData);
    
    writeLog(type="information", text="[store-results-mcp-solution] AI response received: #response.message#");
    
    // Extract tool calls if any
    toolCalls = [];
    if (structKeyExists(response, "toolExecutionRequests") && arrayLen(response.toolExecutionRequests) > 0) {
        for (toolReq in response.toolExecutionRequests) {
            arrayAppend(toolCalls, {
                id: toolReq.id,
                name: toolReq.name,
                arguments: toolReq.arguments
            });
        }
    }
    
    // Return success response
    writeOutput(serializeJSON({
        success: true,
        message: "MCP tool executed successfully. Results stored in resources/result/ folder.",
        aiMessage: response.message,
        toolCalls: toolCalls,
        examFilename: examFilename
    }));
    
} catch (any e) {
    writeLog(type="error", text="[store-results-mcp-solution] Error: #e.message# - #e.detail#");
    writeOutput(serializeJSON({
        success: false,
        message: "Failed to store results via MCP: #e.message#",
        error: e.detail
    }));
}
</cfscript>

