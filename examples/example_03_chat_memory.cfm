<cfscript>
/**
 * Example 3: Chat Memory
 * Demonstrates: Global vs per-user memory
 */

writeOutput("<h1>Example 3: Chat Memory</h1>");

chatModelConfig = {
    PROVIDER : "openAi",
    APIKEY : application.apiKey,  // Set in Application.cfc
    MODELNAME : application.defaultModel
};

chatModel = getChatModel(chatModelConfig);

// A. Global Memory
writeOutput("<h2>A. Global Memory</h2>");
aiServiceConfig1 = {
    CHATMODEL : chatModel,
    CHATMEMORY : { MAXMESSAGES : 20 }
};

aiService1 = getAiService(aiServiceConfig1);
response1 = aiService1.chat("My name is Alice and I live in Paris.");
writeDump(var=response1.message, label="Message 1");
writeOutput("<hr>");

response2 = aiService1.chat("What is my name and where do I live?");
writeDump(var=response2.message, label="Message 2 - Should remember");

writeOutput("<hr>");

// B. Per-User Memory
writeOutput("<h2>B. Per-User Memory</h2>");
aiServiceConfig2 = {
    CHATMODEL : chatModel,
    CHATMEMORY : { 
        MAXMESSAGES : 20,
        PERUSER : true
    }
};

aiService2 = getAiService(aiServiceConfig2);

response3 = aiService2.chat("My favorite color is blue.", "user1");
writeDump(var=response3.message, label="User1");
writeOutput("<hr>");

response4 = aiService2.chat("My favorite color is red.", "user2");
writeDump(var=response4.message, label="User2");
writeOutput("<hr>");

response5 = aiService2.chat("What is my favorite color?", "user1");
writeDump(var=response5.message, label="User1 recall - blue");
writeOutput("<hr>");

response6 = aiService2.chat("What is my favorite color?", "user2");
writeDump(var=response6.message, label="User2 recall - red");
writeOutput("<hr>");

writeOutput("<p><strong>Note:</strong> Memory is in RAM. For persistence, see Example 4</p>");

</cfscript>

