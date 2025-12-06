<cfscript>
/**
 * Student Progress Report - RAG Demo
 * ===================================
 * Uses RAG to analyze exam results and generate comprehensive evaluation
 */

// Set HTML content type
cfheader(name="Content-Type", value="text/html; charset=UTF-8");

writeOutput("<!DOCTYPE html><html lang='en'><head>");
writeOutput("<meta charset='UTF-8'>");
writeOutput("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
writeOutput("<title>Student Progress Analysis - RAG Demo</title>");
writeOutput("<link rel='stylesheet' href='css/workshop.css'>");
writeOutput("<style>");
writeOutput(".hero { background: linear-gradient(135deg, ##005a9e 0%, ##003d6b 100%); color: white; padding: 40px; border-radius: 8px; text-align: center; margin-bottom: 30px; }");
writeOutput(".hero h1 { margin: 0; font-size: 32px; color: white; }");
writeOutput(".hero p { margin: 10px 0 0 0; font-size: 18px; opacity: 0.95; color: white; }");
writeOutput(".summary-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin: 30px 0; }");
writeOutput(".stat-card { background: white; border: 1px solid ##e5e5e5; border-radius: 6px; padding: 25px; text-align: center; box-shadow: 0 2px 4px rgba(0,0,0,0.05); }");
writeOutput(".stat-label { color: ##666; font-size: 14px; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 8px; }");
writeOutput(".stat-value { color: ##005a9e; font-size: 36px; font-weight: 600; }");
writeOutput(".report-section { background: white; border: 1px solid ##e5e5e5; border-radius: 6px; padding: 30px; margin: 20px 0; box-shadow: 0 2px 4px rgba(0,0,0,0.05); }");
writeOutput(".report-section h3 { color: ##1f1f1f; font-size: 20px; margin: 25px 0 15px 0; padding-bottom: 10px; border-bottom: 2px solid ##e5e5e5; }");
writeOutput(".report-section h4 { color: ##005a9e; font-size: 16px; margin: 20px 0 10px 0; }");
writeOutput(".report-section ul { margin: 15px 0; padding-left: 25px; }");
writeOutput(".report-section li { margin: 8px 0; line-height: 1.6; }");
writeOutput(".loading-box { background: ##fff4ce; border-left: 4px solid ##ffc107; padding: 20px; text-align: center; margin: 20px 0; border-radius: 4px; }");
writeOutput("</style>");
writeOutput("</head><body>");
writeOutput("<div class='container'>");

try {
    // ========================================
    // Configuration
    // ========================================
    studentName = "Kumar Atul";
    studentNameFile = "kumar_atul";
    
    // ========================================
    // Prepare directories
    // ========================================
    resourcesDir = expandPath("./resources");
    resultDir = resourcesDir & "/result";
    
    // Create temp directory for RAG text files
    ragDataDir = expandPath("./resources/rag-temp-data");
    if (directoryExists(ragDataDir)) {
        directoryDelete(ragDataDir, true);
    }
    directoryCreate(ragDataDir);
    
    // ========================================
    // Find all student's exam results
    // ========================================
    allResultFiles = directoryList(resultDir, false, "name", "grading_result_#studentNameFile#_*.json");
    examCount = arrayLen(allResultFiles);
    
    // Show header immediately
    writeOutput("<div class='hero'>");
    writeOutput("<h1>Student Progress Analysis</h1>");
    writeOutput("<p>AI-Powered Comprehensive Performance Report using RAG</p>");
    writeOutput("</div>");
    
    // Prerequisites warning
    writeOutput("<div class='warning'>");
    writeOutput("<strong>Prerequisites Required:</strong>");
    writeOutput("<p style='margin: 10px 0 5px 0;'>This demo requires the following setup:</p>");
    writeOutput("<ul style='margin: 5px 0; padding-left: 25px;'>");
    writeOutput("<li><strong>Ollama</strong> running locally at <code>http://localhost:11434</code></li>");
    writeOutput("<li><strong>all-minilm</strong> embedding model installed in Ollama</li>");
    writeOutput("<li>Sufficient system resources (RAM/CPU for vector embeddings)</li>");
    writeOutput("</ul>");
    writeOutput("<p style='margin: 10px 0 0 0;'><strong>Note:</strong> This is a demonstration feature. If prerequisites are not met, the page will show an error.</p>");
    writeOutput("</div>");
    
    writeOutput("<div class='summary-grid'>");
    writeOutput("<div class='stat-card'>");
    writeOutput("<div class='stat-label'>Student Name</div>");
    writeOutput("<div class='stat-value' style='font-size: 24px;'>#studentName#</div>");
    writeOutput("</div>");
    
    writeOutput("<div class='stat-card'>");
    writeOutput("<div class='stat-label'>Total Exams Taken</div>");
    writeOutput("<div class='stat-value'>#examCount#</div>");
    writeOutput("</div>");
    writeOutput("</div>");
    
    writeOutput("<div id='loadingMsg' class='loading-box'>");
    writeOutput("<div class='spinner' style='margin: 0 auto 10px;'></div>");
    writeOutput("<div>Analyzing exam performance using AI... Please wait.</div>");
    writeOutput("</div>");
    
    // ========================================
    // Process each exam result - Convert to Text
    // ========================================
    textFileCount = 0;
    
    for (resultFile in allResultFiles) {
        resultFilePath = resultDir & "/" & resultFile;
        
        // Read result JSON
        resultJson = deserializeJSON(fileRead(resultFilePath));
        examFilename = resultJson.examFilename;
        examFilePath = resourcesDir & "/" & examFilename;
        
        if (!fileExists(examFilePath)) {
            continue;
        }
        
        // Read exam JSON
        examJson = deserializeJSON(fileRead(examFilePath));
        examData = examJson.exam;
        metadata = examJson.metadata;
        
        // Calculate score
        totalPoints = 0;
        earnedPoints = 0;
        for (gr in resultJson.gradingResults) {
            totalPoints += gr.points;
            earnedPoints += gr.pointsEarned;
        }
        percentage = round((earnedPoints / totalPoints) * 100);
        
        // Build text format
        textContent = "";
        textContent &= "EXAM RESULT - #studentName#" & chr(10);
        textContent &= "======================================" & chr(10) & chr(10);
        textContent &= "Exam: #examData.title#" & chr(10);
        textContent &= "Subject: #metadata.subject#" & chr(10);
        textContent &= "Chapter: #metadata.chapter#" & chr(10);
        textContent &= "Difficulty: #metadata.difficulty#" & chr(10);
        textContent &= "Date Taken: #resultJson.gradedAt#" & chr(10);
        textContent &= "Final Score: #earnedPoints#/#totalPoints# (#percentage#%)" & chr(10);
        textContent &= chr(10);
        
        textContent &= "DETAILED PERFORMANCE:" & chr(10);
        textContent &= chr(10);
        
        for (i = 1; i <= arrayLen(examData.questions); i++) {
            question = examData.questions[i];
            gradeResult = resultJson.gradingResults[i];
            
            textContent &= "-----------------------------------" & chr(10);
            textContent &= "Question #i#: #question.type# (#gradeResult.pointsEarned#/#gradeResult.points# points)" & chr(10);
            textContent &= chr(10);
            textContent &= "Q: #question.question#" & chr(10);
            textContent &= chr(10);
            
            if (question.type == "mcq" && arrayLen(question.options) > 0) {
                textContent &= "Options: #arrayToList(question.options, ', ')#" & chr(10);
                textContent &= chr(10);
            }
            
            textContent &= "Correct Answer: #question.correctAnswer#" & chr(10);
            textContent &= chr(10);
            textContent &= "Score: #gradeResult.grade.score#%" & chr(10);
            textContent &= "Status: #(gradeResult.grade.isCorrect ? 'Correct' : 'Incorrect/Partial')#" & chr(10);
            textContent &= "Feedback: #gradeResult.grade.feedback#" & chr(10);
            textContent &= chr(10);
        }
        
        // Save text file for RAG
        textFileName = replace(resultFile, ".json", ".txt");
        textFilePath = ragDataDir & "/" & textFileName;
        fileWrite(textFilePath, textContent);
        textFileCount++;
    }
    
    // ========================================
    // Configure AI Models for RAG
    // ========================================
    chatModel = getChatModel({
        PROVIDER: "openAi",
        APIKEY: application.apiKey,
        MODELNAME: application.defaultModel,
        TEMPERATURE: 0.7
    });
    
    vectorStoreClient = GetVectorStoreClient({
        "provider": "INMEMORY",
        "embeddingModel": {
            "provider": "ollama",
            "modelName": "all-minilm",
            "baseUrl": "http://localhost:11434"
        }
    });
    
    // ========================================
    // Create RAG Service
    // ========================================
    ragService = getSimpleRagService(
        ragDataDir,
        chatModel,
        {
            vectorStore: vectorStoreClient,
            chunkSize: 1000,
            chunkOverlap: 200,
            recursive: false,
            maxResults: 10,
            minScore: 0.5
        }
    );
    
    // Ingest documents
    ragService.ingest();
    
    // ========================================
    // Generate Comprehensive Evaluation
    // ========================================
    evaluationPrompt = "
You are a Class 10 Physics teacher analyzing #studentName#'s exam performance.

Review ALL exam results and provide a concise evaluation report with these 3 sections:

1. PERFORMANCE OVERVIEW
   - Current performance level and trend (1 sentence)
   - Top 2-3 key strengths (brief, with 1 example each)
   - Top 2-3 areas needing work (brief, with 1 example each)

2. ANALYSIS
   - Performance by question type: MCQ, Numerical, Subjective (1 sentence each)
   - Performance by difficulty: Easy, Medium, Hard (1 sentence each)
   - Top 2-3 common patterns or mistakes (brief)

3. RECOMMENDATIONS
   - Top 3 focus areas for improvement (1 sentence each, actionable)
   - Expected board exam performance (1 sentence)

IMPORTANT: Limit ALL subpoints to maximum 3 items. Keep each point to 1-2 sentences. Be specific but concise.
";
    
    response = ragService.chat(evaluationPrompt);
    
    // Remove loading message
    writeOutput("<script>document.getElementById('loadingMsg').style.display='none';</script>");
    
    // ========================================
    // Format and Display Report Card
    // ========================================
    reportText = response.message;
    
    // Format the report for better readability (escape ## symbols by doubling them)
    reportText = replaceNoCase(reportText, "######", "<h3>", "all");
    reportText = replaceNoCase(reportText, "########", "<h4>", "all");
    reportText = replaceNoCase(reportText, "**", "<strong>", "all");
    
    // Convert markdown-style lists to HTML
    reportLines = listToArray(reportText, chr(10));
    formattedReport = "";
    inList = false;
    
    for (line in reportLines) {
        line = trim(line);
        
        if (len(line) == 0) {
            if (inList) {
                formattedReport &= "</ul>";
                inList = false;
            }
            formattedReport &= "<br>";
            continue;
        }
        
        // Check if line is a list item (starts with "- ")
        if (left(line, 2) == "- ") {
            if (!inList) {
                formattedReport &= "<ul>";
                inList = true;
            }
            formattedReport &= "<li>" & mid(line, 3, len(line)) & "</li>";
        } else {
            if (inList) {
                formattedReport &= "</ul>";
                inList = false;
            }
            
            // Check for headers
            if (left(line, 4) == "<h3>") {
                formattedReport &= line & "</h3>";
            } else if (left(line, 4) == "<h4>") {
                formattedReport &= line & "</h4>";
            } else {
                formattedReport &= "<p>" & line & "</p>";
            }
        }
    }
    
    if (inList) {
        formattedReport &= "</ul>";
    }
    
    writeOutput("<div class='report-section'>");
    writeOutput("<h2 style='margin-top: 0; color: ##005a9e;'>Comprehensive Evaluation Report</h2>");
    writeOutput(formattedReport);
    writeOutput("</div>");
    
    // ========================================
    // Cleanup
    // ========================================
    if (directoryExists(ragDataDir)) {
        directoryDelete(ragDataDir, true);
    }
    
    // Navigation
    writeOutput("<div class='mt-30'>");
    writeOutput("<a href='index.html' class='btn'>Back to Workshop Home</a>");
    writeOutput("</div>");
    
} catch (any e) {
    writeOutput("<div class='error'>");
    writeOutput("<strong>Error Generating Report</strong><br><br>");
    writeOutput("<strong>Error:</strong> #e.message#<br>");
    if (len(trim(e.detail)) > 0) {
        writeOutput("<strong>Detail:</strong> #e.detail#<br>");
    }
    writeOutput("<br>");
    writeOutput("<div style='background: ##fff4ce; padding: 15px; margin-top: 15px; border-left: 4px solid ##f39c12;'>");
    writeOutput("<strong>Common Issues:</strong>");
    writeOutput("<ul style='margin: 10px 0; padding-left: 25px;'>");
    writeOutput("<li><strong>Ollama not running:</strong> Start Ollama service at localhost:11434</li>");
    writeOutput("<li><strong>Model not found:</strong> Install all-minilm model with <code>ollama pull all-minilm</code></li>");
    writeOutput("<li><strong>Connection refused:</strong> Check if Ollama is accessible at the configured URL</li>");
    writeOutput("</ul>");
    writeOutput("</div>");
    writeOutput("</div>");
    writeOutput("<div class='mt-30'>");
    writeOutput("<a href='index.html' class='btn btn-secondary'>Back to Workshop Home</a>");
    writeOutput("</div>");
}

writeOutput("</div>"); // container
writeOutput("</body></html>");
</cfscript>
