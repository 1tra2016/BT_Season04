-- create database season4;

create schema bt_kha_1;
set search_path to bt_kha_1;

create table students (
    id serial primary key,
    name varchar(50),
    age int,
    major varchar(50),
    gpa decimal(3,2)
);

insert into students (name, age, major, gpa) values
('an', 20, 'cntt', 3.5),
('bình', 21, 'toán', 3.2),
('cường', 22, 'cntt', 3.8),
('dương', 20, 'vật lý', 3.0),
('em', 21, 'cntt', 2.9);

insert into students (name,age,major,gpa) values('Hùng',23,'Hóa học',3.4);
update students set gpa=3.6 where students.name like 'Hùng';
delete from students where students.gpa < 3.0;
select st.name,st.major from students st order by gpa;
select students.name from students where students.major = 'cntt' limit(1);
select st.name,st.age,st.major,st.gpa from students st where st.gpa between 3.0 and 3.6;
select st.name,st.age,st.major,st.gpa from students st where st.name ilike 'C%';
select st.name,st.age,st.major,st.gpa from students st order by name limit(3);
select st.name,st.age,st.major,st.gpa from students st order by name limit(3) offset(1);




