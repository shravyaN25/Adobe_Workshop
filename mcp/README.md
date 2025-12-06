# MCP (Model Context Protocol) Integration

This folder demonstrates **AI-orchestrated tool calling via MCP** used in the workshop's advanced grading features.

## Overview

The Model Context Protocol (MCP) provides a standardized way for AI to call external tools. This implementation demonstrates:
- AI service configured with MCP client
- AI automatically deciding when to call tools
- HTTP-based MCP server/client communication
- Integration with workshop grading workflow

## Files

### `resultStorageServer.cfm`
MCP server that exposes the result storage functionality.

**Implementation:**
- Uses `mcpServerBuilder()` to create HTTP-accessible server
- Auto-discovers tools from `workshop.tool.resultStorageTool`
- Handles tool execution automatically via MCP framework

**Exposed Tools:**
- `storeGradingResults(studentName, examFilename, gradingResults, finalScore)` - Store exam grading results to file

### `standaloneDemo.cfm` ⭐
**Complete, self-sufficient MCP demonstration** showing:
- Sample grading data (hardcoded)
- MCP client initialization with HTTP transport
- AI service configured with MCP tools
- AI automatically calling tools based on natural language prompt
- Complete workflow from prompt to file storage
- Visual architecture diagram and step-by-step explanation

**Visit:** `http://localhost:8500/workshop/mcp/standaloneDemo.cfm`

**Purpose:** Validates MCP infrastructure works correctly before integration into workshop.

## Architecture

```
API Endpoint (grade-all-solution.cfm)
    ↓
AI Service (configured with MCP tools)
    ↓ [AI decides to call tool based on prompt]
MCP Client (built with mcpClientBuilder)
    ↓ [HTTP Transport to MCP Server]
MCP Server (resultStorageServer.cfm)
    ↓ [Auto-discovers and executes]
Tool CFC (resultStorageTool.cfc)
    ↓
File System (resources/result/grading_result_*.json)
```

**Key Components:**
- **AI Service**: Configured with MCP client, decides when to call tools
- **MCP Client**: Built using `mcpClientBuilder()` with HTTP transport
- **MCP Server**: HTTP-accessible server that exposes tools
- **Tool CFC**: Standard CFC with `remote struct function` and javadoc annotations
- **Framework**: ColdFusion MCP framework handles discovery and execution

## Usage Example (AI-Orchestrated)

```cfscript
// Build MCP transport
transport = McpTransportBuilder('http')
    .url('http://localhost:8500/workshop/mcp/resultStorageServer.cfm')
    .build();

// Build MCP client
mcpClient = mcpClientBuilder(transport)
    .name('workshop-result-storage-client')
    .version('1.0.0')
    .build();

// Configure AI service with MCP tools
aiService = getAiService({
    CHATMODEL: chatModel,
    TOOLS: [{ MCPCLIENT: mcpClient }],
    CHATMEMORY: { MAXMESSAGES: 100 }
});

// Set system message
aiService.systemMessage("You are a storage assistant with access to MCP tools...");

// AI automatically calls the appropriate tool based on user request
response = aiService.chat("Store the grading results for student John_Doe...");
```

**How It Works:**
1. User makes natural language request to AI
2. AI analyzes request and decides to call `storeGradingResults` tool
3. MCP Client sends HTTP request to MCP Server
4. MCP Server auto-discovers and executes `resultStorageTool.storeGradingResults()`
5. Tool saves results to file and returns success
6. Response flows back through server → client → AI → user

## Benefits

1. **AI-Orchestrated** - AI decides when and how to call tools based on context
2. **Decoupling** - Tool logic separated from AI service configuration
3. **Standardization** - Uses MCP protocol for tool discovery and execution
4. **HTTP Transport** - Server can be local or remote
5. **Auto-Discovery** - Tools automatically discovered from CFC javadoc annotations
6. **Extensibility** - Easy to add more tools to the server

## Workshop Integration

### Where MCP is Used

1. **`grade-all-solution.cfm`**: After grading completes, AI with MCP tools stores results
2. **`store-results-mcp-solution.cfm`**: Demonstrates AI calling MCP storage tool
3. **`standaloneDemo.cfm`**: Complete isolated demo for teaching/validation

### Integration Status
- ✅ MCP server fully implemented
- ✅ MCP client integrated into grading workflow
- ✅ AI service configured with MCP tools
- ✅ HTTP transport working correctly
- ✅ Tool auto-discovery from CFC working
- ✅ End-to-end workflow validated

## Workshop Teaching Flow

1. **Foundation**: Examples 1-4 teach LLM basics
2. **Core Workshops**: Build exam generation and grading (basic)
3. **Advanced Features**: 
   - Workshop 1 Advanced: PDF generation with function tools
   - Workshop 2 Advanced: Result storage with MCP tools ← **Uses this MCP infrastructure**
4. **Standalone Demo**: Shows complete MCP workflow in isolation

