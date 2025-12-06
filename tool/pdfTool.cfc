component {
    
    /**
     * Function tool: Generate PDF for full exam paper (with questions and answers) - includes correct answers for teacher reference
     * @param examFilename The exam file name to generate PDF for
     * @return Struct with success status and message
     */
    remote struct function generateFullExamPDF(required string examFilename) {
        writeLog(type="information", text="[pdfTool] generateFullExamPDF called with examFilename: #arguments.examFilename#");
        
        // Load exam data - use absolute path from CFC location
        // Get CFC directory: /workshop/tool/
        var cfcPath = getDirectoryFromPath(getCurrentTemplatePath());
        writeLog(type="information", text="[pdfTool] CFC location: #cfcPath#");
        
        // Go up to workshop directory and then to resources
        // From: /workshop/tool/ -> /workshop/resources/
        var workshopPath = getDirectoryFromPath(removeChars(cfcPath, len(cfcPath), 1)); // Remove trailing slash
        var resourcesPathExpanded = workshopPath & "resources/";
        
        var examFilePath = resourcesPathExpanded & arguments.examFilename;
        
        writeLog(type="information", text="[pdfTool] Workshop path: #workshopPath#");
        writeLog(type="information", text="[pdfTool] Resources path: #resourcesPathExpanded#");
        writeLog(type="information", text="[pdfTool] Looking for exam file at: #examFilePath#");
        
        if (!fileExists(examFilePath)) {
            writeLog(type="error", text="[pdfTool] Exam file not found: #arguments.examFilename#");
            return {
                "success": false,
                "error": "Exam file not found: " & arguments.examFilename,
                "examFilename": arguments.examFilename
            };
        }
        
        writeLog(type="information", text="[pdfTool] Loading exam data from file");
        var examData = deserializeJSON(fileRead(examFilePath));
        var exam = examData.exam;
        var metadata = examData.metadata;
        
        // Create PDF directory if it doesn't exist
        var pdfDir = resourcesPathExpanded & "pdf/";
        if (!directoryExists(pdfDir)) {
            writeLog(type="information", text="[pdfTool] Creating PDF directory: #pdfDir#");
            directoryCreate(pdfDir);
        }
        
        // Generate PDF filename
        var pdfFilename = "full_exam_" & replace(arguments.examFilename, ".json", ".pdf");
        var pdfPath = pdfDir & pdfFilename;
        
        writeLog(type="information", text="[pdfTool] Generating full exam PDF: #pdfFilename#");
        
        // Generate PDF content
        savecontent variable="pdfContent" {
            writeOutput('
<!DOCTYPE html>
<html>
<head>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        h1 { color: ##2c3e50; border-bottom: 3px solid ##3498db; padding-bottom: 10px; }
        h2 { color: ##34495e; margin-top: 30px; }
        .metadata { background: ##ecf0f1; padding: 15px; margin: 20px 0; border-radius: 5px; }
        .metadata p { margin: 5px 0; }
        .question { margin: 25px 0; padding: 15px; border-left: 4px solid ##3498db; background: ##f8f9fa; }
        .question-header { font-weight: bold; color: ##2c3e50; margin-bottom: 10px; }
        .options { margin: 10px 0 10px 30px; }
        .answer { margin-top: 10px; padding: 10px; background: ##d4edda; border-left: 4px solid ##28a745; }
        .answer-label { font-weight: bold; color: ##155724; }
        .page-break { page-break-after: always; }
            </style>
</head>
<body>
    <h1>' & exam.title & '</h1>
    
    <div class="metadata">
        <p><strong>Subject:</strong> ' & metadata.subject & '</p>
        <p><strong>Chapter:</strong> ' & metadata.chapter & '</p>
        <p><strong>Difficulty:</strong> ' & metadata.difficulty & '</p>
        <p><strong>Generated:</strong> ' & metadata.generatedAt & '</p>
        <p><strong>Total Points:</strong> ' & exam.totalPoints & '</p>
    </div>
    
    <h2>Questions with Answers</h2>
');
            
            for (var i = 1; i <= arrayLen(exam.questions); i++) {
                var q = exam.questions[i];
                writeOutput('
    <div class="question">
        <div class="question-header">Question ' & q.number & ' (' & q.type & ' - ' & q.points & ' points)</div>
        <p>' & replace(q.question, chr(10), '<br>', 'all') & '</p>
');
                
                if (q.type == "mcq" && structKeyExists(q, "options") && arrayLen(q.options) > 0) {
                    writeOutput('<div class="options">');
                    for (var opt in q.options) {
                        writeOutput('<div>' & opt & '</div>');
                    }
                    writeOutput('</div>');
                }
                
                writeOutput('
        <div class="answer">
            <span class="answer-label">Correct Answer:</span><br>
            ' & replace(q.correctAnswer, chr(10), '<br>', 'all') & '
        </div>
    </div>
');
            }
            
            writeOutput('
</body>
</html>
');
        }
        
        // Generate PDF using cfhtmltopdf
        writeLog(type="information", text="[pdfTool] Generating PDF document using cfhtmltopdf");
        cfhtmltopdf(destination=pdfPath, overwrite=true) {
            writeOutput(pdfContent);
        }
        
        writeLog(type="information", text="[pdfTool] Full exam PDF generated successfully: #pdfPath#");
        return {
            "success": true,
            "message": "PDF generated successfully: pdf/" & pdfFilename,
            "pdfPath": "pdf/" & pdfFilename,
            "examFilename": arguments.examFilename
        };
    }
    
    /**
     * Function tool: Generate PDF for question paper only (without answers - for students) - blank answer spaces for students to fill
     * @param examFilename The exam file name to generate PDF for
     * @return Struct with success status and message
     */
    remote struct function generateQuestionPaperPDF(required string examFilename) {
        writeLog(type="information", text="[pdfTool] generateQuestionPaperPDF called with examFilename: #arguments.examFilename#");
        
        // Load exam data - use absolute path from CFC location
        // Get CFC directory: /workshop/tool/
        var cfcPath = getDirectoryFromPath(getCurrentTemplatePath());
        writeLog(type="information", text="[pdfTool] CFC location: #cfcPath#");
        
        // Go up to workshop directory and then to resources
        // From: /workshop/tool/ -> /workshop/resources/
        var workshopPath = getDirectoryFromPath(removeChars(cfcPath, len(cfcPath), 1)); // Remove trailing slash
        var resourcesPathExpanded = workshopPath & "resources/";
        
        var examFilePath = resourcesPathExpanded & arguments.examFilename;
        
        writeLog(type="information", text="[pdfTool] Workshop path: #workshopPath#");
        writeLog(type="information", text="[pdfTool] Resources path: #resourcesPathExpanded#");
        writeLog(type="information", text="[pdfTool] Looking for exam file at: #examFilePath#");
        
        if (!fileExists(examFilePath)) {
            writeLog(type="error", text="[pdfTool] Exam file not found: #arguments.examFilename#");
            return {
                "success": false,
                "error": "Exam file not found: " & arguments.examFilename,
                "examFilename": arguments.examFilename
            };
        }
        
        writeLog(type="information", text="[pdfTool] Loading exam data from file");
        var examData = deserializeJSON(fileRead(examFilePath));
        var exam = examData.exam;
        var metadata = examData.metadata;
        
        // Create PDF directory if it doesn't exist
        var pdfDir = resourcesPathExpanded & "pdf/";
        if (!directoryExists(pdfDir)) {
            writeLog(type="information", text="[pdfTool] Creating PDF directory: #pdfDir#");
            directoryCreate(pdfDir);
        }
        
        // Generate PDF filename
        var pdfFilename = "question_paper_" & replace(arguments.examFilename, ".json", ".pdf");
        var pdfPath = pdfDir & pdfFilename;
        
        writeLog(type="information", text="[pdfTool] Generating question paper PDF: #pdfFilename#");
        
        // Generate PDF content (without answers)
        savecontent variable="pdfContent" {
            writeOutput('
<!DOCTYPE html>
<html>
<head>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        h1 { color: ##2c3e50; border-bottom: 3px solid ##3498db; padding-bottom: 10px; }
        h2 { color: ##34495e; margin-top: 30px; }
        .metadata { background: ##ecf0f1; padding: 15px; margin: 20px 0; border-radius: 5px; }
        .metadata p { margin: 5px 0; }
        .instructions { background: ##fff3cd; padding: 15px; margin: 20px 0; border-left: 4px solid ##ffc107; }
        .question { margin: 25px 0; padding: 15px; border-left: 4px solid ##3498db; background: ##f8f9fa; }
        .question-header { font-weight: bold; color: ##2c3e50; margin-bottom: 10px; }
        .options { margin: 10px 0 10px 30px; }
        .answer-space { margin-top: 15px; padding: 20px; border: 1px dashed ##999; min-height: 80px; background: white; }
        .answer-label { color: ##666; font-style: italic; }
            </style>
</head>
<body>
    <h1>' & exam.title & '</h1>
    
    <div class="metadata">
        <p><strong>Subject:</strong> ' & metadata.subject & '</p>
        <p><strong>Chapter:</strong> ' & metadata.chapter & '</p>
        <p><strong>Total Points:</strong> ' & exam.totalPoints & '</p>
        <p><strong>Date:</strong> _____________________</p>
        <p><strong>Student Name:</strong> _____________________</p>
    </div>
    
    <div class="instructions">
        <strong>Instructions:</strong>
        <ul>
            <li>Read all questions carefully before answering</li>
            <li>Answer all questions in the space provided</li>
            <li>Show all working for numerical problems</li>
            <li>Total marks: ' & exam.totalPoints & '</li>
        </ul>
    </div>
    
    <h2>Questions</h2>
');
            
            for (var i = 1; i <= arrayLen(exam.questions); i++) {
                var q = exam.questions[i];
                writeOutput('
    <div class="question">
        <div class="question-header">Question ' & q.number & ' [' & q.points & ' marks]</div>
        <p>' & replace(q.question, chr(10), '<br>', 'all') & '</p>
');
                
                if (q.type == "mcq" && structKeyExists(q, "options") && arrayLen(q.options) > 0) {
                    writeOutput('<div class="options">');
                    for (var opt in q.options) {
                        writeOutput('<div>' & opt & '</div>');
                    }
                    writeOutput('</div>');
                }
                
                writeOutput('
        <div class="answer-space">
            <span class="answer-label">Your Answer:</span>
        </div>
    </div>
');
            }
            
            writeOutput('
    <div style="margin-top: 50px; text-align: center; color: ##999;">
        <p>--- End of Exam ---</p>
    </div>
</body>
</html>
');
        }
        
        // Generate PDF using cfhtmltopdf
        writeLog(type="information", text="[pdfTool] Generating PDF document using cfhtmltopdf");
        cfhtmltopdf(destination=pdfPath, overwrite=true) {
            writeOutput(pdfContent);
        }
        
        writeLog(type="information", text="[pdfTool] Question paper PDF generated successfully: #pdfPath#");
        return {
            "success": true,
            "message": "PDF generated successfully: pdf/" & pdfFilename,
            "pdfPath": "pdf/" & pdfFilename,
            "examFilename": arguments.examFilename
        };
    }
    
}

