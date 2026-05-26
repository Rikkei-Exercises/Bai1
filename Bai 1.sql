create database student_information;

-- Tạo schema --
create  schema student_information;

-- Tạo bảng --
create table student_information.students(
    student_id serial primary key ,
    student_name varchar(50) not null ,
    age int check ( age > 0 ),
    major varchar(50) not null,
    gpa decimal(3,2)

);

insert  into  student_information.students(student_id, student_name, age, major, gpa)
values ('1', 'An', 20, 'CNTT', 3.5),
       ('2', 'Bình', 21, 'Toán', 3.2),
       ('3', 'Cường', 22, 'CNTT', 3.8),
       ('4', 'Dương', 20, 'Vật lý', 3.0),
       ('5', 'Em', 21, 'CNTT', 2.9);
-- 1. Thêm sinh viên mới --
insert into student_information.students(student_id, student_name, age, major, gpa)
values (6, 'Hùng', 23, 'Hoa học', 3.4);

select  * from  student_information.students;

-- Cập nhật GPA của sv Bình thành 3.6 --
update student_information.students
set gpa = 3.6
where (student_name ILIKE ('%Bình%'));

-- Xóa sinh viên có GPA thấp hơn 3.0 --
delete from student_information.students
where gpa < 3.0;

-- Liệt kê tất cả sinh viên, chỉ hiển thị tên và chuyên ngành, sắp xếp theo GPA giảm dần --
select student_name, major
    from student_information.students
order by gpa desc ;

-- Liệt kê tên sinh viên đầu tiên tìm thấy có chuyên ngành "CNTT" --
select student_name
from student_information.students
where (major ilike ('%CNTT%'))
LIMIT 1;

-- Liệt kê sinh viên có GPA từ 3.0 đến 3.6 --
SELECT student_name, gpa
from student_information.students
where (gpa between 3.0 and 3.6);

-- Liệt kê sinh viên có tên bắt đầu bằng chữ 'C' (sử dụng LIKE/ILIKE) --
select student_name
from student_information.students
where (student_name ilike 'C%');

-- Hiển thị 3 sinh viên đầu tiên theo thứ tự tên tăng dần, hoặc lấy từ sinh viên thứ 2 đến thứ 4 bằng LIMIT và OFFSET --
select student_name
from student_information.students
order by student_name asc
limit 3;

-- Lấy từ sinh viên thu 2 đến thứ 4
select student_name
from student_information.students
order by student_name asc
limit 3 offset  1;
