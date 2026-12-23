```mermaid
erDiagram
    USERS {
        int user_id PK
        varchar full_name
        varchar email UK
        varchar password_hash
        varchar role "teacher | student"
    }
    COURSES {
        int course_id PK
        int teacher_id FK
        varchar title
    }
    ENROLLMENTS {
        int enrollment_id PK
        int course_id FK
        int student_id FK
    }
    ASSIGNMENTS {
        int assignment_id PK
        int course_id FK
        varchar title
        text description
        timestamp due_date
        numeric max_score
    }
    SUBMISSIONS {
        int submission_id PK
        int assignment_id FK
        int student_id FK
        timestamp submitted_at
        text content
        varchar status "submitted | checked | returned"
    }
    GRADES {
        int grade_id PK
        int submission_id FK,UK
        numeric score
        text comment
        int graded_by FK
        timestamp graded_at
    }
    LESSONS {
        int lesson_id PK
        int course_id FK
        varchar topic
        date lesson_date
    }
    ATTENDANCE {
        int attendance_id PK
        int lesson_id FK
        int student_id FK
        varchar status "present | absent | late"
        int marked_by FK
        timestamp marked_at
    }

    USERS ||--o{ COURSES : "ведёт (teacher)"
    USERS ||--o{ ENROLLMENTS : "записан (student)"
    COURSES ||--o{ ENROLLMENTS : "имеет"
    COURSES ||--o{ ASSIGNMENTS : "содержит"
    COURSES ||--o{ LESSONS : "содержит"
    ASSIGNMENTS ||--o{ SUBMISSIONS : "имеет"
    USERS ||--o{ SUBMISSIONS : "сдаёт (student)"
    SUBMISSIONS ||--|| GRADES : "получает"
    USERS ||--o{ GRADES : "выставляет (teacher)"
    LESSONS ||--o{ ATTENDANCE : "имеет"
    USERS ||--o{ ATTENDANCE : "отмечает (teacher)"
```
