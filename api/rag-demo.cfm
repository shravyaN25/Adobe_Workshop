<cfscript>
/**
 * API Endpoint: RAG Demo (Optional Workshop 4)
 * Demonstrates Retrieval-Augmented Generation concept
 * Returns: JSON response
 * 
 * NOTE: This is a SIMPLIFIED demo. Production RAG would use:
 * - Vector database (Pinecone, Weaviate, etc.)
 * - Real embeddings for semantic search
 * - Chunking strategies
 * - Metadata filtering
 */

// Set JSON content type
cfheader(name="Content-Type", value="application/json");

try {
    // Get form parameters
    param name="form.query" default="Create questions about reflection in mirrors";
    
    // Simulate document knowledge base
    documents = [
        {
            "id": "DOC001",
            "title": "Laws of Reflection",
            "content": "Mirror formula: 1/f = 1/v + 1/u. Laws of reflection state angle of incidence equals angle of reflection. Magnification: m = -v/u = h'/h. Sign convention: distances measured from pole.",
            "source": "Physics_Textbook_Ch10.pdf",
            "relevance": 0.95
        },
        {
            "id": "DOC002",
            "title": "Refraction Laws",
            "content": "Refraction is bending of light when passing from one medium to another. Refractive index n = c/v. Snell's law: n1 sin i = n2 sin r. Total internal reflection occurs when light moves from denser to rarer medium.",
            "source": "Physics_Textbook_Ch10.pdf",
            "relevance": 0.78
        },
        {
            "id": "DOC003",
            "title": "Lenses and Applications",
            "content": "Lens formula: 1/f = 1/v - 1/u. Power P = 1/f (in meters), in Diopters. Convex lens converges, concave lens diverges. Applications: cameras, microscopes, spectacles.",
            "source": "Physics_Textbook_Ch11.pdf",
            "relevance": 0.65
        }
    ];
    
    // Simulate semantic search (in production, this would query vector DB)
    // For demo, we'll use top 2 most relevant documents
    retrievedDocs = [];
    for (i = 1; i <= min(2, arrayLen(documents)); i++) {
        arrayAppend(retrievedDocs, documents[i]);
    }
    
    // Configure AI
    chatModelConfig = {
        PROVIDER : "openAi",
        APIKEY : application.apiKey,
        MODELNAME : application.defaultModel
    };
    
    chatModel = getChatModel(chatModelConfig);
    aiServiceConfig = { CHATMODEL : chatModel };
    aiService = getAiService(aiServiceConfig);
    
    // Build RAG prompt with retrieved context
    contextText = "";
    for (doc in retrievedDocs) {
        contextText &= "
[Source: #doc.source# - Relevance: #numberFormat(doc.relevance * 100, '0')#%]
#doc.content#
";
    }
    
    systemPrompt = "
You are a #application.defaultSubject# teacher. You MUST base your questions ONLY on the context provided below.

CONTEXT FROM CURRICULUM:
#contextText#

Generate exam questions based ONLY on the information in the context above. 
Include citations showing which source each question came from.

Return JSON format (ONLY JSON, no markdown):
{
  ""examTitle"": ""string"",
  ""questions"": [
    {
      ""number"": 1,
      ""question"": ""question text"",
      ""type"": ""mcq or numerical or subjective"",
      ""points"": 10,
      ""citation"": ""which source this question is based on""
    }
  ],
  ""sourcesUsed"": [""list of sources referenced""]
}
";
    
    // Generate exam with RAG using both system and user messages
    chatRequest = {
        SYSTEMMESSAGE : systemPrompt,
        USERMESSAGE : { MESSAGE : form.query }
    };
    
    response = aiService.chat(chatRequest);
    
    // Parse response
    examData = deserializeJSON(preserveSingleQuotes(response.message));
    
    // Prepare result with citations
    result = {
        "success": true,
        "data": {
            "response": response.message,
            "exam": examData,
            "citations": retrievedDocs,
            "query": form.query
        }
    };
    
    writeOutput(serializeJSON(result));
    
} catch (any e) {
    // Return error response
    result = {
        "success": false,
        "error": e.message,
        "detail": structKeyExists(e, "detail") ? e.detail : ""
    };
    
    writeOutput(serializeJSON(result));
}
</cfscript>

