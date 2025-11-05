-- create database season4;

create schema bt_gioi_1;
set search_path to bt_gioi_1;

create table students (
    id serial primary key,
    name varchar(50),
    age int,
    major varchar(50),
    gpa decimal(3,2)
);

create table scholarships (
    id serial primary key,
    student_id int references students(id),
    name varchar(50),
    amount decimal(10,2),
    year int
);

insert into students (name, age, major, gpa) values
	('An', 20, 'CNTT', 3.5),
	('Bình', 21, 'Toán', 3.2),
	('Cường', 22, 'CNTT', 3.8),
	('Dương', 20, 'Vật lý', 3.0),
	('Em', 21, 'CNTT', 2.9);

insert into scholarships (student_id, name, amount, year) values
	(1, 'Học bổng xuất sắc', 1000, 2025),
	(3, 'Học bổng xuất sắc', 1200, 2025),
	(2, 'Học bổng khuyến khích', 500, 2025),
	(4, 'Học bổng khuyến khích', 400, 2025);

insert into scholarships(student_id,name,amount,year) values((select id from students where students.name = 'Em'), 'Học bổng khuyến khích', 450, 2025);
update students set gpa = 4.0 where students.id in (select student_id from scholarships where scholarships.name='Học bổng xuất sắc');
delete from scholarships where student_id in (select students.id from students where students.gpa < 3.0);

select students.name, students.major, scholarships.name, scholarships.amount from (students full outer join scholarships on students.id = scholarships.student_id) where scholarships.year = 2025 order by amount desc;
select st.id, st.name, count(sc.id) as so_luong_hoc_bong 
	from students st full outer join scholarships sc on st.id=sc.student_id 
	group by st.id 
	having count(sc.id) >1;

select st.id, st.name, sc.amount 
	from students st full outer join scholarships sc on st.id=sc.student_id
	where st.name ilike '%C%' and sc.amount >1000;

select st.id, st.name, st.gpa
	from students st 
	order by gpa desc limit(2);
