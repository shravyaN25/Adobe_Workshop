<cfscript>
/**
 * API Endpoint: Generate Exam (Solution Version)
 * Workshop 1: Complete implementation
 * Returns: JSON response
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Get form parameters
    param name="form.subject" default="#application.defaultSubject#";
    param name="form.chapter" default="Light - Reflection and Refraction";
    param name="form.difficulty" default="medium";
    
    // Create or reuse AI service with chat memory to avoid repeating questions
    // Store in application scope so memory persists across requests
    if (!structKeyExists(application, "examGeneratorAiService")) {
        // Configure AI chat model (only needed when creating new service)
        chatModelConfig = {
            PROVIDER : "openAi",
            APIKEY : application.apiKey,
            MODELNAME : application.defaultModel,
            LOGREQUESTS : true, 
            LOGRESPONSES : true
        };
        
        chatModel = getChatModel(chatModelConfig);
        
        aiServiceConfig = { 
            CHATMODEL : chatModel,
            CHATMEMORY : {
                MAXMESSAGES : 100
            }
        };
        application.examGeneratorAiService = getAiService(aiServiceConfig);
        writeLog(type="information", text="[generate-exam] Created new AI service with chat memory");
    }
    
    aiService = application.examGeneratorAiService;
    
    // Get curriculum content from application scope
    curriculumContent = application.defaultCurriculumContent;
    
    // Define system prompt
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

    
    // Create chat request with both system and user messages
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
    
    // Call AI with both system and user messages in single request
    chatRequest = {
        SYSTEMMESSAGE : systemPrompt,
        USERMESSAGE : { MESSAGE : userRequest }
    };
    
    response = aiService.chat(chatRequest);
    
    // Parse JSON response
    examData = deserializeJSON(preserveSingleQuotes(response.message));
    
    // Ensure resources directory exists (go up 2 levels from api/workshop/ to workshop/)
    resourcesDir = expandPath("../../resources/");
    if (!directoryExists(resourcesDir)) {
        directoryCreate(resourcesDir);
    }
    
    // Save exam to file with unique timestamp-based filename
    timestamp = dateFormat(now(), "yyyymmdd") & "_" & timeFormat(now(), "HHmmss");
    examFileName = "exam_#timestamp#.json";
    examFilePath = expandPath("../../resources/#examFileName#");
    
    // Also update the default questionspaper.json for grading workshop
    defaultExamPath = expandPath("../../resources/questionspaper.json");
    
    // Add metadata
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
    
    // Write to both timestamped file and default file
    fileWrite(examFilePath, serializeJSON(savedExam));
    fileWrite(defaultExamPath, serializeJSON(savedExam));
    
    // Return success response
    result = {
        "success": true,
        "data": examData,
        "filename": examFileName,
        "message": "Exam generated and saved as #examFileName#. Also saved to questionspaper.json for grading."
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

