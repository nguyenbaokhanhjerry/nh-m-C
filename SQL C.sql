create database course;
use course;

-- câu 1
-- tạo bảng sesions
create table sessions (
session_id int primary key,
session_title varchar(150) not null,
session_description varchar(225),
session_status int not null default 1
);

-- tạo bảng lessons có khóa ngoại liên kết
create table lessons (
lesson_id int primary key,
lesson_title varchar(150) not null,
lesson_content varchar(500) not null,
lesson_status int not null,
session_id int not null,
foreign key (session_id) references sessions(session_id)
);

-- thêm cột duration vào bảng lessons
alter table lessons
add duration int;

-- câu 2
-- thêm dữ liệu ít nhất 2 sesions
INSERT INTO sessions (session_id, session_title, session_description, session_status)
VALUES 
(1, 'Thiết kế CSDL xây dựng ERD', 'Học về CSDL và sơ đồ ERD', 1),
(2, 'SQL Commands-Nhóm lệnh DDL', 'Các kiểu dữ liệu, các loại ràng buộc, tạo bảng', 1);

-- thêm lessons cho session 1 (>=3 lessons)
INSERT INTO lessons (lesson_id, lesson_title, lesson_content, lesson_status, session_id, duration)
VALUES 
(1, 'Giới thiệu về cơ sở dữ liệu', 'Giới thiệu database', 1, 1, 30),
(2, 'Giới thiệu về hệ quản trị CSDL MySQL', 'Giói thiệu MySQL', 1, 1, 45),
(3, 'Xây dựng mô hình quan hệ thực thể', 'Mô hình ERD', 0, 1, 40);

-- thêm lessons cho session 2 (>=3 lessons)
INSERT INTO lessons (lesson_id, lesson_title, lesson_content, lesson_status, session_id, duration)
VALUES 
(4, 'Các kiểu dữ liệu trong SQL','Các kiểu dữ liệu', 1, 2, 50),
(5, 'Các loại ràng buộc trong SQL','Các loại ràng buộc', 1, 2, 55),
(6, 'Tạo bảng trong CSDL', N'Hãy tưởng tượng bạn đã có trong tay một bản vẽ thiết kế nhà cực kỳ chi tiết (Mô hình ERD đã học ở bài trước). Tuy nhiên, bản vẽ vẫn chỉ là tờ giấy. Để có chỗ ở, bạn phải thuê thợ xây, mua gạch đá và bắt đầu dựng móng, xây tường. Trong thế giới dữ liệu, việc chuyển từ bản vẽ ERD sang các bảng thực tế trong MySQL cũng giống như vậy. Nếu bạn không biết cách "ra lệnh" cho hệ thống tạo ra các bảng này, mọi ý tưởng thiết kế của bạn sẽ mãi mãi chỉ nằm trên giấy.', 1, 2, 70);

-- câu 3
-- lấy danh sách tất cả lessons (không dùng SELECT *)
SELECT 
    lesson_id,
    lesson_title,
    lesson_content,
    lesson_status,
    session_id,
    duration
FROM lessons;

-- lấy lessons theo session_id cụ thể
SELECT 
    lesson_id,
    lesson_title,
    lesson_status,
    duration
FROM lessons
WHERE session_id = 1;

-- lấy lessons có trạng thái = 1
SELECT 
    lesson_id,
    lesson_title,
    session_id
FROM lessons
WHERE lesson_status = 1;

-- lấy danh sách lesson_title
SELECT lesson_title 
FROM lessons;

-- câu 4

-- cập nhật tên lesson theo lesson_id
UPDATE lessons
SET lesson_title = 'Lesson 1: CREATE TABLE - Cơ bản'
WHERE lesson_id = 1;

-- cập nhật trạng thái lesson theo session (ví dụ: tắt hết lessons của session 2)
UPDATE lessons
SET lesson_status = 0
WHERE session_id = 2;

-- câu 5

-- 1. Xóa lesson theo lesson_id
DELETE FROM lessons 
WHERE lesson_id = 2;

-- 2. Xóa session và nêu rõ ảnh hưởng
/*
    Nếu cố gắng xóa session mà chưa xóa lessons thuộc về nó:
    DELETE FROM sessions WHERE session_id = 1;
    → Sẽ bị lỗi vì có ràng buộc khóa ngoại (Foreign Key) từ bảng lessons.
*/
