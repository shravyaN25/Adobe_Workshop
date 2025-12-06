<cfscript>
/**
 * API Endpoint: Function Tools Demo - Student Details (Solution Version)
 * Workshop 3: Demonstrates using AI tools to retrieve student information
 * Returns: JSON response with student profile and test history
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Get form parameters
    param name="form.studentId" default="STU001";
    param name="form.request" default="Get complete information about this student";
    
    // Configure AI chat model
    chatModelConfig = {
        PROVIDER : "openAi",
        APIKEY : application.apiKey,
        MODELNAME : application.defaultModel
    };
    
    chatModel = getChatModel(chatModelConfig);
    
    // Configure AI Service with TOOLS
    aiServiceConfig = {
        CHATMODEL : chatModel,
        TOOLS : [
            {
                CFC : "workshop.tool.studentTool"
            }
        ]
    };
    
    aiService = getAiService(aiServiceConfig);
    
    // Define system prompt
    systemPrompt = "
You are a smart educational system with access to student data through function tools.

Available tools:
- getStudentProfile(studentId): Returns student's name, grade, learning level, and overall performance
- getTestHistory(studentId): Returns past test scores by topic, weak areas, and strong areas

CRITICAL INSTRUCTIONS:
1. IMMEDIATELY call the appropriate tools to retrieve student data
2. After the tools execute, use the returned data to create a comprehensive summary
3. Return your final response in JSON format (ONLY JSON, no markdown)

Return JSON format:
{
  ""studentId"": ""the student ID"",
  ""summary"": ""A brief 2-3 sentence summary highlighting the student's key strengths, areas for improvement, and overall performance level"",
  ""profile"": {
    ""name"": ""student name from tool"",
    ""grade"": ""student grade from tool"",
    ""learningLevel"": ""learning level from tool"",
    ""performance"": ""overall performance description""
  },
  ""testHistory"": {
    ""pastScores"": ""brief summary of recent test performance"",
    ""weakAreas"": [""list of weak areas from tool""],
    ""strongAreas"": [""list of strong areas from tool""]
  }
}
";
    
    // Build user request
    userRequest = "#form.request# (Student ID: #form.studentId#). Call the tools NOW with student ID '#form.studentId#' and provide a comprehensive summary.";
    
    // Call AI with system message first, then user message (allows tool execution to complete)
    aiService.systemMessage(systemPrompt);
    response = aiService.chat(userRequest);
    
    // Parse response - handle both string and struct responses
    studentData = {};
    if (isJSON(response.message)) {
        studentData = deserializeJSON(preserveSingleQuotes(response.message));
    } else {
        // If not JSON, create a simple structure with the text response
        studentData = {
            "summary": response.message,
            "rawResponse": true
        };
    }
    
    // Extract tool calls from response metadata (if available)
    toolCalls = [];
    if (structKeyExists(response, "toolCalls")) {
        toolCalls = response.toolCalls;
    } else if (structKeyExists(response, "toolExecutionRequests") && isArray(response.toolExecutionRequests)) {
        for (call in response.toolExecutionRequests) {
            toolCalls.append({
                "name": structKeyExists(call, "name") ? call.name : "Unknown",
                "arguments": structKeyExists(call, "arguments") ? call.arguments : "{}",
                "id": structKeyExists(call, "id") ? call.id : ""
            });
        }
    }
    
    // Prepare result
    result = {
        "success": true,
        "data": {
            "response": response.message,
            "studentInfo": studentData,
            "toolCalls": toolCalls,
            "studentId": form.studentId,
            "metadata": structKeyExists(response, "metadata") ? response.metadata : {}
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

