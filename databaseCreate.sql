CREATE DATABASE diary_db;

-- ========== ПОЛЬЗОВАТЕЛИ ==========
CREATE TABLE users (
    user_id       SERIAL PRIMARY KEY,
    full_name     VARCHAR(200) NOT NULL,
    email         VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role          VARCHAR(20) NOT NULL CHECK (role IN ('teacher','student'))
);

-- ========== КУРСЫ ==========
CREATE TABLE courses (
    course_id  SERIAL PRIMARY KEY,
    title      VARCHAR(200) NOT NULL,
    teacher_id INT NOT NULL REFERENCES users(user_id)
);

-- ========== ЗАЧИСЛЕНИЕ НА КУРС ==========
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    course_id     INT NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    student_id    INT NOT NULL REFERENCES users(user_id),
    UNIQUE (course_id, student_id)
);

-- ========== ЗАДАНИЯ ==========
CREATE TABLE assignments (
    assignment_id SERIAL PRIMARY KEY,
    course_id     INT NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    title         VARCHAR(200) NOT NULL,
    description   TEXT,
    due_date      TIMESTAMP,
    max_score     NUMERIC(5,2) NOT NULL DEFAULT 100
);

-- ========== СДАЧА ЗАДАНИЙ ==========
CREATE TABLE submissions (
    submission_id SERIAL PRIMARY KEY,
    assignment_id INT NOT NULL REFERENCES assignments(assignment_id) ON DELETE CASCADE,
    student_id    INT NOT NULL REFERENCES users(user_id),
    submitted_at  TIMESTAMP DEFAULT NOW(),
    content       TEXT,
    status        VARCHAR(20) NOT NULL DEFAULT 'submitted'
                  CHECK (status IN ('submitted','checked','returned')),
    UNIQUE (assignment_id, student_id)
);

-- ========== ОЦЕНКИ ==========
CREATE TABLE grades (
    grade_id      SERIAL PRIMARY KEY,
    submission_id INT UNIQUE NOT NULL REFERENCES submissions(submission_id) ON DELETE CASCADE,
    score         NUMERIC(5,2) NOT NULL,
    comment       TEXT,
    graded_by     INT NOT NULL REFERENCES users(user_id),
    graded_at     TIMESTAMP DEFAULT NOW()
);

-- ========== ЗАНЯТИЯ ==========
CREATE TABLE lessons (
    lesson_id   SERIAL PRIMARY KEY,
    course_id   INT NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    topic       VARCHAR(200),
    lesson_date DATE NOT NULL
);

-- ========== ПОСЕЩАЕМОСТЬ ==========
CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    lesson_id     INT NOT NULL REFERENCES lessons(lesson_id) ON DELETE CASCADE,
    student_id    INT NOT NULL REFERENCES users(user_id),
    status        VARCHAR(20) NOT NULL
                  CHECK (status IN ('present','absent','late')),
    marked_by     INT NOT NULL REFERENCES users(user_id),
    marked_at     TIMESTAMP DEFAULT NOW(),
    UNIQUE (lesson_id, student_id)
);

-- ========== ИНДЕКСЫ ПО FK ==========
CREATE INDEX idx_courses_teacher     ON courses(teacher_id);
CREATE INDEX idx_enrollments_student ON enrollments(student_id);
CREATE INDEX idx_assignments_course  ON assignments(course_id);
CREATE INDEX idx_submissions_student ON submissions(student_id);
CREATE INDEX idx_submissions_assign  ON submissions(assignment_id);
CREATE INDEX idx_lessons_course      ON lessons(course_id);
CREATE INDEX idx_attendance_student  ON attendance(student_id);
