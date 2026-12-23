```mermaid
erDiagram
    USERS {
        int user_id PK
        varchar full_name
        varchar email UK
        varchar password_hash
        varchar role "teacher | student"
    }

    ASSIGNMENTS {
        int assignment_id PK
        int teacher_id FK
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
        int teacher_id FK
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

    USERS ||--o{ ASSIGNMENTS : "создаёт"
    USERS ||--o{ SUBMISSIONS : "сдаёт"
    USERS ||--o{ GRADES : "выставляет"
    USERS ||--o{ LESSONS : "ведёт"
    ASSIGNMENTS ||--o{ SUBMISSIONS : "имеет"
    SUBMISSIONS ||--|| GRADES : "получает"
    LESSONS ||--o{ ATTENDANCE : "имеет"
```
