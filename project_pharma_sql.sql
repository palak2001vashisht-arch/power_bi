create database pharma;

create table Medicines(medicine_id varchar(20),medicine_name varchar(20),category varchar(20),price_per_unit float,stock_quantity int,
expiry_date date);
insert into Medicines values("M001","Paracetamol","Analgesic",1.50,200,"2026-03-15");
select * from Medicines;
insert into Medicines values("M002","Amoxicilin","Antibiotic",3.20,150,"2025-12-01");
insert into Medicines values("M003","Cetrizine","Antihistamine",2.00,80,"2024-11-30");
insert into Medicines values("M004","Metformin","Antidiabetic",5.00,50,"2027-05-20");
insert into Medicines values("M005","Ibuprofen","Analgesic",1.75,0,"2024-08-01");

create table Doctors(doctor_id varchar(20),name varchar(20),specialization varchar(20),hospital_name varchar(50));
insert into Doctors values("D101","Dr.Anjali Verma","General","City Care Hospital"),("D102","Dr.Rakesh Nair","Pediatrics","Rainbow Clinic"),
("D103","Dr.Kavita Shah","ENT","Health First Hospital");
select * from Doctors;

create table Patients(patient_id varchar(30),name varchar(20),gender varchar(20),dob date,city varchar(20));
insert into Patients values("P001","Rohit Mehta","Male","1986-06-15","Delhi"),("P002","Neha Sharma","Female","1992-09-21","Mumbai"),
("P003","Suresh Iyer","Male","1978-12-03","Bengaluru");
select * from Patients;


create table Prescriptions(prescription_id varchar(20), doctor_id varchar(20),patient_id varchar(20),prescription_date date,
diagnosis varchar(20));
insert into Prescriptions values("PR001","D101","P001","2024-10-12","Fever"),("PR002","D102","P002","2024-11-05","Cold"),
("PR003","D101","P003","2025-01-18","Diabetes");
select * from Prescriptions;

create table Prescription_Details(prescription_detail_id varchar(20), prescripton_id varchar(20), medicine_id varchar(20),
dosage varchar(20), duration int);
insert into Prescription_Details values("PD001","PR001","M001","2 tablets/day",5),("PD002","PR002","M004","1 tablet/day",5),
("PD003","PR003","M004","1 tablet/day",30);
select * from Prescription_Details;

create table Sales(sale_id varchar(20),patient_id varchar(20),medicine_id varchar(20), quantity int, sale_date date, payment_method
 varchar(20));
 insert into Sales values("S001","P001","M001",10,"2024-10-12","Cash"),("S002","P002","M003",5,"2024-11-05","Card"),
 ("S003","P003","M004",30,"2025-01-18","UPI");
 select * from Sales;
 
 create table Suppliers(supplier_id varchar(20), supplier_name varchar(20), contact_number int, location varchar(20));
 insert into Suppliers values("S001","Medico Distributors",9876543210,"Mumbai"),("S002","HealthPlus Pharma",9123456780,"Delhi"),
 ("S003","LifeCare Suppliers",9988776655,"Bengaluru"),("S004","Apollo Wholesalers",9001122334,"Chennai"),
 ("S005","Zenith Pharma Corp",8866442200,"Hyderabad");
 alter table Suppliers change contact_number contact_number varchar(20);
 select * from Suppliers;

create table Restock_Alerts(alert_id varchar(20), medicine_id varchar(20), alert_date date,note varchar(20));
insert into Restock_Alerts values("A001","M001","2026-03-10","Restock"),("A002","M002","2025-11-25","Restock"),
("A003","M003","2024-11-25","Expired"),("A004","M005","2024-07-26","Expired");
select * from Restock_Alerts;

create table Deleted_Prescriptions(pescription_id varchar(20), doctor_id varchar(20), patient_id varchar(20), prescriptio_date date,
deletion_time time);
insert into Deleted_Prescriptions values("PR001","D101","P001","2024-10-12","19:05"),("PR002","D102","P002","2024-11-05","14:10"),
("PR003","D101","P003","2025-01-18","12:00");
select * from Deleted_Prescriptions;

create table Expired_Medicine_Log(log_id varchar(20),medicine_id varchar(20), expired_on date, logged_on date);
insert into Expired_Medicine_Log values("L001","MOO3","2024-11-30","2024-12-01"),("L002","M005","2024-08-01","2024-08-02");
select * from expired_medicine_log;

#basic
select * from medicines where stock_quantity<10;

select * from medicines where expiry_date<=curdate();

select m.medicine_name, sum(s.quantity) as total_quantity from sales s join medicines m on s.medicine_id=m.medicine_id group by 
m.medicine_name order by total_quantity desc;

