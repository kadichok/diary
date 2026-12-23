```mermaid
erDiagram
    USERS {
        int user_id PK
        varchar full_name
        varchar email UK
        varchar password_hash
        varchar role
    }
    ASSIGNMENTS {
        int assignment_id PK
        int teacher_id FK
        varchar title
        timestamp due_date
        numeric max_score
    }
    SUBMISSIONS {
        int submission_id PK
        int assignment_id FK
        int student_id FK
        varchar status
    }
    GRADES {
        int grade_id PK
        int submission_id FK
        numeric score
        int graded_by FK
    }
    LESSONS {
        int lesson_id PK
        int teacher_id FK
        date lesson_date
    }
    ATTENDANCE {
        int attendance_id PK
        int lesson_id FK
        int student_id FK
        varchar status
        int marked_by FK
    }

    USERS ||--o{ ASSIGNMENTS : "создаёт"
    USERS ||--o{ SUBMISSIONS : "сдаёт"
    USERS ||--o{ GRADES : "выставляет"
    USERS ||--o{ LESSONS : "ведёт"
    ASSIGNMENTS ||--o{ SUBMISSIONS : "имеет"
    SUBMISSIONS ||--|| GRADES : "получает"
    LESSONS ||--o{ ATTENDANCE : "имеет"
```
