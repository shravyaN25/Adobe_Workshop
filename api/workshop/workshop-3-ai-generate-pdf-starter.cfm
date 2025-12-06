<cfscript>
/**
 * API Endpoint: AI-Powered PDF Generation (STARTER VERSION)
 * Workshop 3 Extension: Uses AI with function tools to generate PDFs based on natural language request
 * Returns: JSON response
 * 
 * TODO: Complete the TODOs below to enable AI-powered PDF generation
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Get parameters
    param name="form.examFilename" default="";
    param name="form.request" default="Generate a PDF with questions and answers";
    
    if (len(trim(form.examFilename)) == 0) {
        throw(message="Exam filename is required", type="validation");
    }
    
    // TODO 1: Create or reuse AI service with PDF generation tools
    // IMPORTANT: Use SESSION scope instead of APPLICATION scope for thread safety
    // Pattern: Check if session.pdfGeneratorAiService exists, if not create it
    // Hint: Configure with PROVIDER, APIKEY, MODELNAME, tools (workshop.tool.pdfTool), and CHATMEMORY
    // Refer to solution file for complete configuration
    
    // if (!structKeyExists(session, "pdfGeneratorAiService")) {
    //     // TODO: Configure chat model
    //     chatModelConfig = {
    //         // TODO: Add PROVIDER, APIKEY, MODELNAME, LOGREQUESTS, LOGRESPONSES
    //     };
    //     chatModel = getChatModel(chatModelConfig);
    //     
    //     // TODO: Configure AI service with TOOLS
    //     aiServiceConfig = {
    //         // TODO: Add CHATMODEL, TOOLS (with CFC: "workshop.tool.pdfTool"), CHATMEMORY
    //     };
    //     session.pdfGeneratorAiService = getAiService(aiServiceConfig);
    // }
    // aiService = session.pdfGeneratorAiService;
    
    // TODO 2: Define system prompt explaining available tools
    // Hint: Explain generateFullExamPDF and generateQuestionPaperPDF
    // Tell AI to call tools immediately without asking for more info
    systemPrompt = "
        YOUR SYSTEM PROMPT HERE
    ";
    
    // TODO 3: Build user request
    // Hint: Combine form.request with exam filename
    userRequest = "YOUR CODE HERE";
    
    // TODO 4: Call AI service
    // Hint: Set system message first, then call chat with user request
    // YOUR CODE HERE
    
    // TODO 6: Extract tool execution requests from response
    // Hint: Look for response.toolExecutionRequests array
    toolCalls = [];
    // YOUR CODE HERE
    
    // Return success response
    result = {
        "success": true,
        "message": "TODO: Get message from response",
        "toolCalls": toolCalls,
        "examFilename": form.examFilename,
        "userRequest": form.request
    };
    
    writeOutput(serializeJSON(result));
    
} catch (any e) {
    // Return error response
    result = {
        "success": false,
        "error": e.message,
        "detail": e.detail
    };
    
    writeOutput(serializeJSON(result));
}
</cfscript>



