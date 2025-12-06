# PDF Files Folder

This folder stores generated PDF files for exam papers.

## Generated PDFs:

### Full Exam PDFs (with answers)
- Filename format: `full_exam_YYYYMMDD_HHMMSS.pdf`
- Contains: Questions + Correct Answers
- Purpose: Teacher reference, answer key

### Question Paper PDFs (without answers)
- Filename format: `question_paper_YYYYMMDD_HHMMSS.pdf`
- Contains: Questions only with answer spaces
- Purpose: Student exam sheets, printing for distribution

## Generation

PDFs are generated using function tools via AI:
- `generateFullExamPDF(examFilename)` - Creates full exam with answers
- `generateQuestionPaperPDF(examFilename)` - Creates question paper only

All generated PDF files are ignored by Git.



