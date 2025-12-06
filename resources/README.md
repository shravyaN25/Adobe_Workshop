# Resources Folder

This folder stores generated exam papers and other workshop-generated content.

## Files

### `questionspaper.json`
Latest generated exam (used by Workshop 2 for grading). Contains:
- **exam**: The generated exam questions (title, questions array, total points)
- **metadata**: Generation info (timestamp, subject, chapter, difficulty)

### `exam_YYYYMMDD_HHMMSS.json`
Timestamped exam history files. Each exam generation creates a unique timestamped file for historical reference. You can view these in the "Previously Generated Exams" section.

## Structure

```json
{
  "exam": {
    "title": "Class 10 Physics Exam",
    "subject": "Physics",
    "chapter": "Light - Reflection and Refraction",
    "totalPoints": 50,
    "questions": [...]
  },
  "metadata": {
    "generatedAt": "2025-11-25 12:15:30",
    "subject": "Class 10 Physics",
    "chapter": "Light - Reflection and Refraction",
    "difficulty": "medium"
  }
}
```

## Usage

**Workshop 1 (Generate):**
- Generates exam
- Saves to both:
  - `exam_YYYYMMDD_HHMMSS.json` (timestamped history)
  - `questionspaper.json` (latest/default for grading)
- View all previously generated exams in the history dropdown

**Workshop 2 (Grade):**
- Reads from `questionspaper.json`
- Loads questions for grading
- Uses saved correct answers

## Notes

- Files are persistent across sessions
- Can be inspected/edited directly
- Exam history maintained with unique timestamps
- All generated files are ignored by Git

