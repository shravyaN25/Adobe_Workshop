<cfscript>
/**
 * API Endpoint: Configuration
 * Returns application configuration as JSON for use by HTML pages
 * This allows HTML files to remain static while getting dynamic config values
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

// Return application configuration
config = {
    "defaultSubject": application.defaultSubject,
    "defaultChapter": "Light - Reflection and Refraction",
    "defaultDifficulty": "medium"
};

writeOutput(serializeJSON(config));
</cfscript>

