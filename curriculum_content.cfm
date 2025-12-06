<!DOCTYPE html>
<html>
<head>
    <title>Workshop Content - Copy & Paste</title>
    <link rel="stylesheet" href="workshop.css">
    <style>
        .container {
            max-width: 1200px;
        }
        h2 {
            color: #005a9e;
        }
        .code-block {
            padding: 20px;
        }
        pre {
            white-space: pre-wrap;
        }
    </style>
    <script>
        function copyToClipboard(elementId) {
            var text = document.getElementById(elementId).innerText;
            navigator.clipboard.writeText(text).then(function() {
                var btn = event.target;
                btn.innerText = 'Copied!';
                setTimeout(function() {
                    btn.innerText = 'Copy';
                }, 2000);
            });
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Workshop Content - Copy & Paste Snippets</h1>
        <p style="font-size: 16px; color: #555; line-height: 1.6;">
            Use these pre-written code snippets during the hands-on workshop. Simply click "Copy" and paste into your starter files to quickly complete TODOs and focus on understanding the concepts rather than typing.
        </p>

        <div class="note" style="background: #e3f2fd; border-left: 4px solid #2196f3;">
            <strong>💡 For Instructors:</strong> Project this page during the workshop so attendees can easily copy code snippets. This keeps everyone in sync and maximizes learning time.
        </div>

        <div class="note" style="background: #fff3e0; border-left: 4px solid #ff9800; margin-top: 15px;">
            <strong>📖 For Attendees:</strong> Keep this page open in a separate tab/window. When the instructor says "TODO 1", find the corresponding section below, click Copy, and paste into your starter file.
        </div>

        <div class="card" style="background: #f5f5f5; margin-top: 25px;">
            <h2 style="margin-top: 0;">Quick Navigation</h2>
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                <div>
                    <h3 style="font-size: 16px; color: #005a9e;">Core Workshops</h3>
                    <ul style="line-height: 1.8;">
                        <li><a href="#workshop1-basic">Workshop 1 Basic: Exam Generation</a></li>
                        <li><a href="#workshop2-basic">Workshop 2 Basic: AI Grading</a></li>
                    </ul>
                </div>
                <div>
                    <h3 style="font-size: 16px; color: #4caf50;">Advanced Workshops</h3>
                    <ul style="line-height: 1.8;">
                        <li><a href="#workshop1-advanced">Workshop 1 Advanced: PDF Generation</a></li>
                        <li><a href="#workshop2-advanced">Workshop 2 Advanced: MCP Storage</a></li>
                    </ul>
                </div>
            </div>
        </div>

        <h2 id="workshop1-basic">Workshop 1 Basic: Exam Generation</h2>

        <div class="code-block">
            <div class="section-label">TODO 1: Chat Model Config</div>
            <button class="copy-btn" onclick="copyToClipboard('config1')">Copy</button>
            <pre id="config1">chatModelConfig = {
    PROVIDER : "openAi",
    APIKEY : application.apiKey,
    MODELNAME : application.defaultModel
};</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 2: Initialize AI Service</div>
            <button class="copy-btn" onclick="copyToClipboard('config2')">Copy</button>
            <pre id="config2">chatModel = getChatModel(chatModelConfig);

aiServiceConfig = { 
    CHATMODEL : chatModel
};

aiService = getAiService(aiServiceConfig);</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 3: System Prompt (Already in starter)</div>
            <button class="copy-btn" onclick="copyToClipboard('systemprompt')">Copy</button>
            <pre id="systemprompt">systemPrompt = "
You are an expert #form.subject# teacher designing exams. Generate questions that test conceptual understanding and problem-solving.

CRITICAL: You MUST return ONLY valid JSON. Do NOT include any markdown formatting, explanatory text, or anything else.
Do NOT use markdown symbols like ** or ## or #### in your response.
Start your response with { and end with }

Return in this exact JSON format:
{
  \"title\": \"Exam title here\",
  \"subject\": \"#form.subject#\",
  \"chapter\": \"#form.chapter#\",
  \"totalPoints\": 50,
  \"questions\": [
    {
      \"number\": 1,
      \"question\": \"Question text here\",
      \"type\": \"mcq\",
      \"options\": [\"a) Option 1\", \"b) Option 2\", \"c) Option 3\", \"d) Option 4\"],
      \"correctAnswer\": \"a) Option 1\",
      \"points\": 10
    }
  ]
}
";</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 5: Call AI with System & User Messages</div>
            <button class="copy-btn" onclick="copyToClipboard('chatrequest')">Copy</button>
            <pre id="chatrequest">chatRequest = {
    SYSTEMMESSAGE : systemPrompt,
    USERMESSAGE : { MESSAGE : userRequest }
};
response = aiService.chat(chatRequest);</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 6: Parse JSON Response</div>
            <button class="copy-btn" onclick="copyToClipboard('generate')">Copy</button>
            <pre id="generate">examData = deserializeJSON(preserveSingleQuotes(response.message));</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 7: Save Exam to File</div>
            <button class="copy-btn" onclick="copyToClipboard('saveexam')">Copy</button>
            <pre id="saveexam">timestamp = dateFormat(now(), "yyyymmdd") & "_" & timeFormat(now(), "HHmmss");
