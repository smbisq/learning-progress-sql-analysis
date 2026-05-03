CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    age INT,
    english_level VARCHAR(50)
);

CREATE TABLE lessons (
    lesson_id INT PRIMARY KEY,
    lesson_date DATE,
    topic VARCHAR(100)
);

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    lesson_id INT,
    attended VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (lesson_id) REFERENCES lessons(lesson_id)
);

CREATE TABLE progress (
    progress_id INT PRIMARY KEY,
    student_id INT,
    lesson_id INT,
    score INT,
    feedback VARCHAR(255),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (lesson_id) REFERENCES lessons(lesson_id)
);
