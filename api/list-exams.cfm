<cfscript>
/**
 * API Endpoint: List All Generated Exams
 * Returns: JSON response with list of exam files
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    resourcesPath = expandPath("../resources/");
    
    // Get all JSON files in resources folder
    examFiles = [];
    
    if (directoryExists(resourcesPath)) {
        files = directoryList(resourcesPath, false, "query", "exam_*.json");
        
        for (row in files) {
            if (row.type == "File") {
                // Read file to get metadata
                try {
                    fileContent = fileRead(resourcesPath & row.name);
                    examData = deserializeJSON(fileContent);
                    
                    examFiles.append({
                        "filename": row.name,
                        "generatedAt": examData.metadata.generatedAt ?: "Unknown",
                        "subject": examData.metadata.subject ?: "Unknown",
                        "chapter": examData.metadata.chapter ?: "Unknown",
                        "difficulty": examData.metadata.difficulty ?: "Unknown",
                        "title": examData.exam.title ?: "Untitled",
                        "questionCount": arrayLen(examData.exam.questions ?: [])
                    });
                } catch (any e) {
                    // Skip files that can't be read, but log for debugging
                    examFiles.append({
                        "filename": row.name,
                        "generatedAt": "Error",
                        "subject": "Error reading file",
                        "chapter": e.message,
                        "difficulty": "unknown",
                        "title": "Error",
                        "questionCount": 0
                    });
                }
            }
        }
    } else {
        // Directory doesn't exist
        return writeOutput(serializeJSON({
            success: true,
            exams: [],
            count: 0,
            message: "Resources directory does not exist yet. Generate an exam first."
        }));
    }
    
    // Check if questionspaper.json exists and add it to the list
    questionsPaperPath = resourcesPath & "questionspaper.json";
    if (fileExists(questionsPaperPath)) {
        try {
            fileContent = fileRead(questionsPaperPath);
            examData = deserializeJSON(fileContent);
            
            // Only add if it's not already in the list (check by filename in metadata)
            hasMatchingFile = false;
            if (structKeyExists(examData.metadata, "filename")) {
                for (exam in examFiles) {
                    if (exam.filename == examData.metadata.filename) {
                        hasMatchingFile = true;
                        break;
                    }
                }
            }
            
            // If no matching timestamped file exists, add questionspaper.json as a separate entry
            if (!hasMatchingFile) {
                examFiles.append({
                    "filename": "questionspaper.json",
                    "generatedAt": examData.metadata.generatedAt ?: "Unknown",
                    "subject": examData.metadata.subject ?: "Unknown",
                    "chapter": examData.metadata.chapter ?: "Unknown",
                    "difficulty": examData.metadata.difficulty ?: "Unknown",
                    "title": examData.exam.title ?: "Untitled",
                    "questionCount": arrayLen(examData.exam.questions ?: [])
                });
            }
        } catch (any e) {
            // Skip if can't read
        }
    }
    
    // Sort by generated date (newest first)
    examFiles.sort(function(a, b) {
        return compare(b.filename, a.filename);
    });
    
    // Return success response
    result = {
        "success": true,
        "exams": examFiles,
        "count": arrayLen(examFiles)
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

