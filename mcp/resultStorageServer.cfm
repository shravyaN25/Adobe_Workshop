<cfscript>
    /**
    * Result Storage MCP Server
    * Exposes workshop.tool.resultStorageTool via MCP protocol
    */

    // Initialize capabilities - we only need tools for this server
    serverConfig = {
        serverInfo: {
            name: "Workshop MCP Server",
            version: "1.0.0"
        },
        capabilities: {
            tools: true,
            prompts: false,
            resources: false
        },
        tools: [
            { cfc: "workshop.tool.resultStorageTool" }
        ],
        cfcCaching: true
    };
    application.resultStorageMcpServer = createMcpServer(serverConfig)

    // Handle request and write response automatically
    application.resultStorageMcpServer.handleRequestAndWriteResponse();
</cfscript>



