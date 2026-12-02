INSERT INTO users
(full_name, username, email, password_hash, role)
VALUES
('System Administrator', 'admin', 'admin@university.edu', 'admin123', 'ADMIN'),
('Registration Officer', 'officer', 'officer@university.edu', 'officer123', 'REGISTRATION_OFFICER'),
('John Student', 'johnstudent', 'john@university.edu', 'student123', 'STUDENT')
ON CONFLICT (username) DO NOTHING;-- INSERT DEPARTMENTS
INSERT INTO departments
(department_name, department_code, description)
VALUES
('Computer Science', 'CS', 'Department of Computer Science'),
('Business Administration', 'BA', 'Department of Business Administration'),
('Information Technology', 'IT', 'Department of Information Technology');

-- INSERT USERS
INSERT INTO users
(full_name, username, email, password_hash, role)
VALUES
('System Administrator', 'admin', 'admin@university.edu', 'admin123', 'ADMIN'),
('Registration Officer', 'officer', 'officer@university.edu', 'officer123', 'REGISTRATION_OFFICER'),
('John Student', 'johnstudent', 'john@university.edu', 'student123', 'STUDENT');
INSERT INTO programmes
(department_id, programme_name, programme_code, duration_years)
SELECT department_id, 'Bachelor of Computer Science', 'BCS', 4
FROM departments
WHERE department_code = 'CS'
ON CONFLICT (programme_code) DO NOTHING;

INSERT INTO programmes
(department_id, programme_name, programme_code, duration_years)
SELECT department_id, 'Bachelor of Business Administration', 'BBA', 4
FROM departments
WHERE department_code = 'BA'
ON CONFLICT (programme_code) DO NOTHING;

INSERT INTO programmes
(department_id, programme_name, programme_code, duration_years)
SELECT department_id, 'Bachelor of Information Technology', 'BIT', 4
FROM departments
WHERE department_code = 'IT'
ON CONFLICT (programme_code) DO NOTHING;
INSERT INTO students
(
    programme_id,
    student_number,
    first_name,
    last_name,
    gender,
    date_of_birth,
    phone,
    email,
    address,
    enrollment_date,
    student_status
)
SELECT
    programme_id,
    'STU001',
    'John',
    'Kamara',
    'Male',
    '2003-05-12',
    '076123456',
    'john.kamara@student.edu',
    'Freetown, Sierra Leone',
    CURRENT_DATE,
    'ACTIVE'
FROM programmes
WHERE programme_code = 'BCS'
ON CONFLICT (student_number) DO NOTHING;

INSERT INTO students
(
    programme_id,
    student_number,
    first_name,
    last_name,
    gender,
    date_of_birth,
    phone,
    email,
    address,
    enrollment_date,
    student_status
)
SELECT
    programme_id,
    'STU002',
    'Mary',
    'Conteh',
    'Female',
    '2004-08-20',
    '077123456',
    'mary.conteh@student.edu',
    'Bo, Sierra Leone',
    CURRENT_DATE,
    'ACTIVE'
FROM programmes
WHERE programme_code = 'BBA'
ON CONFLICT (student_number) DO NOTHING;

INSERT INTO students
(
    programme_id,
    student_number,
    first_name,
    last_name,
    gender,
    date_of_birth,
    phone,
    email,
    address,
    enrollment_date,
    student_status
)
SELECT
    programme_id,
    'STU003',
    'Abdul',
    'Rahman',
    'Male',
    '2003-11-15',
    '078123456',
    'abdul.rahman@student.edu',
    'Makeni, Sierra Leone',
    CURRENT_DATE,
    'ACTIVE'
FROM programmes
WHERE programme_code = 'BIT'
ON CONFLICT (student_number) DO NOTHING;
INSERT INTO admissions
(
    student_id,
    application_number,
    application_date,
    entry_qualification,
    admission_status,
    decision_date
)
SELECT
    student_id,
    'APP001',
    CURRENT_DATE,
    'WASSCE',
    'APPROVED',
    CURRENT_DATE
FROM students
WHERE student_number = 'STU001'
ON CONFLICT (application_number) DO NOTHING;


INSERT INTO admissions
(
    student_id,
    application_number,
    application_date,
    entry_qualification,
    admission_status,
    decision_date
)
SELECT
    student_id,
    'APP002',
    CURRENT_DATE,
    'WASSCE',
    'PENDING',
    NULL
FROM students
WHERE student_number = 'STU002'
ON CONFLICT (application_number) DO NOTHING;


INSERT INTO admissions
(
    student_id,
    application_number,
    application_date,
    entry_qualification,
    admission_status,
    decision_date
)
SELECT
    student_id,
    'APP003',
    CURRENT_DATE,
    'WASSCE',
    'REJECTED',
    CURRENT_DATE
