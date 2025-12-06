component {
    // Application settings
    this.name = "AIWorkshop_" & hash(getCurrentTemplatePath());
    this.sessionManagement = true;
    this.sessionTimeout = createTimeSpan(0, 2, 0, 0); // 2 hours

    function onApplicationStart() {
        // ============================================================================
        // CONFIGURATION: Update these settings before running the workshop
        // ============================================================================
        
        // OpenAI API Key - Get from: https://platform.openai.com/api-keys
        try{
            application.apiKey = server.system.environment["OPENAI_API_KEY"]
        }
        catch(any e){
            // Throw an exception (and stop application) if the variable is not found
            throw(
                type="Application.MissingEnvironmentVariable",
                message="Environment variable 'OPENAI_API_KEY' is not set.",
                extendedInfo="Please ensure the 'OPENAI_API_KEY' environment variable is configured in your system."
            );
        }

        // Default AI Model - Recommended: gpt-4o-mini (fast, cheap, good quality)
        application.defaultModel = "gpt-4o-mini";
        
        // Alternative models you can try:
        // - "gpt-4o" (more capable, higher cost)
        // - "gpt-3.5-turbo" (fastest, lowest cost)
        
        // Default subject for exam generation and grading
        application.defaultSubject = "Class 10 Physics";
        
        // Default curriculum content for exam generation
        application.defaultCurriculumContent = "
CLASS 10 PHYSICS - CHAPTER: LIGHT - REFLECTION AND REFRACTION

Key Concepts:
1. Laws of Reflection: The angle of incidence equals the angle of reflection. The incident ray, reflected ray, and normal all lie in the same plane.

2. Mirror Formula: 1/f = 1/v + 1/u, where f is focal length, v is image distance, u is object distance.

3. Magnification: m = -v/u = h'/h, where h' is image height and h is object height.

4. Refraction: Bending of light when it passes from one medium to another. Refractive index n = c/v = sin(i)/sin(r).

5. Lens Formula: Same as mirror formula. For convex lens, f is positive; for concave lens, f is negative.

6. Power of Lens: P = 1/f (in meters), measured in Diopters (D).
";
        
        return true;
    }

    void function onSessionStart() {
        // Initialize session-scoped chat memory (used in example_03_chat_memory.cfm)
        session.chatMemory = [];
    }

    boolean function onRequestStart(targetPage) {
        // Reload application on URL parameter (for testing)
        if (structKeyExists(url, "reinit")) {
            onApplicationStart();
            onSessionStart();
        }
        return true;
    }
    
    void function onError(exception, eventName) {
        // Simple error handler for workshop demos
        writeOutput("<div style='background: ##ffebee; border: 2px solid ##c62828; padding: 20px; margin: 20px; border-radius: 4px;'>");
        writeOutput("<h2 style='color: ##c62828; margin-top: 0;'>Error in Workshop Demo</h2>");
        writeOutput("<p><strong>Message:</strong> " & EncodeForHTML(exception.message) & "</p>");
        writeOutput("<p><strong>Detail:</strong> " & EncodeForHTML(exception.detail) & "</p>");
        
        if (findNoCase("api", exception.message) || findNoCase("key", exception.message)) {
            writeOutput("<div style='background: ##fff9c4; padding: 15px; margin-top: 15px; border-radius: 4px;'>");
            writeOutput("<p style='margin: 0;'><strong>💡 Tip:</strong> Make sure you've set your OpenAI API key in <code>Application.cfc</code></p>");
            writeOutput("<p style='margin: 10px 0 0 0;'>Current API key value: <code>" & left(application.apiKey, 7) & "...</code></p>");
            writeOutput("</div>");
        }
        writeOutput("</div>");
    }

}










