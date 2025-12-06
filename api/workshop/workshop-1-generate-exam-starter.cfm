<cfscript>
/**
 * API Endpoint: Generate Exam (Starter Version)
 * Workshop 1: Complete the TODOs to generate structured exam using AI
 * Returns: JSON response
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Get form parameters
    param name="form.subject" default="#application.defaultSubject#";
    param name="form.chapter" default="Light - Reflection and Refraction";
    param name="form.difficulty" default="medium";
    
    // TODO 1: Create or reuse AI service with chat memory
    // IMPORTANT: Store AI service in application scope so memory persists across requests
    // Pattern: Check if application.examGeneratorAiService exists, if not create it, then use it
    // CHATMEMORY helps the AI remember previous conversations and avoid repeating questions
    // Hint: Refer to solution file for complete configuration
    
    if (!structKeyExists(application, "examGeneratorAiService")) {
        // TODO: Configure AI chat model
        chatModelConfig = {
            PROVIDER: "OpenAI", 
            APIKEY: "your-api-key-here", 
            MODELNAME: "gpt-3.5-turbo", 
            LOGREQUESTS: true, 
            LOGRESPONSES: true
        };
        
        chatModel = getChatModel(chatModelConfig);
        
        // TODO: Create AI service config with CHATMODEL and CHATMEMORY
        aiServiceConfig = { 
            CHATMODEL: chatModel, 
            CHATMEMORY: true 
        };
        
        application.examGeneratorAiService = getAiService(aiServiceConfig);
    }
    
    aiService = application.examGeneratorAiService;
    
    // Get curriculum content from application scope
    curriculumContent = application.defaultCurriculumContent;
    
    // TODO 2: Define system prompt
    // Hint: Set the AI's role and define the JSON output schema
    // IMPORTANT: Instruct the AI to return ONLY valid JSON, no markdown
    // NOTE: With chat memory enabled, instruct AI to avoid repeating questions
    
    systemPrompt = "
You are an expert #form.subject# teacher designing exams. Generate questions that test conceptual understanding and problem-solving.

IMPORTANT: You have persistent chat memory enabled across multiple requests. 
Before generating questions, CHECK YOUR CONVERSATION HISTORY to see all previously generated questions.
DO NOT repeat any questions you have already created. Always create fresh, unique questions.
Vary the topics, concepts, angles, and question formats to ensure maximum diversity across exam generations.
Each new exam should explore different aspects of the curriculum.

CRITICAL: You MUST return ONLY valid JSON. Do NOT include any markdown formatting, explanatory text, or anything else.
Do NOT use markdown symbols like ** or ## or #### in your response.
Start your response with { and end with }

Return in this exact JSON format:
{
  ""title"": ""Exam title here"",
  ""subject"": ""#form.subject#"",
  ""chapter"": ""#form.chapter#"",
  ""totalPoints"": 50,
  ""questions"": [
    {
      ""number"": 1,
      ""question"": ""Question text here"",
      ""type"": ""mcq"",
      ""options"": [""a) Option 1"", ""b) Option 2"", ""c) Option 3"", ""d) Option 4""],
      ""correctAnswer"": ""a) Option 1"",
      ""points"": 10
    },
    {
      ""number"": 2,
      ""question"": ""Question text here"",
      ""type"": ""subjective"",
      ""options"": [],
      ""correctAnswer"": ""Expected answer"",
      ""points"": 10
    }
  ]
}

IMPORTANT: 
- All field names must be exactly as shown above (case-sensitive)
- Use lowercase for field names: number, question, type, options, correctAnswer, points
- For MCQ type, options must be an array of strings
- For subjective type, options should be empty array []
- totalPoints should equal sum of all question points
";
    
    // TODO 3: Create user request
    // Hint: Ask AI to generate exam based on curriculum content
    
    userRequest = "
Based on this curriculum content, generate a 5-question exam:
#curriculumContent#

Requirements:
- 2 multiple choice questions (10 points each)
- 3 short answer questions (10 points each) - These should be CONCEPTUAL/EXPLANATORY questions, NOT numerical calculations
- Total: 50 points
- Difficulty level: #form.difficulty#
- Focus on understanding concepts, definitions, explanations, and real-world applications
- DO NOT include any calculation problems, mathematical derivations, or formula-based questions
- Ask students to explain, describe, compare, or justify concepts instead
";
    
    // TODO 4: Call AI with both system and user messages
    // Hint: Create chatRequest object with SYSTEMMESSAGE and USERMESSAGE
    // Pass to aiService.chat() - this ensures system message is not forgotten
    
    chatRequest = {
         SYSTEMMESSAGE : systemPrompt,
         USERMESSAGE : { MESSAGE : userRequest }
     };
     response = aiService.chat(chatRequest);
    
    // TODO 5: Parse JSON response
    // Hint: Use deserializeJSON(preserveSingleQuotes(response.message))
    
    examData = deserializeJSON(preserveSingleQuotes(response.message));
    
    // TODO 6: Save to file with unique timestamp and metadata
    // Hint: Save to both a timestamped file (for history) and questionspaper.json (for grading)
    // IMPORTANT: Use ../../resources/ path since we're in api/workshop/ folder (go up 2 levels)
    
    // Ensure resources directory exists
    resourcesDir = expandPath("../../resources/");
    if (!directoryExists(resourcesDir)) {
        directoryCreate(resourcesDir);
    }
    
    timestamp = dateFormat(now(), "yyyymmdd") & "_" & timeFormat(now(), "HHmmss");
    examFileName = "exam_#timestamp#.json";
    examFilePath = expandPath("../../resources/#examFileName#");
    defaultExamPath = expandPath("../../resources/questionspaper.json");
    
    savedExam = {
        "exam": examData,
        "metadata": {
            "generatedAt": dateFormat(now(), "yyyy-mm-dd") & " " & timeFormat(now(), "HH:mm:ss"),
            "subject": form.subject,
            "chapter": form.chapter,
            "difficulty": form.difficulty,
            "filename": examFileName
        }
    };
    
    fileWrite(examFilePath, serializeJSON(savedExam));
    fileWrite(defaultExamPath, serializeJSON(savedExam));
    
    // Return success response
    result = {
        "success": true,
        "data": examData,
        "filename": examFileName,
        "message": "Exam generated and saved. Also saved to questionspaper.json for grading."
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
