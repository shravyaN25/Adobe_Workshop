<cfscript>
/**
 * Example 2: AI Service Basics
 * Demonstrates: Plain string, chatRequest struct, system messages
 */

writeOutput("<h1>Example 2: AI Service Basics</h1>");

// Setup
chatModelConfig = {
    PROVIDER : "openAi",
    APIKEY : application.apiKey,  // Set in Application.cfc
    MODELNAME : application.defaultModel
};

chatModel = getChatModel(chatModelConfig);

aiServiceConfig = {
    CHATMODEL : chatModel
};

aiService = getAiService(aiServiceConfig);

// Method 1: Plain string
writeOutput("<h2>1. Plain String</h2>");
response1 = aiService.chat("What is the capital of Japan?");
writeDump(var=response1.message);

writeOutput("<hr>");

// Method 2: chatRequest struct
writeOutput("<h2>2. chatRequest Struct</h2>");
chatRequest = {
    SYSTEMMESSAGE : "You are a poet. Reply in 2 lines.",
    USERMESSAGE : { MESSAGE : "Tell me about the ocean." }
};
response2 = aiService.chat(chatRequest);
writeDump(var=response2.message);

writeOutput("<hr>");

// Method 3: System message via function
writeOutput("<h2>3. systemMessage() Function</h2>");
aiService.systemMessage("You are a scientist. Be concise.");
response3 = aiService.chat("Why is the sky blue?");
writeDump(var=response3.message);

writeOutput("<hr>");

// Method 4: Override system message
writeOutput("<h2>4. Override System Message</h2>");
chatRequest2 = {
    SYSTEMMESSAGE : "You are a pirate. Use pirate speak.",
    USERMESSAGE : { MESSAGE : "What is gravity?" }
};
response4 = aiService.chat(chatRequest2);
writeDump(var=response4.message);

</cfscript>

