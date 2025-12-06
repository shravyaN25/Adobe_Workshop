<cfscript>
/**
 * API Endpoint: AI-Powered PDF Generation
 * Uses AI with function tools to generate PDFs based on natural language request
 * Returns: JSON response
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Get parameters
    param name="form.examFilename" default="";
    param name="form.request" default="Generate a PDF with questions and answers"; // User's natural language request
    
    if (len(trim(form.examFilename)) == 0) {
        throw(message="Exam filename is required", type="validation");
    }
    
    // Create or reuse AI service with PDF generation tools
    // Use SESSION scope instead of APPLICATION scope for thread safety
    if (!structKeyExists(session, "pdfGeneratorAiService")) {
        // Configure AI chat model (only needed when creating new service)
        chatModelConfig = {
            PROVIDER : "openAi",
            APIKEY : application.apiKey,
            MODELNAME : application.defaultModel, 
            LOGREQUESTS : true,
            LOGRESPONSES : true
        };
        
        chatModel = getChatModel(chatModelConfig);
        
        // Configure AI Service with PDF generation TOOLS
        aiServiceConfig = {
            CHATMODEL : chatModel,
            TOOLS : [
                {
                    CFC : "workshop.tool.pdfTool"
                }
            ],
            CHATMEMORY : { 
                MAXMESSAGES : 100,
            }
        };
        
        session.pdfGeneratorAiService = getAiService(aiServiceConfig);
        writeLog(type="information", text="[ai-generate-pdf] Created new AI service with tools and chat memory in SESSION scope");
    }
    
    aiService = session.pdfGeneratorAiService;
    
    writeLog(type="information", text="[ai-generate-pdf.cfm] Using AI service with tools configuration");
    
    // Define system prompt explaining available tools
    systemPrompt = "
You are an intelligent PDF generation assistant with access to exam PDF generation tools.

The exam file '#form.examFilename#' is already loaded and ready. DO NOT ask for file details - just call the appropriate tool directly.

Available tools:
- generateFullExamPDF(examFilename): Generates a complete PDF with questions AND correct answers. Use this when user wants:
  * 'full exam PDF' / 'answer key' / 'PDF with answers' / 'teacher reference'

- generateQuestionPaperPDF(examFilename): Generates a PDF with questions ONLY (no answers, has answer spaces). Use this when user wants:
  * 'question paper' / 'student exam' / 'blank exam' / 'print for students'

CRITICAL INSTRUCTIONS:
1. DO NOT ask the user for more information
2. DO NOT request file contents or details
3. IMMEDIATELY call the appropriate tool with the filename: '#form.examFilename#'
4. The tool will handle all file reading and PDF generation automatically
5. After the tool executes, provide a brief friendly confirmation

Example: If user says 'Generate a question paper PDF for students', you should IMMEDIATELY call:
generateQuestionPaperPDF('#form.examFilename#')

Then respond: 'I've generated a question paper PDF for students. The PDF has been saved and is ready for printing.'
";
    
    // User's request for PDF generation - be very explicit
    userRequest = form.request & " Use the exam file: " & form.examFilename & ". Call the appropriate tool NOW with this exact filename.";
    
    writeLog(type="information", text="[ai-generate-pdf.cfm] User request: #userRequest#");
    
    // Call AI exactly like tooltestpdf.cfm does
    aiService.systemMessage(systemPrompt);
    response = aiService.chat(userRequest);
    
    writeLog(type="information", text="[ai-generate-pdf.cfm] AI response received, checking for tool execution");
    
    // Extract tool execution requests from response metadata (if tools were called)
    toolCalls = [];
    if (structKeyExists(response, "toolExecutionRequests") && isArray(response.toolExecutionRequests)) {
        for (call in response.toolExecutionRequests) {
            toolCalls.append({
                "name": structKeyExists(call, "name") ? call.name : "Unknown",
                "arguments": structKeyExists(call, "arguments") ? call.arguments : "{}",
                "id": structKeyExists(call, "id") ? call.id : ""
            });
        }
    }
    
    // Return success response
    result = {
        "success": true,
        "message": response.message,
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

