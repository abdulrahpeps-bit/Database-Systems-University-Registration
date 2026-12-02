CREATE DATABASE university_registration_db;
-- UNIVERSITY STUDENT ADMISSION AND COURSE REGISTRATION
-- DATABASE: university_registration_db

-- 1. USERS TABLE
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(30) NOT NULL
        CHECK (role IN ('ADMIN', 'REGISTRATION_OFFICER', 'STUDENT')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. DEPARTMENTS TABLE
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT
);

-- 3. PROGRAMMES TABLE
CREATE TABLE programmes (
    programme_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL,
    programme_name VARCHAR(120) NOT NULL,
    programme_code VARCHAR(20) NOT NULL UNIQUE,
    duration_years INTEGER NOT NULL CHECK (duration_years > 0),

    CONSTRAINT fk_programme_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- 4. STUDENTS TABLE
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE,
    programme_id INTEGER NOT NULL,
    student_number VARCHAR(30) NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(15) NOT NULL
        CHECK (gender IN ('Male', 'Female', 'Other')),
    date_of_birth DATE NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100) NOT NULL UNIQUE,
    address TEXT,
    enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    student_status VARCHAR(20) NOT NULL DEFAULT 'PENDING'
        CHECK (student_status IN
        ('PENDING', 'ACTIVE', 'SUSPENDED', 'GRADUATED', 'WITHDRAWN')),

    CONSTRAINT fk_student_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_student_programme
        FOREIGN KEY (programme_id)
        REFERENCES programmes(programme_id)
);

-- 5. ADMISSIONS TABLE
CREATE TABLE admissions (
    admission_id SERIAL PRIMARY KEY,
    student_id INTEGER NOT NULL,
    application_number VARCHAR(30) NOT NULL UNIQUE,
    application_date DATE NOT NULL DEFAULT CURRENT_DATE,
    entry_qualification VARCHAR(100) NOT NULL,
    admission_status VARCHAR(20) NOT NULL DEFAULT 'PENDING'
        CHECK (admission_status IN ('PENDING', 'APPROVED', 'REJECTED')),
    decision_date DATE,

    CONSTRAINT fk_admission_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT chk_admission_decision_date
        CHECK (
            (admission_status = 'PENDING' AND decision_date IS NULL)
            OR
            (admission_status IN ('APPROVED', 'REJECTED')
             AND decision_date IS NOT NULL)
        )
);

-- 6. ACADEMIC SESSIONS TABLE
CREATE TABLE academic_sessions (
    session_id SERIAL PRIMARY KEY,
    session_name VARCHAR(20) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'INACTIVE'
        CHECK (status IN ('ACTIVE', 'INACTIVE', 'COMPLETED')),

    CONSTRAINT chk_session_dates
        CHECK (end_date > start_date)
);

-- 7. SEMESTERS TABLE
CREATE TABLE semesters (
    semester_id SERIAL PRIMARY KEY,
    session_id INTEGER NOT NULL,
    semester_name VARCHAR(30) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'INACTIVE'
        CHECK (status IN ('ACTIVE', 'INACTIVE', 'COMPLETED')),

    CONSTRAINT fk_semester_session
        FOREIGN KEY (session_id)
        REFERENCES academic_sessions(session_id),

    CONSTRAINT uq_session_semester
        UNIQUE (session_id, semester_name),

    CONSTRAINT chk_semester_dates
        CHECK (end_date > start_date)
);

-- 8. COURSES TABLE
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    programme_id INTEGER NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_title VARCHAR(120) NOT NULL,
    credit_hours INTEGER NOT NULL CHECK (credit_hours > 0),
    description TEXT,

    CONSTRAINT fk_course_programme
        FOREIGN KEY (programme_id)
        REFERENCES programmes(programme_id)
);

-- 9. COURSE OFFERINGS TABLE
CREATE TABLE course_offerings (
    offering_id SERIAL PRIMARY KEY,
    course_id INTEGER NOT NULL,
    semester_id INTEGER NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN'
        CHECK (status IN ('OPEN', 'CLOSED')),

    CONSTRAINT fk_offering_course
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id),

    CONSTRAINT fk_offering_semester
        FOREIGN KEY (semester_id)
        REFERENCES semesters(semester_id),

    CONSTRAINT uq_course_semester
        UNIQUE (course_id, semester_id)
);

-- 10. COURSE REGISTRATIONS TABLE
CREATE TABLE course_registrations (
    registration_id SERIAL PRIMARY KEY,
    student_id INTEGER NOT NULL,
    offering_id INTEGER NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    registration_status VARCHAR(20) NOT NULL DEFAULT 'REGISTERED'
        CHECK (registration_status IN
        ('REGISTERED', 'DROPPED', 'COMPLETED')),

    CONSTRAINT fk_registration_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_registration_offering
        FOREIGN KEY (offering_id)
        REFERENCES course_offerings(offering_id),

    CONSTRAINT uq_student_offering
        UNIQUE (student_id, offering_id)
);