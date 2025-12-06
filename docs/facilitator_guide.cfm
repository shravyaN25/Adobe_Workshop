<cfscript>
// Extract subject name from application.defaultSubject (e.g., "Class 10 Physics" -> "Physics")
subjectParts = listToArray(application.defaultSubject, " ");
subjectName = subjectParts[arrayLen(subjectParts)]; // Gets last word (e.g., "Physics")
</cfscript>
<!DOCTYPE html>
<html>
<head>
    <title>Workshop Facilitator Guide</title>
    <link rel="stylesheet" href="workshop.css">
</head>
<body>
    <div class="container">
        <h1>Workshop Facilitator Guide</h1>
        <p><strong>Beyond Manual Grading: Build an AI-Powered Exam Generation and Grading System for ColdFusion Devs</strong></p>
        <p style="color: #555; margin: 15px 0;">
            Educational assessment is evolving, and AI is leading the transformation. This workshop teaches ColdFusion developers to build intelligent exam generation and grading systems using Large Language Models. You'll discover how to automate the entire assessment lifecycle: generating pedagogically sound questions across multiple formats (MCQs, numerical problems, subjective questions), implementing fair and consistent AI-powered grading with detailed feedback, and extending functionality using function tools for tasks like PDF generation, exam storage, and bulk grading. No AI experience needed—we start with LLM fundamentals and progress through structured prompting, JSON output validation, and error handling. Leave with practical skills and adaptable code that can dramatically reduce assessment workload while maintaining quality standards.
        </p>
        <p><em>Duration: 2 hours | Audience: Developers new to LLMs</em></p>

        <h2>Hands-On Workshop Format</h2>

        <div class="critical">
            <h3>Important: This is a Code-Along Workshop</h3>
            <p>Attendees will <strong>write code</strong> in starter files with TODO placeholders, not just watch demos.</p>
            <ul>
                <li><strong>Starter files:</strong> workshop_01_starter.cfm, workshop_02_starter.cfm (attendees code here)</li>
                <li><strong>Solution files:</strong> workshop_01_solution.cfm, workshop_02_solution.cfm (you show these)</li>
                <li><strong>Content file:</strong> curriculum_content.cfm (project for copy-paste)</li>
            </ul>
        </div>

        <div class="card">
            <h3>How to Run Hands-On Sessions</h3>
            
            <h4>Setup (Before Workshop):</h4>
            <ol>
                <li><strong>Dual screens:</strong> One for your solution code, one for attendee screen share</li>
                <li><strong>Open tabs:</strong>
                    <ul>
                        <li>curriculum_content.cfm (for copy-paste snippets)</li>
                        <li>workshop_01_solution.cfm (your reference)</li>
                        <li>workshop_01_starter.cfm (to show attendees)</li>
                    </ul>
                </li>
                <li><strong>Have attendees open:</strong> workshop_01_starter.cfm in their local environment</li>
                <li><strong>Provide:</strong> API key (shared or individual)</li>
            </ol>

            <h4>Delivery Pattern (Per TODO Section):</h4>
            <ol>
                <li><strong>Explain (2 min):</strong> What we're building in this TODO</li>
                <li><strong>Show (1 min):</strong> Project the curriculum_content.cfm or solution code</li>
                <li><strong>Code (5 min):</strong> Attendees type in starter file, you circulate/help</li>
                <li><strong>Verify (1 min):</strong> Everyone runs code, checks checkpoint message</li>
                <li><strong>Troubleshoot (1 min):</strong> Address common errors</li>
            </ol>

            <h4>Pacing Tips:</h4>
            <ul>
                <li><strong>Type slowly:</strong> Attendees need time to follow</li>
                <li><strong>Narrate:</strong> "Now I'm adding PROVIDER with value openAi..."</li>
                <li><strong>Pause:</strong> "Everyone caught up? Anyone stuck?"</li>
                <li><strong>Use curriculum_content.cfm:</strong> For long strings, project for copy-paste</li>
                <li><strong>Show errors:</strong> If someone hits an error, show how to fix it</li>
            </ul>
        </div>

        <div class="tip">
            <h3>Managing Different Speeds</h3>
            <ul>
                <li><strong>Fast finishers:</strong> "Try changing difficulty to 'hard' and see what happens"</li>
                <li><strong>Stuck attendees:</strong> "Peek at the solution file for this TODO"</li>
                <li><strong>Way behind:</strong> "Copy the solution code for this section, we'll explain as we go"</li>
            </ul>
        </div>

        <h2>Workshop Philosophy</h2>

        <div class="card">
            <h3>Core Principles</h3>
            <ul>
                <li><strong>"Show the Magic First":</strong> Demo the finished product in the first 5 minutes to hook them</li>
                <li><strong>"Simple to Complex":</strong> Start with hardcoded strings, end with RAG - gradual complexity</li>
                <li><strong>"Business ROI Always":</strong> Every feature = time saved or money earned</li>
                <li><strong>"Hands-on Over Theory":</strong> 70% live coding, 30% explanation</li>
                <li><strong>"Fail Gracefully":</strong> Expect API errors - have backup screenshots</li>
            </ul>
        </div>

        <div class="card">
            <h3>Target Audience Assumptions</h3>
            <ul>
                <li>ColdFusion developers (comfortable with CFML)</li>
                <li>No prior LLM experience required</li>
                <li>Familiar with REST APIs and JSON</li>
                <li>Interested in automation and efficiency</li>
            </ul>
        </div>

        <h2>Detailed Timing Breakdown</h2>

        <table>
            <tr>
                <th>Phase</th>
                <th>Time</th>
                <th>LLM Learning</th>
                <th>Business Value</th>
            </tr>
            <tr>
                <td>Phase 1: Foundation</td>
                <td>30 min</td>
                <td>High (stateless, memory, system prompts)</td>
                <td>Hook with ROI</td>
            </tr>
            <tr>
                <td>Phase 2: Exam Builder</td>
                <td>40 min</td>
                <td>Medium (structured output, tools)</td>
                <td>High (demo works!)</td>
            </tr>
            <tr>
                <td>Phase 3: RAG</td>
                <td>25 min</td>
                <td>Low (advanced concept)</td>
                <td>High (scalability)</td>
            </tr>
            <tr>
                <td>Phase 4: Production</td>
                <td>15 min</td>
                <td>Low (architecture)</td>
                <td>High (real-world concerns)</td>
            </tr>
            <tr>
                <td>Phase 5: Wrap-up</td>
                <td>10 min</td>
                <td>-</td>
                <td>Call to action</td>
            </tr>
        </table>

        <div class="note">
            <h3>Time Management Tips</h3>
            <ul>
                <li><strong>Flexible Module:</strong> Workshop 3 (Tools) can be skipped if running behind - it's the most advanced concept</li>
                <li><strong>RAG is Optional:</strong> If audience is struggling with basics, spend more time on Workshops 1-2 and just <em>explain</em> RAG conceptually</li>
                <li><strong>Buffer Time:</strong> Plan for 5-10 min of unplanned Q&A throughout</li>
            </ul>
        </div>

        <h2>Phase-by-Phase Facilitator Notes</h2>

        <!-- Phase 1 -->
        <h3>Phase 1: Foundation & Hook (30 min)</h3>

        <div class="card">
            <h4>Segment 1.1: Introduction & Business Problem (10 min)</h4>
            
            <div class="script">
                <strong>Opening Script:</strong><br><br>
                "Welcome! Today we're building something practical: an AI system that generates training exams and grades them automatically. 
                But first, let me show you what we'll have built by the end..."<br><br>
                [Run pre-built demo: Generate 5-question exam, show student submission, show AI grading]<br><br>
                "That took 30 seconds. Manually, this would take 6 hours. Let's see how we built it."
            </div>

            <div class="info">
                <h4>Key Talking Points:</h4>
                <ul>
                    <li><strong>Educational Context:</strong> "Greenwood High School has 1,000 students across all grades. Teachers spend hours grading. Manual process is unsustainable."</li>
                    <li><strong>ROI Calculation:</strong>
                        <ul>
                            <li>Current: 4 hours exam creation + 2 hours grading per batch</li>
                            <li>With AI: 2 minutes total</li>
                            <li>Time saved: 95%+</li>
                            <li>Yearly savings: $50,000+ in labor costs</li>
                        </ul>
                    </li>
                    <li><strong>Engagement:</strong> "Show of hands - who manually creates training content or assessments?" (validate pain point)</li>
                </ul>
            </div>

            <div class="tip">
                <strong>Pro Tip:</strong> Have backup screenshots of the demo in case OpenAI API is slow. The hook is critical - don't lose momentum here!
            </div>
        </div>

        <div class="card">
            <h4>Segment 1.2: LLM Basics - Interactive (20 min)</h4>

            <div class="info">
                <h4>Learning Objectives:</h4>
                <ul>
                    <li>What is a Large Language Model (in plain English)</li>
                    <li>Stateless vs stateful conversations</li>
                    <li>How system messages control behavior</li>
                    <li>When to use getChatModel() vs getAiService()</li>
                </ul>
            </div>

            <div class="script">
                <strong>Demo Script:</strong><br><br>
                <strong>1. Example 1 - Simple Model (5 min)</strong><br>
                "Let's start simple. Here's a stateless chat model..."<br>
                [Run example_01_simple_model.cfm]<br>
                "Notice: It doesn't remember the first question. Each call is independent. This is like making separate API calls."<br><br>
                
                <strong>Audience Participation:</strong> "What question should we ask?" [Take 1-2 suggestions, run them live]<br><br>

                <strong>2. Example 2 - AI Service (8 min)</strong><br>
                "Now let's add structure. System messages let us control the AI's behavior..."<br>
                [Run example_02_aiservice_basics.cfm]<br>
                "See how it becomes a poet? A scientist? A pirate? Same model, different instructions."<br><br>
                
                <strong>Application Example:</strong> "For our exam generator, we'll use: 'You are a <cfoutput>#application.defaultSubject#</cfoutput> teacher.'"<br><br>

                <strong>3. Example 3 - Memory (7 min)</strong><br>
                "For conversations that need context, we add memory..."<br>
                [Run example_03_chat_memory.cfm]<br>
                "Global memory vs per-user memory - critical for multi-tenant systems."<br><br>
                
                <strong>Business Tie-in:</strong> "If a student asks clarifying questions during the exam, memory helps maintain context."
            </div>

            <div class="note">
                <h4> Common Questions to Expect:</h4>
                <ul>
                    <li><strong>"How much does this cost?"</strong> GPT-4o-mini: ~$0.15 per 1M input tokens. For 100 exams: ~$2-5</li>
                    <li><strong>"What if it hallucinates?"</strong> We'll address validation and rubrics in Phase 2</li>
                    <li><strong>"Can we use our own models?"</strong> Yes! Works with Azure OpenAI, Anthropic, local models</li>
                </ul>
            </div>

            <div class="tip">
                <strong>Pacing Check:</strong> You should be at 30 minutes total now. If behind, skip the per-user memory part of Example 3.
            </div>
        </div>

        <!-- Phase 2 -->
        <h3>Phase 2: Building the Exam Generator (40 min)</h3>

        <div class="card">
            <h4>Segment 2.1: Structured Exam Generation (10 min)</h4>

            <div class="script">
                <strong>Transition Script:</strong><br><br>
                "Okay, you've seen the basics. Now let's build something real. Our first challenge: 
                We need the LLM to return data we can use in code, not just prose."<br><br>
                
                [Open workshop_01_structured_exam.cfm in editor]<br><br>
                
                "Notice three key things:"<br>
                1. <strong>System Prompt:</strong> "We define the exact JSON structure we want"<br>
                2. <strong>Hardcoded Content:</strong> "No RAG yet - just a string with our training material"<br>
                3. <strong>Error Handling:</strong> "We wrap JSON parsing in try/catch because LLMs aren't perfect"<br><br>
                
                [Run the demo]<br><br>
                
                "See? A valid exam with questions, points, correct answers. Ready to store in a database."
            </div>

            <div class="info">
                <h4>Key Concepts to Emphasize:</h4>
                <ul>
                    <li><strong>Structured Prompting:</strong> "The more specific your prompt, the more reliable the output"</li>
                    <li><strong>JSON Schema:</strong> "We're essentially defining a contract with the LLM"</li>
                    <li><strong>Business Logic:</strong> "Points allocation, question types - we control this, not the AI"</li>
                    <li><strong>Why No RAG Yet:</strong> "For 1-2 documents, hardcoding is simpler and faster to implement"</li>
                </ul>
            </div>

            <div class="tip">
                <strong>Discussion Prompt:</strong> "What other structured data could you generate? (Reports? Forms? Email templates?)"
            </div>
        </div>

        <div class="card">
            <h4>Segment 2.2: AI Grader - LLM as Judge (15 min)</h4>

            <div class="script">
                <strong>Transition Script:</strong><br><br>
                "Generating exams is great, but grading is where AI really shines. Let's grade some answers."<br><br>
                
                [Run workshop_02_grader.cfm]<br><br>
                
                "Notice the hybrid approach:"<br>
                - <strong>Multiple Choice:</strong> "Simple string comparison - no AI needed"<br>
                - <strong>Short Answer:</strong> "LLM evaluates against rubric - this is the innovation"<br><br>
                
                "Look at the feedback it generated. Specific, actionable, consistent."
            </div>

            <div class="info">
                <h4>Critical Business Points:</h4>
                <ul>
                    <li><strong>Time Savings:</strong> "Manual grading: 2 min/student. AI: 2 seconds/student. 60x faster!"</li>
                    <li><strong>Consistency:</strong> "Same rubric every time. No 'morning vs afternoon' grading bias"</li>
                    <li><strong>Scalability:</strong> "Grade 1 student or 1000 - same effort"</li>
                    <li><strong>Feedback Quality:</strong> "More detailed than most instructors have time to write"</li>
                </ul>
            </div>

            <div class="note">
                <h4> Expected Pushback:</h4>
                <ul>
                    <li><strong>"Can we trust AI to grade fairly?"</strong> 
                        <ul>
                            <li>Answer: "We provide the rubric. It's enforcing YOUR criteria consistently."</li>
                            <li>Suggest: "Start with AI-assisted grading (human reviews edge cases)"</li>
                        </ul>
                    </li>
                    <li><strong>"What about complex answers?"</strong>
                        <ul>
                            <li>Answer: "LLMs excel at natural language understanding. Often better than regex or keyword matching."</li>
                            <li>Demo: "Try deliberately wrong answers - it catches them!"</li>
                        </ul>
                    </li>
                </ul>
            </div>

            <div class="tip">
                <strong>Interactive Element:</strong> "Let's modify a student answer together. Make it partially correct - see how the AI handles partial credit."
            </div>
        </div>

        <div class="card">
            <h4>Segment 2.3: Function Tools (15 min) - OPTIONAL IF RUNNING BEHIND</h4>

            <div class="critical">
                <strong> Complexity Alert:</strong> This is the most advanced concept. If your audience is struggling or you're behind schedule, 
                skip the live demo and just explain the concept with a diagram.
            </div>

            <div class="script">
                <strong>Simplified Explanation (If Skipping Demo):</strong><br><br>
                "Tools let the LLM call functions you define. Example: Instead of hardcoding student data in the prompt, 
                the LLM can call getStudentProfile('STU001') and use real database data. This enables personalization at scale."<br><br>
                
                <strong>Full Demo Script (If Time Allows):</strong><br><br>
                "Now for the power move: giving the LLM access to real-time data..."<br><br>
                
                [Show studentTool.cfc in editor]<br>
                "We've defined CFCs with methods the AI can call. Look at the @description tags - that's how the AI knows when to use them."<br><br>
                
                [Run workshop_03_tools.cfm]<br><br>
                
                "See? It called getStudentProfile, saw the student's learning level and topic strengths, 
                then generated appropriate difficulty questions. All decided by the AI based on the data."
            </div>

            <div class="info">
                <h4>Business Value:</h4>
                <ul>
                    <li><strong>Personalization:</strong> "Different exams for beginners vs experts - automatically"</li>
                    <li><strong>Dynamic Content:</strong> "Quiz on recent curriculum updates? Tool fetches the latest content"</li>
                    <li><strong>Integration:</strong> "Connect to any system: Student DB, LMS, Gradebook, Assessment platforms"</li>
                    <li><strong>No Hardcoding:</strong> "Data changes don't require prompt rewrites"</li>
                </ul>
            </div>

            <div class="tip">
                <strong>Pacing Check:</strong> You should be at 70 minutes (1h 10min) now. Phase 3 is next - RAG time!
            </div>
        </div>

        <!-- Phase 3 -->
        <h3>Phase 3: Scaling with RAG (25 min)</h3>

        <div class="card">
            <h4>The RAG Decision Framework</h4>

            <div class="script">
                <strong>Critical Message to Deliver:</strong><br><br>
                "Here's what I want you to remember: <strong>Don't start with RAG.</strong><br><br>
                
                What we just built - Workshops 1 and 2 - used hardcoded content. That's perfect for:
                <ul>
                    <li>1-5 documents</li>
                    <li>Content that fits in the prompt (under 10,000 words)</li>
                    <li>MVPs and prototypes</li>
                    <li>Proving the business case before heavy investment</li>
                </ul>
                
                RAG adds complexity. Use it when you need to:
                <ul>
                    <li>Query 10+ documents or 100+ pages</li>
                    <li>Content changes frequently (docs updated weekly)</li>
                    <li>Need document citations for curriculum alignment</li>
                    <li>Scale to thousands of knowledge sources</li>
                </ul>
                
                Think of RAG as 'Level 2' - you graduate to it after proving 'Level 1' works."
            </div>

            <div class="info">
                <h4>The Scaling Story:</h4>
                <ul>
                    <li><strong>Month 1:</strong> "We built an exam generator with 3 hardcoded chapters - SUCCESS!"</li>
                    <li><strong>Month 3:</strong> "School wants us to include all 15 chapters across Physics, Chemistry, and Biology"</li>
                    <li><strong>Decision Point:</strong> "Hardcoding 45+ chapters is unmaintainable - time for RAG"</li>
                </ul>
            </div>
        </div>

        <div class="card">
            <h4>Segment 3.2: RAG Architecture Demo (15 min)</h4>

            <div class="script">
                <strong>Demo Flow:</strong><br><br>
                [Run workshop_04_rag.cfm]<br><br>
                
                "Three steps in RAG:"<br><br>
                
                <strong>1. Ingestion (One-time):</strong> "We take documents, split them into chunks, create embeddings, store in vector database"<br>
                [Show document list]<br>
                "See these 4 documents? In production, this could be 1000."<br><br>
                
                <strong>2. Retrieval (Query-time):</strong> "User asks for 'emergency procedures exam'. Vector search finds relevant docs."<br>
                [Show similarity scores]<br>
                "Refraction Laws: 0.91 similarity. Practical Applications: 0.84. These are relevant - other chapters are filtered out."<br><br>
                
                <strong>3. Generation:</strong> "We send ONLY the relevant chunks to the LLM, not all 1000 documents."<br>
                [Show generated exam with sources]<br>
                "Notice the 'sources_used' field? That's for curriculum alignment and transparency."
            </div>

            <div class="info">
                <h4>ROI of RAG:</h4>
                <table>
                    <tr>
                        <th>Metric</th>
                        <th>Without RAG</th>
                        <th>With RAG</th>
                    </tr>
                    <tr>
                        <td>Document Capacity</td>
                        <td>5 docs</td>
                        <td>1000+ docs</td>
                    </tr>
                    <tr>
                        <td>Update Process</td>
                        <td>Manual code change</td>
                        <td>Auto-sync from folder</td>
                    </tr>
                    <tr>
                        <td>Token Cost (per query)</td>
                        <td>$0.05 (full context)</td>
                        <td>$0.01 (relevant chunks)</td>
                    </tr>
                    <tr>
                        <td>Maintenance Time</td>
                        <td>4 hours/month</td>
                        <td>10 min/month</td>
                    </tr>
                </table>
            </div>

            <div class="note">
                <h4> RAG Challenges to Acknowledge:</h4>
                <ul>
                    <li><strong>Infrastructure:</strong> "Need vector database (Pinecone, Weaviate, or local ChromaDB)"</li>
                    <li><strong>Tuning:</strong> "Chunk size, overlap, top-k results - requires experimentation"</li>
                    <li><strong>Cost:</strong> "Embedding costs + vector DB hosting"</li>
                    <li><strong>Latency:</strong> "Vector search adds 100-300ms to query time"</li>
                </ul>
                <p><strong>Bottom line:</strong> "These are solvable, but only worth it at scale."</p>
            </div>
        </div>

        <!-- Phase 4 -->
        <h3>Phase 4: Production Readiness (15 min)</h3>

        <div class="card">
            <h4>Segment 4.1: Architecture & Best Practices (8 min)</h4>

            <div class="info">
                <h4>Production Checklist:</h4>
                
                <strong>1. Memory Strategy (2 min)</strong>
                <ul>
                    <li><strong>RAM Memory:</strong> Fast, but lost on restart. Good for: Single-server, ephemeral chats</li>
                    <li><strong>Redis Memory:</strong> Persistent, multi-server. Good for: Production, conversation history</li>
                </ul>
                
                <strong>2. Cost Optimization (2 min)</strong>
                <ul>
                    <li><strong>Model Selection:</strong> gpt-4o-mini for routine tasks, gpt-4o for complex reasoning</li>
                    <li><strong>Prompt Caching:</strong> Reuse system prompts across requests (70% token savings)</li>
                    <li><strong>Batch Processing:</strong> Grade 50 exams in one request vs 50 separate calls</li>
                </ul>
                
                <strong>3. Error Handling (2 min)</strong>
                <ul>
                    <li><strong>JSON Validation:</strong> Always try/catch deserialization - LLMs occasionally break format</li>
                    <li><strong>Retry Logic:</strong> Rate limits happen - exponential backoff</li>
                    <li><strong>Fallbacks:</strong> If AI fails, queue for manual review</li>
                </ul>
                
                <strong>4. Security (2 min)</strong>
                <ul>
                    <li><strong>Input Validation:</strong> Sanitize user input before sending to LLM (no prompt injection!)</li>
                    <li><strong>Output Encoding:</strong> Escape HTML when displaying AI-generated content</li>
                    <li><strong>API Key Management:</strong> Use environment variables, rotate keys quarterly</li>
                </ul>
            </div>
        </div>

        <div class="card">
            <h4>Segment 4.2: Q&A and Next Steps (7 min)</h4>

            <div class="script">
                <strong>Facilitator Script:</strong><br><br>
                "We've covered a lot. Let's open the floor for questions..."<br><br>
                
                [If no immediate questions, prompt with:]<br>
                "Common questions I get:"<br>
                - "How do I get started? Pick ONE use case from your workflow"<br>
                - "Which model should I use? Start with gpt-4o-mini, upgrade if quality isn't enough"<br>
                - "How long to build this? Workshop 1-2 can be production-ready in a sprint"<br><br>
                
                "Final thought: The best AI project is the one that ships. Start with the simplest version that delivers value."
            </div>
        </div>

        <!-- Phase 5 -->
        <h3>Phase 5: Wrap-up (10 min)</h3>

        <div class="card">
            <div class="script">
                <strong>Closing Script:</strong><br><br>
                "Let's recap what you can now build:"<br>
                <ul>
                    <li>AI exam generators with structured output</li>
                    <li>Automated grading with rubrics</li>
                    <li>Tool-enhanced LLMs for personalization</li>
                    <li>RAG systems for large knowledge bases</li>
                </ul>
                <br>
                <strong>The Decision Tree:</strong><br>
                1. Start with hardcoded content (Workshop 1-2)<br>
                2. Add tools for personalization (Workshop 3) if needed<br>
                3. Graduate to RAG (Workshop 4) when you hit 10+ documents<br><br>
                
                <strong>Call to Action:</strong><br>
                "Tomorrow, what's ONE thing you could automate with this? 
                Think small - report generation, email triage, data extraction. 
                Small wins build momentum."<br><br>
                
                "All workshop code is available at [share link]. Questions? Reach me at [contact]."
            </div>
        </div>

        <h2>Measuring Success</h2>

        <div class="card">
            <h3>Post-Workshop Survey Questions</h3>
            <ul>
                <li>"Rate your understanding of LLMs before/after the workshop (1-5)"</li>
                <li>"Could you build a simple AI feature after this workshop? (Yes/No)"</li>
                <li>"Which segment was most valuable? (Phase 1/2/3/4)"</li>
                <li>"What would you build first with this knowledge? (Open text)"</li>
                <li>"Was the pace too fast/just right/too slow?"</li>
            </ul>
            
            <h3>Success Metrics (1 month post-workshop)</h3>
            <ul>
                <li>Number of attendees who built a prototype</li>
                <li>Number of production deployments</li>
                <li>Estimated time/cost savings from implementations</li>
            </ul>
        </div>

        <h2>Technical Setup Checklist</h2>

        <div class="card">
            <h3>Pre-Workshop Setup (1 day before)</h3>
            <ul>
                <li>Test OpenAI API keys (ensure billing is active)</li>
                <li>Run all workshop examples end-to-end</li>
                <li>Take screenshots of expected outputs (backup for demo failures)</li>
                <li>Test Redis connection (for Example 4)</li>
                <li>Prepare attendee API keys or use shared organizational account</li>
                <li>Load workshop site on local CF server</li>
                <li>Test all links in facilitator guide and workshop index</li>
            </ul>
            
            <h3>During Workshop</h3>
            <ul>
                <li>Have backup internet connection (mobile hotspot)</li>
                <li>Monitor OpenAI status page in background tab</li>
                <li>Keep Postman/curl ready for manual API testing</li>
                <li>Have CF logs visible in separate window (catch errors fast)</li>
            </ul>
        </div>

        <h2>Additional Resources to Share</h2>

        <div class="card">
            <ul>
                <li><strong>Core Examples:</strong> example_01_simple_model.cfm, example_02_aiservice_basics.cfm, example_03_chat_memory.cfm</li>
                <li><strong>LangChain4j Docs:</strong> <a href="https://docs.langchain4j.dev/">https://docs.langchain4j.dev/</a></li>
                <li><strong>OpenAI Best Practices:</strong> <a href="https://platform.openai.com/docs/guides/prompt-engineering">Prompt Engineering Guide</a></li>
                <li><strong>Cost Calculator:</strong> <a href="https://openai.com/pricing">OpenAI Pricing</a></li>
            </ul>
        </div>

        <div class="tip" style="margin-top: 40px;">
            <h3>Final Facilitator Tip</h3>
            <p><strong>Energy Management:</strong> You're presenting for 2 hours straight. Take a 5-minute break at the 60-minute mark (after Phase 2). 
            This is also when attendees process what they've learned. Use it to gauge energy and adjust pace for Phase 3.</p>
        </div>

        <div style="text-align: center; margin-top: 40px;">
            <a href="index.cfm" class="btn">← Back to Workshop Home</a>
        </div>

        <div style="text-align: center; margin-top: 40px; padding-top: 20px; border-top: 2px solid #e0e0e0; color: #999;">
            <p>ColdFusion AI Workshop Facilitator Guide</p>
        </div>
    </div>
</body>
</html>

