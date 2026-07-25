-- ============================================================
-- SAPMS - Student Academic Performance Monitoring System
-- PostgreSQL Database Schema — DEPLOYMENT VERSION (for Render.com)
-- ============================================================
-- Note: Render's PostgreSQL dashboard lets you run this directly
-- via the "psql" connect command shown on your database page.

-- ── Students table ──
CREATE TABLE IF NOT EXISTS students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    class VARCHAR(5) NOT NULL,
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('Male', 'Female', 'Other')),
    attendance INT NOT NULL DEFAULT 100 CHECK (attendance BETWEEN 0 AND 100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ── Grades table ──
CREATE TABLE IF NOT EXISTS grades (
    id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    subject VARCHAR(60) NOT NULL,
    assessment_type VARCHAR(20) NOT NULL CHECK (assessment_type IN ('quiz','midterm','assignment','final')),
    score INT NOT NULL CHECK (score BETWEEN 0 AND 100),
    entered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ── Indexes for performance ──
CREATE INDEX IF NOT EXISTS idx_grades_student ON grades(student_id);
CREATE INDEX IF NOT EXISTS idx_students_class ON students(class);

-- ── Sample seed data ──
INSERT INTO students (name, class, gender, attendance) VALUES
('Aisha Malik',      'A', 'Female', 92),
('Carlos Rivera',    'A', 'Male',   68),
('Priya Nair',       'B', 'Female', 85),
('James Okonkwo',    'B', 'Male',   55),
('Lin Mei',          'C', 'Female', 96),
('Omar Hassan',      'C', 'Male',   78),
('Sophie Dupont',    'D', 'Female', 88),
('Marcus Tan',       'D', 'Male',   71),
('Fatima Al-Rashid', 'A', 'Female', 91),
('David Kim',        'B', 'Male',   60),
('Elena Petrova',    'C', 'Female', 83),
('Ahmed Saeed',      'D', 'Male',   74);

INSERT INTO grades (student_id, subject, assessment_type, score) VALUES
(1, 'Mathematics',        'midterm',    88),
(1, 'English',            'quiz',       75),
(1, 'Science',            'assignment', 90),
(2, 'Mathematics',        'midterm',    42),
(2, 'English',            'quiz',       58),
(3, 'Mathematics',        'final',      79),
(3, 'Science',            'midterm',    85),
(4, 'Mathematics',        'final',      34),
(4, 'History',            'quiz',       48),
(5, 'Computer Studies',   'assignment', 95),
(5, 'English',            'final',      88),
(6, 'History',            'midterm',    71),
(7, 'Science',            'final',      83),
(8, 'Mathematics',        'midterm',    62),
(9, 'English',            'final',      91),
(10,'Science',            'quiz',       45),
(11,'Computer Studies',   'assignment', 78),
(12,'Physical Education', 'assignment', 69);
