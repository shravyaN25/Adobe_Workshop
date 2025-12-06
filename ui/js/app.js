/**
 * Workshop Application JavaScript
 * Handles all AJAX calls to backend API endpoints
 */

// Define WorkshopApp globally to be accessible from inline onclick handlers
var WorkshopApp = {
    
    /**
     * Workshop 1: Generate Exam
     */
    generateExam: function(useStarter = true) {
        const endpoint = useStarter ? '../api/workshop/workshop-1-generate-exam-starter.cfm' : '../api/workshop/workshop-1-generate-exam-solution.cfm';
        const resultDiv = $('#exam-result');
        const submitBtn = $('#generate-btn');
        
        // Get form data
        const data = {
            subject: $('#subject').val(),
            chapter: $('#chapter').val(),
            difficulty: $('#difficulty').val()
        };
        
        // Disable button and show loading
        submitBtn.prop('disabled', true).html('<span class="btn-spinner"></span> Generating...');
        resultDiv.html('<div class="loading"><span class="spinner"></span> AI is generating your exam...</div>');
        
        $.ajax({
            url: endpoint,
            type: 'POST',
            data: data,
            dataType: 'json',
            success: function(response) {
                // ColdFusion returns uppercase keys
                var success = response.success || response.SUCCESS;
                var data = response.data || response.DATA;
                var message = response.message || response.MESSAGE;
                var error = response.error || response.ERROR;
                
                if (success) {
                    WorkshopApp.displayExam(data, message);
                    // Refresh exam history if on the generator page
                    if ($('#exam-history-section').length > 0) {
                        WorkshopApp.loadExamHistory();
                    }
                } else {
                    WorkshopApp.showError(error || 'Failed to generate exam');
                }
            },
            error: function(xhr, status, error) {
                let errorMsg = 'Request failed: ' + error;
                try {
                    const resp = JSON.parse(xhr.responseText);
                    errorMsg = resp.error || errorMsg;
                } catch(e) {
                    // Use default error message
                }
                WorkshopApp.showError(errorMsg);
            },
            complete: function() {
                submitBtn.prop('disabled', false).html('Generate Exam');
            }
        });
    },
    
    /**
     * Display generated exam
     */
    displayExam: function(exam, message) {
        let html = '<div class="success">Exam generated successfully!</div>';
        if (message) {
            html += '<div class="info mt-10">' + WorkshopApp.escapeHtml(message) + '</div>';
        }
        
        // Collapsible JSON view
        html += '<details class="result-box">';
        html += '<summary>View Raw JSON (Click to expand)</summary>';
        html += '<div class="json-output">' + JSON.stringify(exam, null, 2) + '</div>';
        html += '</details>';
        
        // Display formatted version if available
        if (exam.title) {
            html += '<div class="result-box">';
            html += '<h3>' + WorkshopApp.escapeHtml(exam.title) + '</h3>';
            html += '<p><strong>Subject:</strong> ' + WorkshopApp.escapeHtml(exam.subject) + '</p>';
            html += '<p><strong>Chapter:</strong> ' + WorkshopApp.escapeHtml(exam.chapter) + '</p>';
            html += '<p><strong>Total Points:</strong> ' + exam.totalPoints + '</p>';
            
            if (exam.questions && exam.questions.length > 0) {
                html += '<h4>Questions:</h4>';
                exam.questions.forEach(function(q, idx) {
                    html += '<div class="card">';
                    html += '<strong>Q' + (idx + 1) + ' (' + q.type + ', ' + q.points + ' points):</strong> ';
                    html += WorkshopApp.escapeHtml(q.question);
                    
                    if (q.options) {
                        html += '<ul>';
                        q.options.forEach(function(opt) {
                            html += '<li>' + WorkshopApp.escapeHtml(opt) + '</li>';
                        });
                        html += '</ul>';
                    }
                    
                    if (q.correctAnswer) {
                        html += '<p><strong>Answer:</strong> ' + WorkshopApp.escapeHtml(q.correctAnswer) + '</p>';
                    }
                    html += '</div>';
                });
            }
            html += '</div>';
        }
        
        $('#exam-result').html(html);
    },
    
    
    /**
     * Workshop 3: Function Tools Demo
     */
    runToolsDemo: function(useStarter = true) {
        const endpoint = useStarter ? '../api/workshop/workshop-3-tools-starter.cfm' : '../api/workshop/workshop-3-tools-solution.cfm';
        const resultDiv = $('#tools-result');
        const submitBtn = $('#tools-btn');
        
        // Get form data
        const data = {
            studentId: $('#student-id').val(),
            request: $('#exam-request').val()
        };
        
        if (!data.studentId || !data.request) {
            WorkshopApp.showError('Please fill in all fields');
            return;
        }
        
        // Disable button and show loading
        submitBtn.prop('disabled', true).html('<span class="btn-spinner"></span> Processing...');
        resultDiv.html('<div class="loading"><span class="spinner"></span> AI is retrieving student information...</div>');
        
        $.ajax({
            url: endpoint,
            type: 'POST',
            data: data,
            dataType: 'json',
            success: function(response) {
                // ColdFusion returns uppercase keys
                var success = response.success || response.SUCCESS;
                var data = response.data || response.DATA;
                var error = response.error || response.ERROR;
                
                if (success) {
                    WorkshopApp.displayToolsResult(data);
                } else {
                    WorkshopApp.showError(error || 'Failed to run tools demo');
                }
            },
            error: function(xhr, status, error) {
                let errorMsg = 'Request failed: ' + error;
                try {
                    const resp = JSON.parse(xhr.responseText);
                    errorMsg = resp.error || errorMsg;
                } catch(e) {
                    // Use default error message
                }
                WorkshopApp.showError(errorMsg);
            },
            complete: function() {
                submitBtn.prop('disabled', false).html('Get Student Details');
            }
        });
    },
    
    /**
     * Display tools demo results
     */
    displayToolsResult: function(data) {
        let html = '<div class="success">Student information retrieved successfully!</div>';
        
        html += '<div class="result-box">';
        
        // Check for studentInfo with aiMessage structure
        let studentInfo = null;
        
        if (data.studentInfo) {
            if (data.studentInfo.aiMessage) {
                // Has aiMessage structure but we'll skip it for clean display
                studentInfo = null;
            } else {
                studentInfo = data.studentInfo;
            }
        }
        
        // Display student information if available
        if (studentInfo) {
            // Structured summary - parse markdown-style formatting and make it collapsible
            if (studentInfo.summary) {
                html += '<details class="card" style="background: #f8fafc; border-left: 4px solid #3b82f6;">';
                html += '<summary style="cursor: pointer; font-weight: 600; color: #1e40af; padding: 10px 0; border-bottom: 2px solid #e2e8f0; margin-bottom: 15px;">AI-Generated Summary (Click to expand)</summary>';
                
                // Convert markdown-style formatting to HTML
                let formattedSummary = WorkshopApp.escapeHtml(studentInfo.summary);
                
                // Convert **text** to <strong>text</strong>
                formattedSummary = formattedSummary.replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>');
                
                // Convert numbered lists (1. text) to proper list items
                formattedSummary = formattedSummary.replace(/(\d+)\.\s+/g, '<br>$1. ');
                
                // Convert bullet points (- text) to proper markers
                formattedSummary = formattedSummary.replace(/^-\s+/gm, '<br>• ');
                formattedSummary = formattedSummary.replace(/\n-\s+/g, '<br>• ');
                
                // Convert line breaks
                formattedSummary = formattedSummary.replace(/\n/g, '<br>');
                
                // Remove excessive breaks
                formattedSummary = formattedSummary.replace(/<br>\s*<br>\s*<br>/g, '<br><br>');
                
                html += '<div style="line-height: 1.8; margin-top: 10px;">' + formattedSummary + '</div>';
                html += '</details>';
            }
            
            // Student Profile - Tabular Format
            if (studentInfo.profile) {
                html += '<div class="card">';
                html += '<h4 style="margin-top: 0; color: #0f172a; border-bottom: 2px solid #e2e8f0; padding-bottom: 10px;">Student Profile</h4>';
                html += '<table style="width: 100%; border-collapse: collapse; margin-top: 15px;">';
                html += '<tbody>';
                
                html += '<tr style="border-bottom: 1px solid #e2e8f0;">';
                html += '<td style="padding: 12px 8px; width: 35%; font-weight: 600; color: #475569;">Student ID</td>';
                html += '<td style="padding: 12px 8px; color: #1e293b;">' + WorkshopApp.escapeHtml(studentInfo.studentId || data.studentId) + '</td>';
                html += '</tr>';
                
                if (studentInfo.profile.name) {
                    html += '<tr style="border-bottom: 1px solid #e2e8f0;">';
                    html += '<td style="padding: 12px 8px; font-weight: 600; color: #475569;">Name</td>';
                    html += '<td style="padding: 12px 8px; color: #1e293b;">' + WorkshopApp.escapeHtml(studentInfo.profile.name) + '</td>';
                    html += '</tr>';
                }
                
                if (studentInfo.profile.grade) {
                    html += '<tr style="border-bottom: 1px solid #e2e8f0;">';
                    html += '<td style="padding: 12px 8px; font-weight: 600; color: #475569;">Grade</td>';
                    html += '<td style="padding: 12px 8px; color: #1e293b;">' + WorkshopApp.escapeHtml(studentInfo.profile.grade) + '</td>';
                    html += '</tr>';
                }
                
                if (studentInfo.profile.learningLevel) {
                    html += '<tr style="border-bottom: 1px solid #e2e8f0;">';
                    html += '<td style="padding: 12px 8px; font-weight: 600; color: #475569;">Learning Level</td>';
                    html += '<td style="padding: 12px 8px; color: #1e293b;"><span style="background: #dbeafe; color: #1e40af; padding: 4px 12px; border-radius: 4px; font-weight: 500;">' + WorkshopApp.escapeHtml(studentInfo.profile.learningLevel) + '</span></td>';
                    html += '</tr>';
                }
                
                if (studentInfo.profile.performance) {
                    html += '<tr>';
                    html += '<td style="padding: 12px 8px; font-weight: 600; color: #475569;">Overall Performance</td>';
                    html += '<td style="padding: 12px 8px; color: #1e293b;">' + WorkshopApp.escapeHtml(studentInfo.profile.performance) + '</td>';
                    html += '</tr>';
                }
                
                html += '</tbody>';
                html += '</table>';
                html += '</div>';
            }
            
            // Test History - Tabular Format
            if (studentInfo.testHistory) {
                html += '<div class="card">';
                html += '<h4 style="margin-top: 0; color: #0f172a; border-bottom: 2px solid #e2e8f0; padding-bottom: 10px;">Test History</h4>';
                
                if (studentInfo.testHistory.pastScores) {
                    html += '<div style="margin-bottom: 20px; padding: 12px; background: #f1f5f9; border-radius: 6px;">';
                    html += '<strong style="color: #475569;">Summary:</strong> <span style="color: #1e293b;">' + WorkshopApp.escapeHtml(studentInfo.testHistory.pastScores) + '</span>';
                    html += '</div>';
                }
                
                // Performance Areas Table
                if ((studentInfo.testHistory.weakAreas && studentInfo.testHistory.weakAreas.length > 0) || 
                    (studentInfo.testHistory.strongAreas && studentInfo.testHistory.strongAreas.length > 0)) {
                    
                    html += '<table style="width: 100%; border-collapse: collapse; margin-top: 15px;">';
                    html += '<thead>';
                    html += '<tr style="background: #f1f5f9;">';
                    html += '<th style="padding: 12px; text-align: left; font-weight: 600; color: #0f172a; border-bottom: 2px solid #cbd5e1;">Strong Areas</th>';
                    html += '<th style="padding: 12px; text-align: left; font-weight: 600; color: #0f172a; border-bottom: 2px solid #cbd5e1;">Weak Areas</th>';
                    html += '</tr>';
                    html += '</thead>';
                    html += '<tbody>';
                    
                    const maxRows = Math.max(
                        studentInfo.testHistory.strongAreas ? studentInfo.testHistory.strongAreas.length : 0,
                        studentInfo.testHistory.weakAreas ? studentInfo.testHistory.weakAreas.length : 0
                    );
                    
                    for (let i = 0; i < maxRows; i++) {
                        html += '<tr style="border-bottom: 1px solid #e2e8f0;">';
                        
                        // Strong area
                        html += '<td style="padding: 12px; color: #1e293b;">';
                        if (studentInfo.testHistory.strongAreas && i < studentInfo.testHistory.strongAreas.length) {
                            html += '<span style="color: #15803d;">✓</span> ' + WorkshopApp.escapeHtml(studentInfo.testHistory.strongAreas[i]);
                        } else {
                            html += '&nbsp;';
                        }
                        html += '</td>';
                        
                        // Weak area
                        html += '<td style="padding: 12px; color: #1e293b;">';
                        if (studentInfo.testHistory.weakAreas && i < studentInfo.testHistory.weakAreas.length) {
                            html += '<span style="color: #dc2626;">×</span> ' + WorkshopApp.escapeHtml(studentInfo.testHistory.weakAreas[i]);
                        } else {
                            html += '&nbsp;';
                        }
                        html += '</td>';
                        
                        html += '</tr>';
                    }
                    
                    html += '</tbody>';
                    html += '</table>';
                }
                
                html += '</div>';
            }
        }
        
        html += '</div>';
        
        $('#tools-result').html(html);
    },
    
    /**
     * Show error message
     */
    showError: function(message) {
        const html = '<div class="error"><strong>Error:</strong> ' + WorkshopApp.escapeHtml(message) + '</div>';
        
        // Try to display in result divs
        if ($('#exam-result').length) {
            $('#exam-result').html(html);
        } else if ($('#grading-result').length) {
            $('#grading-result').html(html);
        } else if ($('#tools-result').length) {
            $('#tools-result').html(html);
        } else if ($('#rag-result').length) {
            $('#rag-result').html(html);
        } else {
            // Fallback: alert
            alert('Error: ' + message);
        }
    },
    
    /**
     * Escape HTML to prevent XSS
     */
    escapeHtml: function(text) {
        if (!text) return '';
        const div = document.createElement('div');
        div.textContent = text;
        return div.innerHTML;
    },
    
    /**
     * Load exam list for grading workshop
     */
    loadSavedExam: function() {
        $.ajax({
            url: '../api/list-exams.cfm',
            type: 'GET',
            dataType: 'json',
            success: function(response) {
                // ColdFusion returns uppercase keys
                var success = response.success || response.SUCCESS;
                var exams = response.exams || response.EXAMS;
                
                if (success && exams && exams.length > 0) {
                    WorkshopApp.displayExamSelector(exams);
                } else {
                    $('#exam-selector-section').html(
                        '<div class="warning">' +
                        '<strong>No Exams Found:</strong> Please generate an exam first in ' +
                        '<a href="exam-generator.html">Workshop 1</a> before grading.' +
                        '</div>'
                    );
                }
            },
            error: function() {
                $('#exam-selector-section').html(
                    '<div class="warning">' +
                    '<strong>Error:</strong> Could not load exam list. ' +
                    'Please <a href="exam-generator.html">generate an exam in Workshop 1</a>.' +
                    '</div>'
                );
            }
        });
    },
    
    /**
     * Display exam selector dropdown
     */
    displayExamSelector: function(exams) {
        let html = '<div class="form-group">';
        html += '<label for="exam-paper-selector">Select an exam paper to grade:</label>';
        html += '<select id="exam-paper-selector" class="form-control">';
        html += '<option value="">-- Select an exam paper --</option>';
        
        for (var i = 0; i < exams.length; i++) {
            var exam = exams[i];
            html += '<option value="' + exam.filename + '">';
            html += exam.generatedAt + ' - ' + exam.subject + ' - ' + exam.chapter;
            html += ' (' + exam.questionCount + ' questions, ' + exam.difficulty + ')';
            html += '</option>';
        }
        
        html += '</select>';
        html += '</div>';
        
        $('#exam-selector-section').html(html);
        
        // Add change handler
        $('#exam-paper-selector').on('change', function() {
            var filename = $(this).val();
            if (filename) {
                WorkshopApp.loadSelectedExamForGrading(filename);
                $('#exam-pdf-actions').show();
                WorkshopApp.selectedExamFilename = filename; // Store for PDF generation
            } else {
                $('#exam-questions-section').hide();
                $('#answer-submission-section').hide();
                $('#exam-pdf-actions').hide();
            }
        });
    },
    
    /**
     * Load selected exam for grading
     */
    loadSelectedExamForGrading: function(filename) {
        $('#exam-questions-display').html('<div class="loading"><span class="spinner"></span> Loading exam...</div>');
        $('#exam-questions-section').show();
        
        $.ajax({
            url: '../api/get-exam-by-filename.cfm?filename=' + encodeURIComponent(filename),
            type: 'GET',
            dataType: 'json',
            success: function(response) {
                console.log(response);
                // ColdFusion returns uppercase keys
                var success = response.success || response.SUCCESS;
                var data = response.data || response.DATA;
                var errorMsg = response.message || response.MESSAGE || response.error || response.ERROR || 'Unknown error occurred';
                
                if (success && data) {
                    WorkshopApp.displaySavedExam(data);
                } else {
                    $('#exam-questions-display').html('<div class="error">Could not load exam: ' + errorMsg + '</div>');
                }
            },
            error: function(xhr, status, error) {
                var errorMsg = 'Error loading exam file: ' + error;
                try {
                    var resp = JSON.parse(xhr.responseText);
                    errorMsg = resp.message || resp.error || errorMsg;
                } catch(e) {
                    // Use default error message
                }
                $('#exam-questions-display').html('<div class="error">' + errorMsg + '</div>');
            }
        });
    },

    /**
     * Display saved exam with all questions at once
     */
    displaySavedExam: function(data) {
        const exam = data.exam;
        const metadata = data.metadata || {};
        
        // Display exam metadata
        let metaHtml = '<div class="success" style="padding: 15px; border-radius: 4px;">';
        metaHtml += '<h4 style="margin: 0 0 10px 0;">' + WorkshopApp.escapeHtml(exam.title || 'Untitled Exam') + '</h4>';
        metaHtml += '<div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 10px; font-size: 14px;">';
        metaHtml += '<div><strong>Subject:</strong> ' + WorkshopApp.escapeHtml(metadata.subject || 'Unknown') + '</div>';
        metaHtml += '<div><strong>Chapter:</strong> ' + WorkshopApp.escapeHtml(metadata.chapter || 'Unknown') + '</div>';
        metaHtml += '<div><strong>Difficulty:</strong> ' + (metadata.difficulty || 'Unknown') + '</div>';
        metaHtml += '<div><strong>Generated:</strong> ' + (metadata.generatedAt || 'Unknown') + '</div>';
        metaHtml += '<div><strong>Total Points:</strong> ' + (exam.totalPoints || 0) + '</div>';
        metaHtml += '<div><strong>Questions:</strong> ' + (exam.questions ? exam.questions.length : 0) + '</div>';
        metaHtml += '</div>';
        metaHtml += '</div>';
        
        $('#exam-metadata-display').html(metaHtml);
        
        // Store exam and metadata in memory for grading
        WorkshopApp.savedExam = exam;
        WorkshopApp.savedMetadata = metadata;
        WorkshopApp.selectedExamData = data; // Store complete exam data
        
        // Display all questions
        if (exam.questions && exam.questions.length > 0) {
            WorkshopApp.displayAllQuestions(exam);
            $('#answer-submission-section').show();
            
            // Clear previous answers (individual answer boxes)
            $('.answer-input').val('');
        } else {
            $('#exam-questions-display').html('<div class="warning">No questions found in this exam.</div>');
        }
    },
    
    /**
     * Display all questions from the exam with individual answer boxes
     */
    displayAllQuestions: function(exam) {
        let html = '<h4>All Questions</h4>';
        
        for (var idx = 0; idx < exam.questions.length; idx++) {
            var q = exam.questions[idx];
            var qNum = q.number || q.NUMBER || (idx + 1);
            var qType = q.type || q.TYPE || 'unknown';
            var qPoints = q.points || q.Points || q.POINTS || 0;
            var question = q.question || q.Question || q.QUESTION || '';
            
            html += '<div style="margin: 20px 0; padding: 15px; background: #f9f9f9; border-left: 4px solid #007bff; border-radius: 4px;">';
            html += '<div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">';
            html += '<strong style="font-size: 16px;">Question ' + qNum + '</strong>';
            html += '<span style="background: #007bff; color: white; padding: 4px 12px; border-radius: 12px; font-size: 12px;">';
            html += qType + ' | ' + qPoints + ' pts';
            html += '</span>';
            html += '</div>';
            
            html += '<div style="margin: 10px 0; line-height: 1.6;">';
            html += WorkshopApp.escapeHtml(question).replace(/\n/g, '<br>');
            html += '</div>';
            
            // Show options for MCQ
            if ((qType === 'mcq' || qType === 'MCQ') && (q.options || q.OPTIONS)) {
                var options = q.options || q.OPTIONS;
                html += '<div style="margin: 10px 0 10px 20px; color: #555;">';
                for (var i = 0; i < options.length; i++) {
                    html += '<div style="margin: 5px 0;">' + WorkshopApp.escapeHtml(options[i]) + '</div>';
                }
                html += '</div>';
            }
            
            // Add individual answer input box for this question
            html += '<div style="margin-top: 15px;">';
            html += '<label for="answer-Q' + qNum + '" style="font-weight: 600; display: block; margin-bottom: 5px;">Your Answer:</label>';
            
            // Use textarea for subjective questions, input for MCQ and numerical
            if (qType === 'subjective' || qType === 'SUBJECTIVE') {
                html += '<textarea id="answer-Q' + qNum + '" class="answer-input" ';
                html += 'style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-family: inherit; min-height: 80px;" ';
                html += 'placeholder="Enter your answer here..."></textarea>';
            } else {
                html += '<input type="text" id="answer-Q' + qNum + '" class="answer-input" ';
                html += 'style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-family: inherit;" ';
                html += 'placeholder="' + (qType === 'mcq' || qType === 'MCQ' ? 'e.g., b or b)' : 'e.g., 15 cm') + '">';
            }
            html += '</div>';
            
            html += '</div>';
        }
        
        $('#exam-questions-display').html(html).show();
    },
    
    /**
     * Grade all answers at once - collects from individual answer boxes
     */
    gradeAllAnswers: function(useStarter = true) {
        const endpoint = useStarter ? '../api/workshop/workshop-2-grade-all-starter.cfm' : '../api/workshop/workshop-2-grade-all-solution.cfm';
        const resultDiv = $('#grading-result');
        const submitBtn = $('#grade-all-btn');
        const studentName = $('#student-name').val().trim();
        
        if (!WorkshopApp.savedExam || !WorkshopApp.savedExam.questions) {
            resultDiv.html('<div class="error">No exam loaded. Please generate an exam first in Workshop 1.</div>');
            return;
        }
        
        if (!studentName) {
            resultDiv.html('<div class="error">Please enter your name.</div>');
            return;
        }
        
        // Collect answers from individual input boxes
        const studentAnswers = {};
        let hasAtLeastOneAnswer = false;
        
        for (var i = 0; i < WorkshopApp.savedExam.questions.length; i++) {
            var q = WorkshopApp.savedExam.questions[i];
            var qNum = q.number || q.NUMBER || (i + 1);
            var answerInput = $('#answer-Q' + qNum);
            
            if (answerInput.length > 0) {
                var answer = answerInput.val().trim();
                if (answer) {
                    studentAnswers['Q' + qNum] = answer;
                    hasAtLeastOneAnswer = true;
                }
            }
        }
        
        if (!hasAtLeastOneAnswer) {
            resultDiv.html('<div class="error">Please enter at least one answer in the answer boxes below the questions.</div>');
            return;
        }
        
        // Store student name for later use (MCP storage)
        WorkshopApp.currentStudentName = studentName;
        
        // Prepare data for grading (includes student name, exam questions, metadata, and syllabus context)
        const gradingData = {
            studentName: studentName,
            exam: JSON.stringify(WorkshopApp.savedExam),
            metadata: JSON.stringify(WorkshopApp.savedMetadata || {}),
            answers: JSON.stringify(studentAnswers)
        };
        
        // Disable button and show loading
        submitBtn.prop('disabled', true).html('<span class="btn-spinner"></span> Grading...');
        resultDiv.html('<div class="loading"><span class="spinner"></span> AI is grading all answers...</div>');
        
        $.ajax({
            url: endpoint,
            type: 'POST',
            data: gradingData,
            dataType: 'json',
            success: function(response) {
                // ColdFusion returns uppercase keys
                var success = response.success || response.SUCCESS;
                var data = response.data || response.DATA;
                var error = response.error || response.ERROR;
                
                if (success) {
                    WorkshopApp.displayAllGradingResults(data);
                } else {
                    WorkshopApp.showError(error || 'Failed to grade answers');
                }
            },
            error: function(xhr, status, error) {
                let errorMsg = 'Request failed: ' + error;
                try {
                    const resp = JSON.parse(xhr.responseText);
                    errorMsg = resp.error || errorMsg;
                } catch(e) {
                    // Use default error message
                }
                WorkshopApp.showError(errorMsg);
            },
            complete: function() {
                submitBtn.prop('disabled', false).html('Grade All Answers');
            }
        });
    },
    
    /**
     * Display all grading results
     */
    displayAllGradingResults: function(results) {
        let html = '<div class="success">Grading complete! Results below:</div>';
        html += '<div class="result-box" style="margin-top: 15px;">';
        
        var totalScore = 0;
        var maxScore = 0;
        
        for (var i = 0; i < results.length; i++) {
            var result = results[i];
            var grade = result.grade;
            var questionNum = result.questionNumber || (i + 1);
            var points = result.points || 0;
            
            maxScore += points;
            var earnedPoints = Math.round((grade.score / 100) * points);
            totalScore += earnedPoints;
            
            var statusClass = grade.isCorrect ? 'success' : (grade.score >= 50 ? 'warning' : 'error');
            
            html += '<div class="' + statusClass + '" style="margin: 15px 0;">';
            html += '<h4>Question ' + questionNum + ' (' + earnedPoints + '/' + points + ' points)</h4>';
            html += '<strong>Score:</strong> ' + grade.score + '%<br>';
            html += '<strong>Status:</strong> ' + (grade.isCorrect ? '✓ Correct' : '✗ Incorrect') + '<br>';
            html += '<strong>Feedback:</strong> ' + WorkshopApp.escapeHtml(grade.feedback);
            html += '</div>';
        }
        
        html += '<div style="margin-top: 20px; padding: 15px; background: #e3f2fd; border-radius: 4px; text-align: center;">';
        html += '<h3>Final Score: ' + totalScore + '/' + maxScore + ' (' + Math.round((totalScore/maxScore)*100) + '%)</h3>';
        html += '</div>';
        
        html += '</div>';
        
        $('#grading-result').html(html);
        
        // Store grading data for MCP storage demo
        WorkshopApp.lastGradingData = {
            results: results,
            finalScore: totalScore + '/' + maxScore + ' (' + Math.round((totalScore/maxScore)*100) + '%)'
        };
        
        // Show MCP storage section
        $('#mcp-storage-section').show();
    },
    
    /**
     * Store grading results via MCP (AI-orchestrated)
     */
    storeMcpResults: function(useStarter = true) {
        if (!WorkshopApp.lastGradingData) {
            $('#mcp-storage-status').html('<div class="error">No grading results available. Please grade an exam first.</div>');
            return;
        }
        
        var userRequest = $('#mcp-storage-request').val();
        if (!userRequest) {
            $('#mcp-storage-status').html('<div class="error">Please enter a request for the AI.</div>');
            return;
        }
        
        const endpoint = useStarter ? '../api/workshop/workshop-4-store-results-mcp-starter.cfm' : '../api/workshop/workshop-4-store-results-mcp-solution.cfm';
        
        $('#mcp-storage-status').html('<div class="loading"><span class="spinner"></span> AI is calling MCP storage tool...</div>');
        
        $.ajax({
            url: endpoint,
            type: 'POST',
            data: {
                userRequest: userRequest,
                gradingResults: JSON.stringify(WorkshopApp.lastGradingData.results),
                finalScore: WorkshopApp.lastGradingData.finalScore,
                examFilename: WorkshopApp.selectedExamFilename || 'unknown.json',
                studentName: WorkshopApp.currentStudentName || 'anonymous'
            },
            dataType: 'json',
            success: function(response) {
                console.log('MCP storage response:', response);
                var success = response.success || response.SUCCESS;
                var message = response.message || response.MESSAGE;
                var aiMessage = response.aiMessage || response.AIMESSAGE;
                var toolCalls = response.toolCalls || response.TOOLCALLS;
                
                if (success) {
                    var html = '<div class="success">AI Response: ' + WorkshopApp.escapeHtml(aiMessage) + '</div>';
                    
                    if (toolCalls && toolCalls.length > 0) {
                        html += '<div class="info" style="margin-top: 10px;">';
                        html += '<strong>MCP Tool Called:</strong><br>';
                        for (var i = 0; i < toolCalls.length; i++) {
                            var call = toolCalls[i];
                            var toolName = call.name || call.NAME;
                            html += '<span style="font-family: monospace; color: #2c3e50;">' + toolName + '()</span><br>';
                        }
                        html += '</div>';
                    }
                    
                    html += '<div class="note" style="margin-top: 10px;">';
                    html += '<strong>Result:</strong> ' + WorkshopApp.escapeHtml(message);
                    html += '</div>';
                    
                    $('#mcp-storage-status').html(html);
                } else {
                    $('#mcp-storage-status').html('<div class="error">Failed: ' + WorkshopApp.escapeHtml(message) + '</div>');
                }
            },
            error: function(xhr) {
                console.error('AJAX Error:', xhr);
                $('#mcp-storage-status').html('<div class="error">Network error occurred</div>');
            }
        });
    },
    
    /**
     * Load exam history (list of all generated exams)
     */
    loadExamHistory: function() {
        $.ajax({
            url: '../api/list-exams.cfm',
            type: 'GET',
            dataType: 'json',
            success: function(response) {
                console.log('Exam history response:', response);
                // ColdFusion returns uppercase keys
                var success = response.success || response.SUCCESS;
                var exams = response.exams || response.EXAMS;
                if (success && exams && exams.length > 0) {
                    WorkshopApp.displayExamHistory(exams);
                } else {
                    $('#exam-history-section').html(
                        '<div class="info">No previously generated exams found. Generate your first exam above!</div>'
                    );
                }
            },
            error: function(xhr, status, error) {
                console.error('Error loading exam history:', error, xhr.responseText);
                $('#exam-history-section').html(
                    '<div class="warning">Could not load exam history: ' + error + '</div>'
                );
            }
        });
    },
    
    /**
     * Display exam history dropdown
     */
    displayExamHistory: function(exams) {
        let html = '<div class="form-group">';
        html += '<label for="exam-history-selector">Select an exam to view:</label>';
        html += '<select id="exam-history-selector" class="form-control">';
        html += '<option value="">-- Select an exam --</option>';
        
        for (var i = 0; i < exams.length; i++) {
            var exam = exams[i];
            html += '<option value="' + exam.filename + '">';
            html += exam.generatedAt + ' - ' + exam.subject + ' - ' + exam.chapter;
            html += ' (' + exam.questionCount + ' questions, ' + exam.difficulty + ')';
            html += '</option>';
        }
        
        html += '</select>';
        html += '</div>';
        
        $('#exam-history-section').html(html);
        
        // Add change handler
        $('#exam-history-selector').on('change', function() {
            const filename = $(this).val();
            if (filename) {
                WorkshopApp.loadExamByFilename(filename);
            } else {
                $('#exam-history-display').hide();
            }
        });
    },
    
    /**
     * Load specific exam by filename
     */
    loadExamByFilename: function(filename) {
        console.log('Loading exam:', filename);
        $('#exam-content').html('<div class="loading"><span class="spinner"></span> Loading exam...</div>');
        $('#exam-history-display').show();
        
        $.ajax({
            url: '../api/get-exam-by-filename.cfm?filename=' + encodeURIComponent(filename),
            type: 'GET',
            dataType: 'json',
            success: function(response) {
                console.log('Exam load response:', response);
                // ColdFusion returns uppercase keys
                var success = response.success || response.SUCCESS;
                var data = response.data || response.DATA;
                var errorMsg = response.message || response.MESSAGE || response.error || response.ERROR || 'Unknown error occurred';
                
                if (success && data) {
                    WorkshopApp.displayExamContent(data);
                } else {
                    $('#exam-content').html('<div class="error">Could not load exam: ' + errorMsg + '</div>');
                }
            },
            error: function(xhr, status, error) {
                console.error('Error loading exam:', error, xhr.responseText);
                let errorMsg = 'Error loading exam file: ' + error;
                try {
                    const resp = JSON.parse(xhr.responseText);
                    errorMsg = resp.message || resp.error || errorMsg;
                } catch(e) {
                    // Use default error message
                }
                $('#exam-content').html('<div class="error">' + errorMsg + '</div>');
            }
        });
    },
    
    /**
     * Display exam content (for exam generator history view)
     */
    displayExamContent: function(data) {
        const exam = data.exam;
        const metadata = data.metadata;
        
        let html = '<div style="margin-bottom: 15px;">';
        html += '<strong>Subject:</strong> ' + WorkshopApp.escapeHtml(metadata.subject) + '<br>';
        html += '<strong>Chapter:</strong> ' + WorkshopApp.escapeHtml(metadata.chapter) + '<br>';
        html += '<strong>Difficulty:</strong> ' + metadata.difficulty + '<br>';
        html += '<strong>Generated:</strong> ' + metadata.generatedAt + '<br>';
        html += '<strong>Total Points:</strong> ' + (exam.totalPoints || 0);
        html += '</div>';
        
        html += '<h5>' + WorkshopApp.escapeHtml(exam.title || 'Exam Questions') + '</h5>';
        
        if (exam.questions && exam.questions.length > 0) {
            for (var idx = 0; idx < exam.questions.length; idx++) {
                var q = exam.questions[idx];
                var qPoints = q.points || q.Points || q.POINTS || 0;
                var question = q.question || q.Question || q.QUESTION || '';
                
                html += '<div style="margin: 15px 0; padding: 10px; background: white; border-left: 3px solid #007bff;">';
                html += '<strong>Question ' + (q.number || idx + 1) + ' (' + qPoints + ' points):</strong><br>';
                html += '<div style="margin: 8px 0;">' + WorkshopApp.escapeHtml(question).replace(/\n/g, '<br>') + '</div>';
                
                if (q.type === 'mcq' && q.options) {
                    html += '<div style="margin: 8px 0 8px 20px;">';
                    for (var i = 0; i < q.options.length; i++) {
                        html += '&nbsp;&nbsp;&nbsp;' + WorkshopApp.escapeHtml(q.options[i]) + '<br>';
                    }
                    html += '</div>';
                }
                
                var correctAns = q.correctAnswer || q.CorrectAnswer || q.CORRECTANSWER || '';
                html += '<div style="color: #28a745; font-weight: 600;">Correct Answer: ' + WorkshopApp.escapeHtml(correctAns) + '</div>';
                html += '</div>';
            }
        }
        
        $('#exam-content').html(html);
        $('#exam-history-display').show();
    },
    
    /**
     * Generate PDF for selected exam
     */
    generateExamPDF: function(type) {
        // Get currently selected exam filename
        var selectedFilename = $('#exam-history-selector').val();
        
        if (!selectedFilename) {
            $('#pdf-status').html('<div class="error">Please select an exam first</div>');
            return;
        }
        
        // Show loading
        $('#pdf-status').html('<div class="loading"><span class="spinner"></span> Generating PDF...</div>');
        
        var typeLabel = type === 'full' ? 'Full Exam (with Answers)' : 'Question Paper';
        
        $.ajax({
            url: '../api/generate-pdf.cfm?examFilename=' + encodeURIComponent(selectedFilename) + '&type=' + type,
            type: 'GET',
            dataType: 'json',
            success: function(response) {
                var success = response.success || response.SUCCESS;
                var message = response.message || response.MESSAGE;
                var error = response.error || response.ERROR;
                
                if (success) {
                    $('#pdf-status').html(
                        '<div class="success">' +
                        '<strong>Success!</strong> ' + message +
                        '<br>PDF saved in: <code>resources/' + message.split(':')[1].trim() + '</code>' +
                        '</div>'
                    );
                } else {
                    $('#pdf-status').html('<div class="error">Failed to generate PDF: ' + error + '</div>');
                }
            },
            error: function(xhr, status, error) {
                console.error('PDF generation error:', error, xhr.responseText);
                $('#pdf-status').html('<div class="error">Error generating PDF: ' + error + '</div>');
            }
        });
    },
    
    /**
     * AI-powered PDF generation (demonstrates function calling)
     */
    aiGeneratePDF: function(useStarter = true) {
        // Get currently selected exam filename
        var selectedFilename = $('#exam-history-selector').val();
        var userRequest = $('#pdf-request').val().trim();
        
        if (!selectedFilename) {
            $('#pdf-status').html('<div class="error">Please select an exam first</div>');
            return;
        }
        
        if (!userRequest) {
            $('#pdf-status').html('<div class="error">Please enter your request</div>');
            return;
        }
        
        // Show loading
        $('#pdf-status').html('<div class="loading"><span class="spinner"></span> AI is analyzing your request and calling the appropriate tool...</div>');
        
        const endpoint = useStarter ? '../api/workshop/workshop-3-ai-generate-pdf-starter.cfm' : '../api/workshop/workshop-3-ai-generate-pdf-solution.cfm';
        
        $.ajax({
            url: endpoint,
            type: 'POST',
            data: {
                examFilename: selectedFilename,
                request: userRequest
            },
            dataType: 'json',
            success: function(response) {
                console.log('AI PDF response:', response);
                var success = response.success || response.SUCCESS;
                var message = response.message || response.MESSAGE;
                var toolCalls = response.toolCalls || response.TOOLCALLS || [];
                var error = response.error || response.ERROR;
                
                if (success) {
                    var html = '<div class="success">';
                    html += '<strong>AI Response:</strong><br>';
                    html += WorkshopApp.escapeHtml(message);
                    
                    // Show tool calls information
                    if (toolCalls && toolCalls.length > 0) {
                        html += '<div style="margin-top: 15px; padding: 10px; background: #e7f3ff; border-left: 3px solid #2196F3;">';
                        html += '<strong>Function Tools Called:</strong><br>';
                        for (var i = 0; i < toolCalls.length; i++) {
                            var call = toolCalls[i];
                            var toolName = call.name || call.NAME || call.tool || call.TOOL;
                            var toolArgs = call.arguments || call.ARGUMENTS || '';
                            html += '<div style="margin: 5px 0;">';
                            html += '&bull; <code>' + toolName + '</code><br>';
                            if (toolArgs) {
                                html += '<span style="color: #666;">Arguments: ' + WorkshopApp.escapeHtml(toolArgs) + '</span>';
                            }
                            html += '</div>';
                        }
                        html += '</div>';
                    }
                    
                    html += '</div>';
                    $('#pdf-status').html(html);
                } else {
                    $('#pdf-status').html('<div class="error">Failed: ' + error + '</div>');
                }
            },
            error: function(xhr, status, error) {
                console.error('AI PDF generation error:', error, xhr.responseText);
                $('#pdf-status').html('<div class="error">Error: ' + error + '</div>');
            }
        });
    },
    
    /**
     * Generate PDF for selected exam in grader page
     */
    generateExamPDFFromGrader: function(type) {
        var selectedFilename = WorkshopApp.selectedExamFilename || $('#exam-paper-selector').val();
        
        if (!selectedFilename) {
            $('#pdf-status-grader').html('<div class="error">Please select an exam first</div>');
            return;
        }
        
        // Show loading
        $('#pdf-status-grader').html('<div class="loading"><span class="spinner"></span> Generating PDF...</div>');
        
        $.ajax({
            url: '../api/generate-pdf.cfm?examFilename=' + encodeURIComponent(selectedFilename) + '&type=' + type,
            type: 'GET',
            dataType: 'json',
            success: function(response) {
                var success = response.success || response.SUCCESS;
                var message = response.message || response.MESSAGE;
                var error = response.error || response.ERROR;
                
                if (success) {
                    $('#pdf-status-grader').html(
                        '<div class="success">' +
                        '<strong>Success!</strong> ' + message +
                        '<br>PDF saved in: <code>resources/' + message.split(':')[1].trim() + '</code>' +
                        '</div>'
                    );
                } else {
                    $('#pdf-status-grader').html('<div class="error">Failed to generate PDF: ' + error + '</div>');
                }
            },
            error: function(xhr, status, error) {
                console.error('PDF generation error:', error, xhr.responseText);
                $('#pdf-status-grader').html('<div class="error">Error generating PDF: ' + error + '</div>');
            }
        });
    },
    
    /**
     * AI-powered PDF generation from grader page
     */
    aiGeneratePDFFromGrader: function(useStarter = true) {
        var selectedFilename = WorkshopApp.selectedExamFilename || $('#exam-paper-selector').val();
        var userRequest = $('#pdf-request-grader').val().trim();
        
        if (!selectedFilename) {
            $('#pdf-status-grader').html('<div class="error">Please select an exam first</div>');
            return;
        }
        
        if (!userRequest) {
            $('#pdf-status-grader').html('<div class="error">Please enter your request</div>');
            return;
        }
        
        // Show loading
        $('#pdf-status-grader').html('<div class="loading"><span class="spinner"></span> AI is analyzing your request and calling the appropriate tool...</div>');
        
        const endpoint = useStarter ? '../api/workshop/workshop-3-ai-generate-pdf-starter.cfm' : '../api/workshop/workshop-3-ai-generate-pdf-solution.cfm';
        
        $.ajax({
            url: endpoint,
            type: 'POST',
            data: {
                examFilename: selectedFilename,
                request: userRequest
            },
            dataType: 'json',
            success: function(response) {
                console.log('AI PDF response:', response);
                var success = response.success || response.SUCCESS;
                var message = response.message || response.MESSAGE;
                var toolCalls = response.toolCalls || response.TOOLCALLS || [];
                var error = response.error || response.ERROR;
                
                if (success) {
                    var html = '<div class="success">';
                    html += '<strong>AI Response:</strong><br>';
                    html += WorkshopApp.escapeHtml(message);
                    
                    // Show tool calls information
                    if (toolCalls && toolCalls.length > 0) {
                        html += '<div style="margin-top: 15px; padding: 10px; background: #e7f3ff; border-left: 3px solid #2196F3;">';
                        html += '<strong>Function Tools Called:</strong><br>';
                        for (var i = 0; i < toolCalls.length; i++) {
                            var call = toolCalls[i];
                            var toolName = call.name || call.NAME || call.tool || call.TOOL;
                            var toolArgs = call.arguments || call.ARGUMENTS || '';
                            html += '<div style="margin: 5px 0;">';
                            html += '&bull; <code>' + toolName + '</code><br>';
                            if (toolArgs) {
                                html += '<span style="color: #666;">Arguments: ' + WorkshopApp.escapeHtml(toolArgs) + '</span>';
                            }
                            html += '</div>';
                        }
                        html += '</div>';
                    }
                    
                    html += '</div>';
                    $('#pdf-status-grader').html(html);
                } else {
                    $('#pdf-status-grader').html('<div class="error">Failed: ' + error + '</div>');
                }
            },
            error: function(xhr, status, error) {
                console.error('AI PDF generation error:', error, xhr.responseText);
                $('#pdf-status-grader').html('<div class="error">Error: ' + error + '</div>');
            }
        });
    }
};

/**
 * Initialize when document is ready
 */
$(document).ready(function() {
    console.log('Workshop App initialized');
    
    // Load exam selector if on grading page
    if ($('#exam-selector-section').length > 0) {
        WorkshopApp.loadSavedExam();
    }
    
    // Load exam history if on exam generator page
    if ($('#exam-history-section').length > 0) {
        WorkshopApp.loadExamHistory();
    }
});

