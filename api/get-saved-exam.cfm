<cfscript>
/**
 * API Endpoint: Get Saved Exam
 * Returns the exam saved in resources/questionspaper.json from Workshop 1
 * Returns: JSON response with exam questions
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Check if exam file exists
    examFilePath = expandPath("../resources/questionspaper.json");
    
    if (!fileExists(examFilePath)) {
        result = {
            "success": false,
            "error": "No exam found. Please generate an exam first in Workshop 1.",
            "needsGeneration": true
        };
        writeOutput(serializeJSON(result));
        abort;
    }
    
    // Read the exam file
    examFileContent = fileRead(examFilePath);
    savedExam = deserializeJSON(examFileContent);
    
    // Return the saved exam
    result = {
        "success": true,
        "data": {
            "exam": savedExam.exam,
            "generatedAt": savedExam.metadata.generatedAt,
            "metadata": savedExam.metadata
        }
    };
    
    writeOutput(serializeJSON(result));
    
} catch (any e) {
    // Return error response
    result = {
        "success": false,
        "error": e.message,
        "detail": structKeyExists(e, "detail") ? e.detail : "",
        "needsGeneration": true
    };
    
    writeOutput(serializeJSON(result));
}
</cfscript>

