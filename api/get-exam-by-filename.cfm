<cfscript>
/**
 * API Endpoint: Get Exam by Filename
 * Returns: JSON response with exam data
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Get filename parameter
    param name="url.filename" default="";
    
    if (len(trim(url.filename)) == 0) {
        throw(message="Filename parameter is required", type="validation");
    }
    
    // Security: Only allow exam_*.json or questionspaper.json files
    if (!reFindNoCase("^exam_\d{8}_\d{6}\.json$", url.filename) && url.filename != "questionspaper.json") {
        throw(message="Invalid filename format: #url.filename#. Expected format: exam_YYYYMMDD_HHMMSS.json or questionspaper.json", type="validation");
    }
    
    examFilePath = expandPath("../resources/#url.filename#");
    
    if (fileExists(examFilePath)) {
        // Read the content of the file
        fileContent = fileRead(examFilePath);
        // Deserialize the JSON content
        examData = deserializeJSON(fileContent);
        
        // Return the exam data
        writeOutput(serializeJSON({
            success: true,
            data: examData,
            message: "Exam loaded successfully from #url.filename#"
        }));
    } else {
        // No exam file found
        writeOutput(serializeJSON({
            success: false,
            message: "Exam file not found at path: #examFilePath#"
        }));
    }
} catch (any e) {
    // Handle any errors
    writeOutput(serializeJSON({
        success: false,
        error: e.message,
        detail: e.detail ?: "",
        type: e.type ?: "Unknown",
        message: "Error: " & e.message
    }));
}
</cfscript>

