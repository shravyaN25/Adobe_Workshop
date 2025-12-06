<cfscript>
/**
 * Example 1: Simple Chat Model (Stateless)
 * Demonstrates: getChatModel() for single, independent queries
 */

writeOutput("<h1>Example 1: Simple Chat Model</h1>");

// Create chat model
chatModelConfig = {
    PROVIDER : "openAi",
    APIKEY : application.apiKey,  // Set in Application.cfc
    MODELNAME : application.defaultModel
};

chatModel = getChatModel(chatModelConfig);

// Query 1
response1 = chatModel.chat("What is the capital of France?");
writeDump(var=response1, label="Query 1");

writeOutput("<hr>");

// Query 2 - No memory of previous query
response2 = chatModel.chat("What was my previous question?");
writeDump(var=response2, label="Query 2 - No Memory");

writeOutput("<p><strong>Note:</strong> Each call is stateless. For memory, use getAiService() (Example 2+)</p>");

</cfscript>