FROM students
WHERE student_number = 'STU003'
ON CONFLICT (application_number) DO NOTHING;
INSERT INTO academic_sessions
(session_name, start_date, end_date, status)
VALUES
('2026/2027', '2026-09-01', '2027-07-31', 'ACTIVE'),
('2025/2026', '2025-09-01', '2026-07-31', 'COMPLETED')
ON CONFLICT (session_name) DO NOTHING;
INSERT INTO semesters
(session_id, semester_name, start_date, end_date, status)
SELECT
    session_id,
    'First Semester',
    '2026-09-01',
    '2027-01-31',
    'ACTIVE'
FROM academic_sessions
WHERE session_name = '2026/2027'
ON CONFLICT (session_id, semester_name) DO NOTHING;


INSERT INTO semesters
(session_id, semester_name, start_date, end_date, status)
SELECT
    session_id,
    'Second Semester',
    '2027-02-01',
    '2027-07-31',
    'INACTIVE'
FROM academic_sessions
WHERE session_name = '2026/2027'
ON CONFLICT (session_id, semester_name) DO NOTHING;


INSERT INTO semesters
(session_id, semester_name, start_date, end_date, status)
SELECT
    session_id,
    'First Semester',
    '2025-09-01',
    '2026-01-31',
    'COMPLETED'
FROM academic_sessions
WHERE session_name = '2025/2026'
ON CONFLICT (session_id, semester_name) DO NOTHING;


INSERT INTO semesters
(session_id, semester_name, start_date, end_date, status)
SELECT
    session_id,
    'Second Semester',
    '2026-02-01',
    '2026-07-31',
    'COMPLETED'
FROM academic_sessions
WHERE session_name = '2025/2026'
ON CONFLICT (session_id, semester_name) DO NOTHING;
INSERT INTO courses
(programme_id, course_code, course_title, credit_hours, description)
SELECT programme_id, 'CSC101', 'Introduction to Computer Science', 3,
       'Fundamentals of computer science'
FROM programmes
WHERE programme_code = 'BCS'
ON CONFLICT (course_code) DO NOTHING;

INSERT INTO courses
(programme_id, course_code, course_title, credit_hours, description)
SELECT programme_id, 'CSC102', 'Programming Fundamentals', 4,
       'Introduction to programming'
FROM programmes
WHERE programme_code = 'BCS'
ON CONFLICT (course_code) DO NOTHING;

INSERT INTO courses
(programme_id, course_code, course_title, credit_hours, description)
SELECT programme_id, 'BUS101', 'Principles of Management', 3,
       'Introduction to business management'
FROM programmes
WHERE programme_code = 'BBA'
ON CONFLICT (course_code) DO NOTHING;

INSERT INTO courses
(programme_id, course_code, course_title, credit_hours, description)
SELECT programme_id, 'BUS102', 'Business Communication', 3,
       'Communication skills for business'
FROM programmes
WHERE programme_code = 'BBA'
ON CONFLICT (course_code) DO NOTHING;

INSERT INTO courses
(programme_id, course_code, course_title, credit_hours, description)
SELECT programme_id, 'IT101', 'Introduction to Information Technology', 3,
       'Fundamentals of information technology'
FROM programmes
WHERE programme_code = 'BIT'
ON CONFLICT (course_code) DO NOTHING;

INSERT INTO courses
(programme_id, course_code, course_title, credit_hours, description)
SELECT programme_id, 'IT102', 'Database Fundamentals', 4,
       'Introduction to database systems'
FROM programmes
WHERE programme_code = 'BIT'
ON CONFLICT (course_code) DO NOTHING;
INSERT INTO course_offerings
(course_id, semester_id, capacity, status)
SELECT
    c.course_id,
    s.semester_id,
    100,
    'OPEN'
FROM courses c
CROSS JOIN semesters s
INNER JOIN academic_sessions a
ON s.session_id = a.session_id
WHERE a.session_name = '2026/2027'
AND s.semester_name = 'First Semester'
ON CONFLICT (course_id, semester_id) DO NOTHING;
INSERT INTO course_registrations
(student_id, offering_id, registration_status)
SELECT
    s.student_id,
    co.offering_id,
    'REGISTERED'
FROM students s
CROSS JOIN course_offerings co
INNER JOIN courses c
ON co.course_id = c.course_id
INNER JOIN semesters sem
ON co.semester_id = sem.semester_id
INNER JOIN academic_sessions a
ON sem.session_id = a.session_id
INNER JOIN admissions adm
ON adm.student_id = s.student_id
WHERE s.student_number = 'STU001'
AND adm.admission_status = 'APPROVED'
AND co.status = 'OPEN'
AND a.session_name = '2026/2027'
AND sem.semester_name = 'First Semester'
AND c.course_code IN ('CSC101', 'CSC102')
ON CONFLICT (student_id, offering_id) DO NOTHING;