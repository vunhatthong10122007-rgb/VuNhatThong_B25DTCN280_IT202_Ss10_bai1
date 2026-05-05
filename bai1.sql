create database bai10_db;
use bai10_db;

create table patients (
patient_id int primary key auto_increment,
full_name varchar(100),
age int,
room_number int,
hiv_status varchar(50),
mental_health_history varchar(255)
);

ALTER TABLE patients
ADD phone VARCHAR(20),
ADD address VARCHAR(255);

insert into patients (patient_id, full_name, age, room_number, hiv_status, mental_health_history)
values
(1, 'minh thu', 30, 101, 'negative', 'none'),
(2, 'hồng vân', 40, 102, 'positive', 'anxiety'),
(3, 'cao cường', 25, 103, 'negative', 'none');

-- tạo view
create view Reception_Patient_View as 
	select Patient_ID, Full_Name, Age, Room_Number
    from patients
    where age >= 0
    with check option;

-- truy vấn view 
select * from Reception_Patient_View ;

-- update view đúng 
update Reception_Patient_View
set age = 35
where patient_id = 1;
-- được update


-- update view sai
update Reception_Patient_View
set age = -9
where patient_id = 2;
-- ko up được vì bị chặn bởi with check option 
