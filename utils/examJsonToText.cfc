component {
    
    /**
     * Converts exam JSON data to human-readable text format for RAG ingestion
     * This format is much better for semantic search and embeddings
     * 
     * @param examFilePath Path to the exam JSON file
     * @return Struct with formatted text content
     */
    public struct function convertExamToText(required string examFilePath) {
        
        if (!fileExists(arguments.examFilePath)) {
            throw(message="Exam file not found: #arguments.examFilePath#", type="FileNotFound");
        }
        
        // Read and parse JSON
        var jsonContent = fileRead(arguments.examFilePath);
        var examData = deserializeJSON(jsonContent);
        var exam = examData.exam;
        var metadata = examData.metadata;
        
        // Build human-readable text format
        var textContent = "";
        
        // Header section
        textContent &= "EXAM: #exam.title#" & chr(10);
        textContent &= "=" & repeatString("=", len(exam.title) + 6) & chr(10) & chr(10);
        
        // Metadata section
        textContent &= "EXAM INFORMATION:" & chr(10);
        textContent &= "Date: #metadata.generatedAt#" & chr(10);
        textContent &= "Subject: #metadata.subject#" & chr(10);
        textContent &= "Chapter: #metadata.chapter#" & chr(10);
        textContent &= "Difficulty Level: #metadata.difficulty#" & chr(10);
        textContent &= "Total Points: #exam.totalPoints#" & chr(10);
        textContent &= "Number of Questions: #arrayLen(exam.questions)#" & chr(10);
        textContent &= chr(10);
        
        // Questions and Answers section
        textContent &= "QUESTIONS AND ANSWERS:" & chr(10);
        textContent &= chr(10);
        
        for (var i = 1; i <= arrayLen(exam.questions); i++) {
            var question = exam.questions[i];
            
            // Question header
            textContent &= "-----------------------------------" & chr(10);
            textContent &= "Q#i#: " & chr(10);
            textContent &= "Type: #question.type#" & chr(10);
            textContent &= "Points: #question.points#" & chr(10);
            textContent &= chr(10);
            
            // Question text
            textContent &= "Question: " & question.question & chr(10);
            textContent &= chr(10);
            
            // Options for MCQ
            if (question.type == "mcq" && structKeyExists(question, "options") && arrayLen(question.options) > 0) {
                textContent &= "Options:" & chr(10);
                for (var opt in question.options) {
                    textContent &= "  " & opt & chr(10);
                }
                textContent &= chr(10);
            }
            
            // Correct Answer
            textContent &= "Correct Answer: " & question.correctAnswer & chr(10);
            textContent &= chr(10);
        }
        
        return {
            "textContent": textContent,
            "examTitle": exam.title,
            "subject": metadata.subject,
            "chapter": metadata.chapter,
            "difficulty": metadata.difficulty,
            "questionCount": arrayLen(exam.questions)
        };
    }
    
    /**
     * Converts student exam result (with student answers and grades) to text format
     * 
     * @param examFilePath Path to the exam JSON file
     * @param studentAnswers Struct with student answers (Q1, Q2, etc.)
     * @param gradingResults Array of grading results from grading service
     * @param studentName Name of the student
     * @param examDate Date when exam was taken
     * @return Struct with formatted text content
     */
    public struct function convertResultToText(
        required string examFilePath,
        required struct studentAnswers,
        required array gradingResults,
        required string studentName,
        required string examDate
    ) {
        
        if (!fileExists(arguments.examFilePath)) {
            throw(message="Exam file not found: #arguments.examFilePath#", type="FileNotFound");
        }
        
        // Read exam data
        var jsonContent = fileRead(arguments.examFilePath);
        var examData = deserializeJSON(jsonContent);
        var exam = examData.exam;
        var metadata = examData.metadata;
        
        // Calculate totals
        var totalPoints = 0;
        var earnedPoints = 0;
        for (var result in arguments.gradingResults) {
            totalPoints += result.points;
            earnedPoints += result.pointsEarned;
        }
        var percentage = totalPoints > 0 ? round((earnedPoints / totalPoints) * 100) : 0;
        
        // Build human-readable result text
        var textContent = "";
        
        // Header
        textContent &= "EXAM RESULT" & chr(10);
        textContent &= "============" & chr(10) & chr(10);
        
        // Student Information
        textContent &= "Student: #arguments.studentName#" & chr(10);
        textContent &= "Exam: #exam.title#" & chr(10);
        textContent &= "Subject: #metadata.subject#" & chr(10);
        textContent &= "Chapter: #metadata.chapter#" & chr(10);
        textContent &= "Date Taken: #arguments.examDate#" & chr(10);
        textContent &= "Difficulty: #metadata.difficulty#" & chr(10);
        textContent &= chr(10);
        
        // Score Summary
        textContent &= "SCORE SUMMARY:" & chr(10);
        textContent &= "Total Marks: #totalPoints#" & chr(10);
        textContent &= "Marks Obtained: #earnedPoints#" & chr(10);
        textContent &= "Percentage: #percentage#%" & chr(10);
        textContent &= "Performance: #getPerformanceLevel(percentage)#" & chr(10);
        textContent &= chr(10);
        
        // Detailed Question-wise Performance
        textContent &= "DETAILED PERFORMANCE:" & chr(10);
        textContent &= chr(10);
        
        for (var i = 1; i <= arrayLen(exam.questions); i++) {
            var question = exam.questions[i];
            var result = arguments.gradingResults[i];
            var questionNum = "Q" & i;
            var studentAnswer = structKeyExists(arguments.studentAnswers, questionNum) ? 
                arguments.studentAnswers[questionNum] : "[NO ANSWER PROVIDED]";
            
            textContent &= "-----------------------------------" & chr(10);
            textContent &= "QUESTION #i# (#question.type# - #result.pointsEarned#/#result.points# points)" & chr(10);
            textContent &= chr(10);
            
            // Question
            textContent &= "Question: #question.question#" & chr(10);
            textContent &= chr(10);
            
            // Options for MCQ
            if (question.type == "mcq" && structKeyExists(question, "options") && arrayLen(question.options) > 0) {
                textContent &= "Options: " & arrayToList(question.options, ", ") & chr(10);
                textContent &= chr(10);
            }
            
            // Correct Answer
            textContent &= "Correct Answer: #question.correctAnswer#" & chr(10);
            textContent &= chr(10);
            
            // Student's Answer
            textContent &= "Student's Answer: #studentAnswer#" & chr(10);
            textContent &= chr(10);
            
            // Grading
            textContent &= "Score: #result.grade.score#% (#result.pointsEarned#/#result.points# points)" & chr(10);
            textContent &= "Status: #(result.grade.isCorrect ? "✓ Correct" : "✗ Incorrect")#" & chr(10);
            textContent &= "Feedback: #result.grade.feedback#" & chr(10);
            textContent &= chr(10);
        }
        
        // Overall Assessment
        textContent &= "-----------------------------------" & chr(10);
        textContent &= "OVERALL ASSESSMENT:" & chr(10);
        textContent &= chr(10);
        textContent &= generateOverallAssessment(arguments.gradingResults, percentage);
        
        return {
            "textContent": textContent,
            "studentName": arguments.studentName,
            "examTitle": exam.title,
            "subject": metadata.subject,
            "percentage": percentage,
            "earnedPoints": earnedPoints,
            "totalPoints": totalPoints
        };
    }
    
    /**
     * Helper: Get performance level based on percentage
     */
    private string function getPerformanceLevel(required numeric percentage) {
        if (arguments.percentage >= 90) return "Outstanding";
        if (arguments.percentage >= 75) return "Excellent";
        if (arguments.percentage >= 60) return "Good";
        if (arguments.percentage >= 40) return "Satisfactory";
        return "Needs Improvement";
    }
    
    /**
     * Helper: Generate overall assessment based on grading results
     */
    private string function generateOverallAssessment(required array gradingResults, required numeric percentage) {
        var assessment = "";
        var correctCount = 0;
        var weakAreas = [];
        var strongAreas = [];
        
        for (var result in arguments.gradingResults) {
            if (result.grade.isCorrect) {
                correctCount++;
            }
            
            // Identify weak areas (less than 50% score)
            if (result.grade.score < 50) {
                arrayAppend(weakAreas, "Q#result.questionNumber#");
            }
            
            // Identify strong areas (90% or more)
            if (result.grade.score >= 90) {
                arrayAppend(strongAreas, "Q#result.questionNumber#");
            }
        }
        
        assessment &= "Questions Answered Correctly: #correctCount# out of #arrayLen(arguments.gradingResults)#" & chr(10);
        assessment &= chr(10);
        
        if (arrayLen(strongAreas) > 0) {
            assessment &= "Strong Performance in: #arrayToList(strongAreas, ", ")#" & chr(10);
        }
        
        if (arrayLen(weakAreas) > 0) {
            assessment &= "Needs Improvement in: #arrayToList(weakAreas, ", ")#" & chr(10);
        }
        
        assessment &= chr(10);
        
        if (arguments.percentage >= 75) {
            assessment &= "Recommendation: Excellent work! Continue with the same study approach. Focus on maintaining consistency.";
        } else if (arguments.percentage >= 60) {
            assessment &= "Recommendation: Good progress. Focus more on areas where marks were lost. Practice similar problems.";
        } else if (arguments.percentage >= 40) {
            assessment &= "Recommendation: Needs consistent effort. Revise fundamental concepts. Seek help for difficult topics.";
        } else {
            assessment &= "Recommendation: Requires significant improvement. Focus on building strong fundamentals. Consider extra coaching.";
        }
        
        return assessment;
    }
}

