<cfscript>
/**
 * Store Grading Results via MCP - STARTER VERSION
 * Workshop 4: Complete the TODOs to use MCP tools with AI
 * 
 * This exercise demonstrates how AI can call external tools via MCP protocol.
 * Compare this with workshop-4-store-results-mcp-solution.cfm to see the completed implementation.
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
    
    // TODO 1: Create or reuse AI service with MCP tools
    // IMPORTANT: Store in application scope for better performance
    // Pattern: Check if application.mcpStorageAiService exists, if not create it
    // Refer to solution file for complete MCP configuration
    
    // if (!structKeyExists(application, "mcpStorageAiService")) {
    //     // TODO: Configure chat model
    //     chatModelConfig = {
    //         // TODO: Add PROVIDER, APIKEY, MODELNAME, LOGREQUESTS, LOGRESPONSES
    //     };
    //     
    //     chatModel = getChatModel(chatModelConfig);
    //     
    //     clientConfig = {
    //        //MCP Transport config
    //        transport : {
    //            type: "http", //HTTP transport to MCP server
    //            url: "http://#CGI.SERVER_NAME#:#CGI.SERVER_PORT#/workshop/mcp/resultStorageServer.cfm"
    //        },
    //        //Client info config
    //        clientInfo: {
    //            name: " workshop-result-storage-client",
    //            version: "1.0.0"
    //        },
    //        // capabilities config
    //        capabilities: {
    //            sampling: false,
    //            roots: false,
    //           elicitation: false
    //        },
    //        initializationTimeout: 30,
    //        requestTimeout: 10
    //    }
    
    //     // Step 4: Build MCP Client
    //     mcpClient = CreateMCPClient(clientConfig)
    //     
    //     // TODO: Create AI service with MCP tools and chat memory
    //     application.mcpStorageAiService = getAiService({
    //         // TODO: Add CHATMODEL, TOOLS (with MCPCLIENT), CHATMEMORY
    //     });
    // }
    // 
    // aiService = application.mcpStorageAiService;
    
    // TODO 2: Set system message with comprehensive instructions
    // IMPORTANT: Tell the AI about available MCP tools and how to use them
    // The AI needs to know:
    // - What tools are available (storeGradingResults)
    // - What parameters the tool needs (studentName, examFilename, gradingResults, finalScore)
    // - That it should call the tool immediately without asking for more info
    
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
    
    // TODO 3: Set system message on AI service
    // Hint: Use aiService.systemMessage(systemPrompt)
    
    // aiService.systemMessage(systemPrompt);
    
    // TODO 4: Build user request with all the data
    // Include: userRequest, studentName, examFilename, finalScore, gradingResults
    // Explicitly instruct AI to call the tool NOW
    
    userRequestWithData = "#userRequest#

Student Name: #studentName#
Exam Filename: #examFilename#
Final Score: #finalScore#
Grading Results: #gradingResults#

Please call the storeGradingResults tool NOW with this exact data in the correct order: studentName, examFilename, gradingResults, finalScore.
";
    
    // writeLog(type="information", text="[store-results-mcp-starter] Sending request to AI");
    
    // TODO 5: Call AI service - it will automatically call the MCP tool
    // Hint: Use aiService.chat(userRequestWithData)
    
    // response = aiService.chat(userRequestWithData);
    // 
    // writeLog(type="information", text="[store-results-mcp-starter] AI response received: #response.message#");
    
    // TODO 6: Extract tool calls from response (optional, for debugging)
    // The response may contain toolExecutionRequests array
    
    toolCalls = [];
    // if (structKeyExists(response, "toolExecutionRequests") && arrayLen(response.toolExecutionRequests) > 0) {
    //     for (toolReq in response.toolExecutionRequests) {
    //         arrayAppend(toolCalls, {
    //             id: toolReq.id,
    //             name: toolReq.name,
    //             arguments: toolReq.arguments
    //         });
    //     }
    // }
    
    // Return success response
    writeOutput(serializeJSON({
        success: true,
        message: "MCP tool executed successfully. Results stored in resources/result/ folder.",
        aiMessage: "",  // TODO: Replace with response.message
        toolCalls: toolCalls,
        examFilename: examFilename
    }));
    
} catch (any e) {
    writeLog(type="error", text="[store-results-mcp-starter] Error: #e.message# - #e.detail#");
    writeOutput(serializeJSON({
        success: false,
        message: "Failed to store results via MCP: #e.message#",
        error: e.detail
    }));
}
</cfscript>
