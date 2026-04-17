-- Tao database
CREATE database university_management;
USE university_management; 

-- 1. Bang students
CREATE TABLE students (
    id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birthday DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Bang teachers
CREATE TABLE teachers (
    id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    specialization VARCHAR(100)
);

-- 3. Bang courses
CREATE TABLE courses (
    id VARCHAR(20) PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    numberOfLessons INT NOT NULL,
    `description` TEXT,
    teacher_id VARCHAR(20),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE CASCADE
);

-- 4. Bang enrollments
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20),
    course_id VARCHAR(20),
    enroll_date DATE DEFAULT (CURRENT_DATE),
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

-- 5. Bang scores
CREATE TABLE scores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20),
    course_id VARCHAR(20),
    midTermsScore DECIMAL(4,2) CHECK(midTermsScore >= 0 AND midTermsScore <= 10),
    finalScore DECIMAL(4,2) CHECK(finalScore >= 0 AND finalScore <= 10),
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

-- 2.1 Du lieu sinh vien
INSERT INTO students (id, full_name, birthday, email) VALUES  
('B25DTCN200', 'Nguyen Van An', '2006-05-15', 'an.nv@gmail.com'),
('B25DTCN216', 'Than Van Minh Tuyen', '2007-01-01', 'tuyen.tvm@student.edu.vn'),
('B25DTCN300', 'Le Thi Binh', '2006-11-20', 'binh.lt@gmail.com'),
('B25DTCN400', 'Tran Minh Duc', '2005-02-10', 'duc.tm@outlook.com'),
('B25DTCN500', 'Hoang An Nhien', '2006-09-30', 'nhien.ha@gmail.com');

-- 2.2 Du lieu giang vien
INSERT INTO teachers (id, full_name, email, specialization) VALUES  
('T01', 'Dr. Smith', 'smith@univ.edu', 'Database & MySQL'),
('T02', 'Ms. Maria', 'maria@univ.edu', 'Web Technologies'),
('T03', 'Mr. Robert', 'robert@univ.edu', 'Java Programming'),
('T04', 'Dr. Brown', 'brown@univ.edu', 'Cloud Computing'),
('T05', 'Ms. Linda', 'linda@univ.edu', 'UI/UX Design');

-- 2.3 Du lieu khoa hoc
INSERT INTO courses (id, title, numberOfLessons, `description`, teacher_id) VALUES  
('C01', 'MySQL Pro', 12, 'Learn CRUD and Constraints', 'T01'),
('C02', 'Frontend Dev', 15, 'HTML, CSS, Bootstrap', 'T02'),
('C03', 'Java Core', 20, 'OOP and Basics', 'T03'),
('C04', 'Cloud AWS', 10, 'Introduction to AWS', 'T04'),
('C05', 'Graphic Design', 14, 'Photoshop and Figma', 'T05');

-- 2.4 Du lieu dang ky
INSERT INTO enrollments (student_id, course_id, enroll_date) VALUES  
('B25DTCN216', 'C01', '2026-03-01'),
('B25DTCN216', 'C02', '2026-03-05'),
('B25DTCN200', 'C01', '2026-03-02'),
('B25DTCN300', 'C03', '2026-03-10'),
('B25DTCN400', 'C05', '2026-03-12');

-- 2.5 Du lieu bang diem
INSERT INTO scores (student_id, course_id, midTermsScore, finalScore) VALUES  
('B25DTCN216', 'C01', 9.5, 9.0),
('B25DTCN216', 'C02', 8.5, 9.0),
('B25DTCN200', 'C01', 7.0, 7.5),
('B25DTCN300', 'C03', 6.5, 8.0),
('B25DTCN400', 'C05', 9.0, 9.5);

-- 1. Cập nhật email cho sinh viên 
UPDATE students 
SET email = 'tuyen.minh.than@gmail.com' 
WHERE id = 'B25DTCN216';

-- 2. Cập nhật mô tả cho một khóa học
UPDATE courses 
SET `description` = 'Chuyên sâu về truy vấn SQL và tối ưu hóa Database' 
WHERE id = 'C01';

-- 3. Cập nhật điểm cuối kỳ cho một sinh viên (Ví dụ: Chấm phúc khảo)
UPDATE scores 
SET finalScore = 10.0 
WHERE student_id = 'B25DTCN216' AND course_id = 'C01';

-- 1. Xóa một lượt đăng ký học không hợp lệ (Ví dụ: Xóa lượt đăng ký ID số 5)
DELETE FROM enrollments 
WHERE enrollment_id = 5;

-- 2. Xóa kết quả học tập tương ứng
DELETE FROM scores 
WHERE student_id = 'B25DTCN300' AND course_id = 'C03';

-- 1. Lấy danh sách tất cả sinh viên
SELECT * FROM students;

-- 2. Lấy danh sách giảng viên
SELECT * FROM teachers;

-- 3. Lấy danh sách các khóa học
SELECT * FROM courses;

-- 4. Lấy thông tin các lượt đăng ký khóa học
SELECT student_id, course_id, enroll_date FROM enrollments;

-- 5. Lấy thông tin các lần đánh giá kết quả (Bảng điểm)
SELECT student_id, course_id, midTermsScore, finalScore FROM scores;
