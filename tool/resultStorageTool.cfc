component {
    
    /**
     * Function tool: Store grading results including student name, all feedbacks and final score to a JSON file
     * @param studentName The name of the student taking the exam
     * @param examFilename The exam filename being graded (e.g., exam_20251125_201932.json)
     * @param gradingResults Array of grading results with feedback for each question
     * @param finalScore The final score summary (e.g., "48/60 (80%)")
     * @return Struct with success status and message
     */
    remote struct function storeGradingResults(
        required string studentName,
        required string examFilename, 
        required string gradingResults,
        required string finalScore
    ) {
        writeLog(type="information", text="[resultStorageTool] storeGradingResults called for student: #arguments.studentName#, exam: #arguments.examFilename#");
        
        try {
            // Get CFC directory and build path to resources/result
            var cfcPath = getDirectoryFromPath(getCurrentTemplatePath());
            var workshopPath = getDirectoryFromPath(removeChars(cfcPath, len(cfcPath), 1));
            var resultPath = workshopPath & "resources/result/";
            
            writeLog(type="information", text="[resultStorageTool] Result path: #resultPath#");
            
            // Create result directory if it doesn't exist
            if (!directoryExists(resultPath)) {
                writeLog(type="information", text="[resultStorageTool] Creating result directory");
                directoryCreate(resultPath);
            }
            
            // Sanitize student name for use in filename
            var safeStudentName = reReplace(arguments.studentName, "[^a-zA-Z0-9_-]", "_", "all");
            
            // Generate timestamped filename with student name
            var timestamp = dateFormat(now(), "yyyymmdd") & "_" & timeFormat(now(), "HHmmss");
            var resultFilename = "grading_result_" & safeStudentName & "_" & replace(arguments.examFilename, ".json", "") & "_" & timestamp & ".json";
            var resultFilePath = resultPath & resultFilename;
            
            writeLog(type="information", text="[resultStorageTool] Saving to: #resultFilePath#");
            
            // Parse gradingResults if it's a JSON string
            var parsedResults = arguments.gradingResults;
            if (isJSON(arguments.gradingResults)) {
                parsedResults = deserializeJSON(arguments.gradingResults);
            }
            
            // Build result structure
            var resultData = {
                "studentName": arguments.studentName,
                "examFilename": arguments.examFilename,
                "gradedAt": dateFormat(now(), "yyyy-mm-dd") & " " & timeFormat(now(), "HH:mm:ss"),
                "finalScore": arguments.finalScore,
                "gradingResults": parsedResults,
                "metadata": {
                    "timestamp": timestamp,
                    "totalQuestions": isArray(parsedResults) ? arrayLen(parsedResults) : 0
                }
            };
            
            // Write to file
            fileWrite(resultFilePath, serializeJSON(resultData));
            
            writeLog(type="information", text="[resultStorageTool] Grading results saved successfully");
            
            return {
                "success": true,
                "message": "Grading results saved successfully to: result/" & resultFilename,
                "filename": resultFilename,
                "path": "result/" & resultFilename
            };
            
        } catch (any e) {
            writeLog(type="error", text="[resultStorageTool] Error saving results: #e.message#");
            return {
                "success": false,
                "error": "Failed to save grading results: " & e.message
            };
        }
    }
    
}

