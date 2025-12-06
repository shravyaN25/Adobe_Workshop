<cfscript>
/**
 * API Endpoint: Generate PDF for Exam
 * Calls PDF generation tools to create exam PDFs
 * Returns: JSON response
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Get parameters
    param name="url.examFilename" default="";
    param name="url.type" default="full"; // 'full' or 'questions'
    
    writeLog(type="information", text="[generate-pdf.cfm] Called with examFilename: #url.examFilename#, type: #url.type#");
    
    if (len(trim(url.examFilename)) == 0) {
        throw(message="Exam filename is required", type="validation");
    }
    
    // Create PDF tool instance
    // Use full dot-notation path from webroot: workshop.tool.pdfTool
    pdfTool = createObject("component", "workshop.tool.pdfTool");
    
    writeLog(type="information", text="[generate-pdf.cfm] pdfTool component created successfully");
    
    // Generate PDF based on type
    if (url.type == "questions") {
        writeLog(type="information", text="[generate-pdf.cfm] Calling generateQuestionPaperPDF");
        result = pdfTool.generateQuestionPaperPDF(url.examFilename);
    } else {
        writeLog(type="information", text="[generate-pdf.cfm] Calling generateFullExamPDF");
        result = pdfTool.generateFullExamPDF(url.examFilename);
    }
    
    writeLog(type="information", text="[generate-pdf.cfm] PDF tool returned: #serializeJSON(result)#");
    
    // Check if generation was successful (result is now a struct)
    if (isStruct(result) && structKeyExists(result, "success") && result.success) {
        writeOutput(serializeJSON({
            "success": true,
            "message": result.message,
            "pdfPath": result.pdfPath,
            "pdfType": url.type
        }));
    } else {
        writeOutput(serializeJSON({
            "success": false,
            "error": structKeyExists(result, "error") ? result.error : "Unknown error occurred"
        }));
    }
    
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