examFileName = "exam_#timestamp#.json";
examFilePath = expandPath("../resources/#examFileName#");
defaultExamPath = expandPath("../resources/questionspaper.json");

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
fileWrite(defaultExamPath, serializeJSON(savedExam));</pre>
        </div>

        <h2 id="workshop2-basic">Workshop 2 Basic: AI Grading</h2>

        <div class="code-block">
            <div class="section-label">TODO 3: Configure AI Service</div>
            <button class="copy-btn" onclick="copyToClipboard('graderconfig')">Copy</button>
            <pre id="graderconfig">chatModelConfig = {
    PROVIDER : "openAi",
    APIKEY : application.apiKey,
    MODELNAME : application.defaultModel
};
chatModel = getChatModel(chatModelConfig);
aiServiceConfig = { CHATMODEL : chatModel };
graderService = getAiService(aiServiceConfig);</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 4: Build Comprehensive Grading Prompt</div>
            <button class="copy-btn" onclick="copyToClipboard('bulkgrading')">Copy</button>
            <pre id="bulkgrading">graderPrompt = "You are a #application.defaultSubject# teacher grading exams. #syllabusContext#

Below is the complete exam with student's answers. Grade ALL questions and return a JSON array.
";

// Add all questions and answers to the prompt
for (i = 1; i <= arrayLen(examData.questions); i++) {
    question = examData.questions[i];
    questionNum = "Q" & i;
    studentAnswer = structKeyExists(studentAnswers, questionNum) ? studentAnswers[questionNum] : "[NO ANSWER]";
    
    graderPrompt &= "
    QUESTION ##i## (Type: #question.type#, Points: #question.points#)
    Question: #question.question#
    Correct Answer: #question.correctAnswer#
    Student's Answer: #studentAnswer#
    ";
}

graderPrompt &= "