select m.medicine_name, sum(s.quantity * m.price_per_unit) as total_revenue from sales s join medicines m on s.medicine_id=m.medicine_id
group by m.medicine_name;

 select d.name as doctor_name,count(distinct pr.patient_id) as distinct_patients from prescriptions pr join doctors d on
 pr.doctor_id=d.doctor_id group by d.name;

 select sale_date,sum(quantity *m.price_per_unit) as daily_total from sales s join medicines m on s.medicine_id=m.medicine_id
 where sale_date>= current_date - interval 30 day group by sale_date order by sale_date;
 
 select distinct m.medicine_name from prescription_details pd join medicines m on pd.medicine_id=m.medicine_id
 where m.medicine_id not in (select distinct medicine_id from sales);
 
 select d.name as doctor_name, count(*) as prescription_count from prescriptions pr join doctors d on pr.doctor_id=d.doctor_id
 where pr.prescription_date>=current_date-interval 6 month group by d.name;
 
 select prescripton_id from prescription_details group by prescripton_id having count(distinct medicine_id)>3;

select p.patient_id, p.name as patient_name, count(distinct p.city) as different_city from sales s join patients p on 
s.patient_id=p.patient_id group by p.patient_id, p.name having count(distinct p.city)>1;

select medicine_id as most_prescribed from prescription_details group by medicine_id having count(distinct medicine_id)>1;

select m.medicine_name,p.city, sum(s.quantity) as total_qty from sales s join medicines m on s.medicine_id=m.medicine_id
join patients p on s.patient_id=p.patient_id group by m.medicine_name,p.city order by p.city,m.medicine_name;  #CHECK 

select d.doctor_id,d.name from doctors d left join prescriptions pr on d.doctor_id=pr.doctor_id where pr.prescription_id is null;

select m.medicine_name, s.medicine_id,s.sale_date from sales s join prescriptions pr on s.sale_date=pr.prescription_date
join medicines m on m.medicine_id=s.medicine_id;

select s.patient_id from sales s join prescriptions pr where s.patient_id=pr.patient_id and datediff(s.sale_date,pr.prescription_date)>15;

select d.name, count(pr.doctor_id) as total_prescriptions from doctors d join prescriptions pr on d.doctor_id=pr.doctor_id 
group by d.name order by total_prescriptions desc limit 1;

select distinct p.name,m.medicine_name from sales s join medicines m on m.medicine_id=s.medicine_id
join patients p on p.patient_id=s.patient_id where not exists(select 1 from prescriptions pr join prescription_details pd on
 pr.prescription_id=pd.prescripton_id where pr.patient_id=s.patient_id and pd.medicine_id=s.medicine_id);
 
 
 #intermediate
 delimiter //
 create trigger trig_restock_alert
 after update
 on medicines
 for each row
 begin
 if new.stock_quantity <10 then
 insert into restock_alerts(medicine_id,alert_date,note)
 values (new.medicine_id, curdate(),"restock");
 end if;
 end //
 delimiter ;
 update medicines set stock_quantity=6 where medicine_id="M004";
 select * from restock_alerts where medicine_id="M004";

 delimiter //
 create procedure add_new_prescription(in p_doctor_id varchar(20), in p_patient_id varchar(20),in p_medicine_id varchar(20))
 begin
 insert into prescriptions(doctor_id, patient_id,prescription_date,diagnosis) values (p_doctor_id,p_patient_id,curdate(),"regular checkup");
 set @prescription_id=last_insert_id();
# insert into prescription_details(prescripton_id,medicine_id,dosage,duration) values (@prescription_id,p_medicine,p_dosage,p_duration);
 end //
 delimiter ;
 call add_new_prescription ("D103","P003","M004");
 select * from prescriptions order by prescription_id limit 1;
 
 delimiter //
 create procedure generate_patient_bill(in p_patient_id varchar(20), in p_date date)
 begin
 select sum(m.price_per_unit * s.quantity) as total_amount
 from sales s
 join medicines m on m.medicine_id=s.medicine_id
 where s.patient_id=p_patient_id
 and s.sale_date=p_date;
 end//
 delimiter ;
 call generate_patient_bill("P001","2024-10-12");
 drop procedure if exists generate_patient_bill;
 
 delimiter //
create procedure doctor_patients(in p_doctor_id varchar(20))
 begin
 select p.patient_id,p.name,pr.doctor_id, count(pr.prescription_id) as total_prescriptions
 from prescriptions pr
 join patients p on pr.patient_id=p.patient_id
 where pr.doctor_id=p_doctor_id
 group by p.patient_id,p.name,pr.doctor_id;
 end //
 delimiter ;
 call doctor_patients("D101");
 
 delimiter //
 create procedure move_expired_medicines()
 begin
 insert into expired_medicine_log(medicine_id, expired_on, logged_on)
 select medicine_id, expiry_date,curdate() from medicines
 where expiry_date<curdate();
 delete from medicines
 where expiry_date<curdate();
 end //
 delimiter ;
 select * from medicines where expiry_date>curdate();
 select * from expired_medicine_log;
 call move_expired_medicines();
 set sql_safe_updates=0;
 
 delimiter //
 create procedure get_sales_summary( in p_start date, p_end date, in p_category varchar(20))
 begin
 select sum(s.quantity) as total_quantity, sum(s.quantity * m.price_per_unit) as total_revenue
 from sales s
 join medicines m
 on s.medicine_id=m.medicine_id
 where s.sale_date between p_start and p_end
 and m.category=p_category;
 end //
 delimiter ;
 call get_sales_summary("2024-10-10","2024-11-06","Analgesic");
