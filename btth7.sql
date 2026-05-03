
-- 1. Tìm những sinh viên có độ tuổi trẻ hơn sinh viên có mã "SV001"
SELECT 
    full_name,
    student_code,
    birth_date
FROM students
WHERE birth_date > (
    SELECT birth_date 
    FROM students 
    WHERE student_code = 'SV001'
);

-- 2. Tìm thông tin (Tên, Mã SV, Điểm) của thủ khoa môn "Tiếng Anh Giao Tiếp"
SELECT 
    s.full_name,
    s.student_code,
    e.score
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 ON e2.course_id = c2.id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);


-- 3. Tìm những sinh viên chưa đăng ký bất kỳ khóa học nào
SELECT 
    s.full_name,
    s.student_code
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
WHERE e.course_id IS NULL;


-- 4. Xóa hoàn toàn khóa học "Triết học" khỏi hệ thống mà không bị lỗi
-- Bước 1: Xóa dữ liệu đăng ký liên quan đến khóa học "Triết học"
DELETE FROM enrollments
WHERE course_id = (
    SELECT id FROM courses WHERE course_name = 'Triết học'
);

-- Bước 2: Xóa khóa học "Triết học" khỏi bảng courses
DELETE FROM courses
WHERE course_name = 'Triết học';