Return ONLY a JSON array with grades for all questions:
[
  {\"questionNumber\": 1, \"score\": 0-100, \"isCorrect\": true/false, \"feedback\": \"...\"},
  {\"questionNumber\": 2, \"score\": 0-100, \"isCorrect\": true/false, \"feedback\": \"...\"}
]
";</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 5: Make ONE AI Call (Bulk Grading)</div>
            <button class="copy-btn" onclick="copyToClipboard('callgrader')">Copy</button>
            <pre id="callgrader">chatRequest = {
    SYSTEMMESSAGE : "You are an expert evaluator. Return ONLY a JSON array.",
    USERMESSAGE : { MESSAGE : graderPrompt }
};
gradeResponse = graderService.chat(chatRequest);</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 6: Parse and Build Results</div>
            <button class="copy-btn" onclick="copyToClipboard('parseresults')">Copy</button>
            <pre id="parseresults">gradesArray = deserializeJSON(preserveSingleQuotes(gradeResponse.message));
gradingResults = [];

for (i = 1; i <= arrayLen(examData.questions); i++) {
    question = examData.questions[i];
    
    // Find grade for this question from the array
    gradeData = {"score": 0, "isCorrect": false, "feedback": "Grade not found"};
    for (grade in gradesArray) {
        if (grade.questionNumber == i) {
            gradeData = grade;
            break;
        }
    }
    
    gradingResults.append({
        "questionNumber": i,
        "points": question.points ?: 10,
        "grade": gradeData
    });
}</pre>
        </div>

        <h2 id="workshop1-advanced">Workshop 1 Advanced: AI-Powered PDF Generation</h2>

        <div class="code-block">
            <div class="section-label">TODO 1: Configure Chat Model</div>
            <button class="copy-btn" onclick="copyToClipboard('pdfconfig')">Copy</button>
            <pre id="pdfconfig">chatModelConfig = {
    PROVIDER : "openAi",
    APIKEY : application.apiKey,
    MODELNAME : application.defaultModel
};</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 2: Configure AI Service with PDF Tools</div>
            <button class="copy-btn" onclick="copyToClipboard('pdftools')">Copy</button>
            <pre id="pdftools">aiServiceConfig = {
    CHATMODEL : chatModel,
    TOOLS : ["workshop.tool.pdfTool"],
    CHATMEMORY : { MAXMESSAGES : 100 }
};</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 3: System Prompt Explaining Tools</div>
            <button class="copy-btn" onclick="copyToClipboard('pdfsystemprompt')">Copy</button>
            <pre id="pdfsystemprompt">systemPrompt = "
You are a helpful assistant with access to PDF generation tools.

Available tools:
- generateFullExamPDF(examFilename): Creates PDF with questions AND answers
- generateQuestionPaperPDF(examFilename): Creates PDF with only questions

CRITICAL: Call the appropriate tool immediately based on user request. Do NOT ask for clarification.
";</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 4-6: Build Request & Call AI</div>
            <button class="copy-btn" onclick="copyToClipboard('pdfcall')">Copy</button>
            <pre id="pdfcall">userRequest = "User says: #form.request#. Exam filename: #form.examFilename#";

aiService.systemMessage(systemPrompt);
response = aiService.chat(userRequest);

toolCalls = [];
if (structKeyExists(response, "toolExecutionRequests")) {
    for (toolReq in response.toolExecutionRequests) {
        arrayAppend(toolCalls, {
            id: toolReq.id,
            name: toolReq.name,
            arguments: toolReq.arguments
        });
    }
}</pre>
        </div>

        <h2 id="workshop2-advanced">Workshop 2 Advanced: Store Results via MCP</h2>

        <div class="code-block">
            <div class="section-label">TODO 1: Configure Chat Model</div>
            <button class="copy-btn" onclick="copyToClipboard('mcpconfig')">Copy</button>
            <pre id="mcpconfig">chatModelConfig = {
    PROVIDER : "openAi",
    APIKEY : application.apiKey,
    MODELNAME : application.defaultModel,
    LOGREQUESTS : true,
    LOGRESPONSES : true
};</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 2: Build MCP Transport</div>
            <button class="copy-btn" onclick="copyToClipboard('mcptransport')">Copy</button>
            <pre id="mcptransport">transport = McpTransportBuilder('http')
    .url('http://localhost:8500/workshop/mcp/resultStorageServer.cfm')
    .build();</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 3: Build MCP Client Capabilities</div>
            <button class="copy-btn" onclick="copyToClipboard('mcpcapabilities')">Copy</button>
            <pre id="mcpcapabilities">capabilities = McpClientCapabilitiesBuilder()
    .sampling()
    .roots()
    .build();</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 4: Build MCP Client</div>
            <button class="copy-btn" onclick="copyToClipboard('mcpclient')">Copy</button>
            <pre id="mcpclient">mcpClient = mcpClientBuilder(transport)
    .name("ResultStorageClient")
    .version("1.0.0")
    .capabilities(capabilities)
    .requestTimeout(30000)
    .initializationTimeout(10000)
    .build();</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 5: Create AI Service with MCP Tools</div>
            <button class="copy-btn" onclick="copyToClipboard('mcpaiservice')">Copy</button>
            <pre id="mcpaiservice">aiService = getAiService({
    CHATMODEL : chatModel,
    TOOLS : [{ MCPCLIENT : mcpClient }],
    CHATMEMORY : { MAXMESSAGES : 100 }
});</pre>
        </div>

        <div class="code-block">
            <div class="section-label">TODO 6: System Message and Call AI</div>
            <button class="copy-btn" onclick="copyToClipboard('mcpcall')">Copy</button>
            <pre id="mcpcall">systemPrompt = "
You are an intelligent result storage assistant with access to MCP tools.

Available tool:
- storeGradingResults(studentName, examFilename, gradingResults, finalScore)

CRITICAL: Call storeGradingResults immediately with all 4 parameters in this exact order:
1. studentName (string)
2. examFilename (string)
3. gradingResults (JSON string)
4. finalScore (string)
";

aiService.systemMessage(systemPrompt);

userRequestWithData = "
Store the grading results:
- Student: #studentName#
- Exam: #examFilename#
- Final Score: #finalScore#
- Results: #gradingResults#
";

response = aiService.chat(userRequestWithData);</pre>
        </div>

        <h2>API Key</h2>

        <div class="code-block">
            <div class="section-label">Instructor Provides</div>
            <div class="note">
                <strong>Note:</strong> The instructor will provide the actual API key during the workshop. This is just a placeholder format.
            </div>
            <pre>APIKEY : "sk-proj-xxxxxxxxxxxxxxxxxxxxx"</pre>
        </div>

        <div style="text-align: center; margin-top: 40px;">
            <a href="index.html" style="display: inline-block; background: #005a9e; color: white; padding: 8px 16px; text-decoration: none; border: 1px solid #004578; border-radius: 4px;">Back to Workshop Home</a>
        </div>

        <div style="text-align: center; margin-top: 40px; color: #999;">
            <p>Workshop Content Reference | For Copy-Paste During Hands-On Sessions</p>
            <p style="font-size: 13px; margin-top: 10px;">Beyond Manual Grading: AI-Powered Exam Generation & Grading System</p>
        </div>
    </div>
</body>
</html>









