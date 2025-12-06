<cfscript>
/**
 * API Endpoint: Function Tools Demo (Starter Version)
 * Workshop 3: Complete the TODOs to use function tools with AI
 * Returns: JSON response
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Extract subject name from application.defaultSubject (e.g., "Class 10 Physics" -> "Physics")
    subjectParts = listToArray(application.defaultSubject, " ");
    subjectName = subjectParts[arrayLen(subjectParts)];
    
    // Get form parameters
    param name="form.studentId" default="STU001";
    param name="form.request" default="Generate a #subjectName# exam for this student";
    
    // TODO 1: Configure AI chat model
    // Hint: Same as previous workshops
    
    chatModelConfig = {
        // TODO: Add your configuration here
    };
    
    // chatModel = getChatModel(chatModelConfig);
    
    // TODO 2: Configure AI Service with TOOLS
    // Hint: Add TOOLS parameter with CFC and METHODS
    // The studentTool.cfc and pdfTool.cfc are in the tool/ directory
    // You can add multiple tool CFCs for different functionalities
    
    aiServiceConfig = {
        // CHATMODEL : chatModel,
        // TOOLS : [
        //     {
        //         CFC : "workshop.tool.studentTool"
        //     },
        //     {
        //         CFC : "workshop.tool.pdfTool"
        //     }
        // ]
    };
    
    // aiService = getAiService(aiServiceConfig);
    
    // TODO 3: Define system prompt
    // Hint: Explain to AI what tools are available and how to use them
    
    systemPrompt = "
You are a smart educational system with access to student data.

Available tools:
- getStudentProfile(studentId): Returns student's grade, learning level, and performance
- getTestHistory(studentId): Returns past test scores and weak/strong areas

Use these tools to personalize the exam based on the student's actual data.
Generate a 3-question #subjectName# exam focusing on areas they need practice.

Return JSON format:
{
  ""examTitle"": ""Personalized Exam for [Student Name]"",
  ""personalizationNotes"": ""Why these questions were chosen based on student data"",
  ""questions"": [
    {
      ""number"": 1,
      ""question"": ""question text"",
      ""type"": ""mcq or numerical or subjective"",
      ""points"": 10
    }
  ]
}
";
    
    // Build user request
    userRequest = "#form.request# (Student ID: #form.studentId#)";
    
    // TODO 4: Call AI with both system and user messages
    // Hint: Create chatRequest with SYSTEMMESSAGE and USERMESSAGE
    // This ensures system message is not forgotten
    
    // chatRequest = {
    //     SYSTEMMESSAGE : systemPrompt,
    //     USERMESSAGE : { MESSAGE : userRequest }
    // };
    // response = aiService.chat(chatRequest);
    
    // TODO 5: Parse response
    // Hint: Extract the generated exam and tool calls information
    
    // examData = deserializeJSON(preserveSingleQuotes(response.message));
    
    // Prepare result with tool call information
    result = {
        "success": true,
        "data": {
            "response": "",  // TODO: Add AI response
            "toolCalls": []  // TODO: Add tool calls if available
        }
    };
    
    writeOutput(serializeJSON(result));
    
} catch (any e) {
    // Return error response
    result = {
        "success": false,
        "error": e.message,
        "detail": structKeyExists(e, "detail") ? e.detail : ""
    };
    
    writeOutput(serializeJSON(result));
}
</cfscript>

