-- 1. Average score for each student
SELECT s.student_name, AVG(p.score) AS average_score
FROM students s
JOIN progress p ON s.student_id = p.student_id
GROUP BY s.student_name
ORDER BY average_score DESC;

-- 2. Attendance rate for each student
SELECT 
    s.student_name,
    COUNT(a.attendance_id) AS total_lessons,
    SUM(CASE WHEN a.attended = 'Yes' THEN 1 ELSE 0 END) AS attended_lessons,
    ROUND(
        SUM(CASE WHEN a.attended = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.attendance_id),
        2
    ) AS attendance_rate
FROM students s
JOIN attendance a ON s.student_id = a.student_id
GROUP BY s.student_name
ORDER BY attendance_rate DESC;

-- 3. Average score by lesson topic
SELECT l.topic, AVG(p.score) AS average_score
FROM lessons l
JOIN progress p ON l.lesson_id = p.lesson_id
GROUP BY l.topic
ORDER BY average_score DESC;

-- 4. Students who scored below 70
SELECT s.student_name, l.topic, p.score
FROM students s
JOIN progress p ON s.student_id = p.student_id
JOIN lessons l ON p.lesson_id = l.lesson_id
WHERE p.score < 70
ORDER BY p.score ASC;

-- 5. Student improvement from first to last recorded score
SELECT 
    s.student_name,
    MIN(p.score) AS lowest_score,
    MAX(p.score) AS highest_score,
    MAX(p.score) - MIN(p.score) AS improvement
FROM students s
JOIN progress p ON s.student_id = p.student_id
GROUP BY s.student_name
ORDER BY improvement DESC;

-- 6. Number of students by English level
SELECT english_level, COUNT(student_id) AS number_of_students
FROM students
GROUP BY english_level;

-- 7. Lessons with the highest attendance
SELECT 
    l.topic,
    COUNT(a.attendance_id) AS total_records,
    SUM(CASE WHEN a.attended = 'Yes' THEN 1 ELSE 0 END) AS attended_count
FROM lessons l
JOIN attendance a ON l.lesson_id = a.lesson_id
GROUP BY l.topic
ORDER BY attended_count DESC;
