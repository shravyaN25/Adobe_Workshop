<cfscript>
/**
 * API Endpoint: Grade All Answers (Solution Version)
 * Workshop 2: Complete implementation for bulk grading
 * Returns: JSON response with all grades
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Get form parameters
    param name="form.exam" default="";
    param name="form.metadata" default="{}";
    param name="form.answers" default="";
    param name="form.studentName" default="anonymous";
    
    // Validate inputs
    if (len(trim(form.exam)) == 0 || len(trim(form.answers)) == 0) {
        throw(message="Exam and answers are required", type="validation");
    }
    
    // Get student name (sanitize for filename use)
    studentName = reReplace(trim(form.studentName), "[^a-zA-Z0-9_-]", "_", "all");
    if (studentName == "") {
        studentName = "anonymous";
    }
    
    // Parse JSON data
    examData = deserializeJSON(form.exam);
    examMetadata = deserializeJSON(form.metadata);
    studentAnswers = deserializeJSON(form.answers);
    
    // Build syllabus context from metadata
    syllabusContext = "";
    if (structKeyExists(examMetadata, "subject") && structKeyExists(examMetadata, "chapter")) {
        syllabusContext = "This is a #examMetadata.subject# exam on the chapter '#examMetadata.chapter#'. ";
        if (structKeyExists(examMetadata, "difficulty")) {
            syllabusContext &= "Difficulty level: #examMetadata.difficulty#. ";
        }
    }
    
    // Create or reuse AI service for grading
    // Store in application scope for better performance
    if (!structKeyExists(application, "gradeAllAiService")) {
        // Configure AI chat model (only needed when creating new service)
        chatModelConfig = {
            PROVIDER : "openAi",
            APIKEY : application.apiKey,
            MODELNAME : application.defaultModel
        };
        
        chatModel = getChatModel(chatModelConfig);
        
        // Create AI service for grading (without tools)
        aiServiceConfig = { CHATMODEL : chatModel };
        application.gradeAllAiService = getAiService(aiServiceConfig);
        writeLog(type="information", text="[grade-all] Created new AI service");
    }
    
    graderService = application.gradeAllAiService;
    
    // Build comprehensive grading prompt with ALL questions and answers
    graderPrompt = "
You are a #application.defaultSubject# teacher grading exams fairly and objectively.

#syllabusContext#

Below is the complete exam with student's answers. Grade ALL questions at once and return a JSON array with grades for each.

";
    
    // Add all questions and answers to the prompt
    for (i = 1; i <= arrayLen(examData.questions); i++) {
        question = examData.questions[i];
        questionNum = "Q" & i;
        studentAnswer = "";
        
        if (structKeyExists(studentAnswers, questionNum)) {
            studentAnswer = studentAnswers[questionNum];
        } else {
            studentAnswer = "[NO ANSWER PROVIDED]";
        }
        
        graderPrompt &= "
==================================================
QUESTION ##i## (Type: #question.type#, Points: #question.points#)
Question: #question.question#
Correct Answer: #question.correctAnswer#
Student's Answer: #studentAnswer#
==================================================
";
    }
    
    graderPrompt &= "

CRITICAL: You MUST return ONLY a valid JSON array. Do NOT include markdown, explanations, or text outside the JSON.
Start your response with [ and end with ]

Return in this exact JSON format:
[
  {
    ""questionNumber"": 1,
    ""score"": (0-100),
    ""isCorrect"": true/false,
    ""feedback"": ""specific feedback for the student""
  },
  {
    ""questionNumber"": 2,
    ""score"": (0-100),
    ""isCorrect"": true/false,
    ""feedback"": ""specific feedback for the student""
  }
]

CRITICAL: The ""score"" field MUST be a percentage (0-100), NOT the point value!
- score: 100 means 100% correct (full credit)
- score: 50 means 50% correct (half credit)
- score: 0 means 0% correct (no credit)

Grading criteria:
- For MCQ: Verify answer matches correct option exactly. score=100 if correct, score=0 if wrong. NO PARTIAL CREDIT.
- For Numerical: Award step-wise marks (formula: 30%, substitution: 30%, calculation: 30%, units: 10%). Return total as score 0-100.
- For Subjective: Check for key concepts (each concept: 25%), assess depth and clarity. Return total as score 0-100.
- Full credit (score=100): Complete and accurate answer
- Partial credit (score=25-75): Right approach but errors, missing parts, or incomplete reasoning
- Zero (score=0): Completely wrong approach, irrelevant answer, or no answer provided
- If student provided no answer, score is 0 with feedback ""No answer provided""

Be constructive in feedback - point out what was correct and what needs improvement.
Grade ALL #arrayLen(examData.questions)# questions in the array.
";
    
    // Make ONE AI call to grade all questions at once
    chatRequest = {
        SYSTEMMESSAGE : "You are an expert evaluator. Be fair but thorough. Return ONLY a JSON array - no markdown, no explanations, just the array starting with [ and ending with ].",
        USERMESSAGE : { MESSAGE : graderPrompt }
    };
    
    gradeResponse = graderService.chat(chatRequest);
    
    // Parse JSON response - expecting an array of grades
    gradesArray = deserializeJSON(preserveSingleQuotes(gradeResponse.message));
    
    // Build results array with points information
    gradingResults = [];
    totalPoints = 0;
    earnedPoints = 0;
    
    for (i = 1; i <= arrayLen(examData.questions); i++) {
        question = examData.questions[i];
        questionPoints = question.points ?: 10;
        
        // Find the grade for this question in the response
        gradeData = {
            "score": 0,
            "isCorrect": false,
            "feedback": "Error: Grade not found in AI response"
        };
        
        for (grade in gradesArray) {
            if (grade.questionNumber == i) {
                gradeData = grade;
                break;
            }
        }
        
        // Calculate earned points based on score percentage
        pointsEarned = round((gradeData.score / 100) * questionPoints);
        totalPoints += questionPoints;
        earnedPoints += pointsEarned;
        
        gradingResults.append({
            "questionNumber": i,
            "points": questionPoints,
            "pointsEarned": pointsEarned,
            "grade": gradeData
        });
    }
    
    // Calculate final score
    finalScorePercentage = totalPoints > 0 ? round((earnedPoints / totalPoints) * 100) : 0;
    finalScoreText = "#earnedPoints#/#totalPoints# (#finalScorePercentage#%)";
    
    // Return success response
    result = {
        "success": true,
        "data": gradingResults,
        "summary": {
            "totalPoints": totalPoints,
            "earnedPoints": earnedPoints,
            "finalScore": finalScoreText,
            "percentage": finalScorePercentage
        }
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

