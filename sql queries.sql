insert into users(username,email,phone,password) values
("priyanka","priyanka@gmail.com","1234567890","qwert567"),
("archana","archana@gmail.com","8765432","asdfg34567"),
("mitali","mitali@gmail.com","15432","dfghj2345"),
("barsa","barsa@gmail.com","1234567","sdfgh1234");

select * from users;
-- drop table users;


insert into useraddress(userid,addressline,city,state,pincode) values
(1,"grewrty","ctc","delhi","3456"),
(2,"sdfghj","bbsr","odisha","6789"),
(3, "sdfghj","kkkk","delhi","45678"),
(4,"dfghj","mmmm","utarakhand","345678");

select * from useraddress;
-- drop table useraddress;

insert into userdrivinglicense(userid,licensenumber,expirydate,verificationstatus) values
(1,"123456","2005-09-12","pending"),
(2,"234567","2009-06-09","pending"),
(3,"567890","2003-02-24","pending"),
(4,"345678","2024-03-22","pending");

select * from userdrivinglicense;

insert into vehiclebrand(brandname) values 
("kia"),
("toyota"),
("bmw"),
("alto");
select * from vehiclebrand;


insert into vehiclemodel(brandid,modelname,year) values
(1,"model1","2009"),
(2,"model2","2006"),
(3,"model3","2005"),
(4,"model4","2012");

select * from vehiclemodel;

insert into vehiclecategory(categoryname) values
('two wheeler'),
('three wheeler'),
('four wheeler'),
('yellow color');

select * from vehiclecategory;

insert into vehicle(vehiclenumber,brandid,modelid,categoryid,fueltype,transmission,seatingcapacity,status) values
("23456",1,1,1,'Petrol','Manual',4,'Available'),
("234567",2,2,2,'Diesel','Manual',3,'Booked'),
("12345",3,3,3,'Electric','Automatic',8,'Maintainance'),
("45678",4,4,4,'Hybrid','Manual',6,'Available');

select * from vehicle;

insert into price(vehicleid,hourlyprice,dailyprice,weeklyprice) values
(1,457.89,4567.87,12345),
(2,345.98,3567,8765),
(3,456,3456,9876),
(4,347,8765,9876);

select * from price;


 insert into booking(userid,vehicleid, pickupdate, returndate, pickuplocation, droplocation , bookingstatus, totalprice) values
 (1,1,"2026-01-12","2026-01-18","ctc","bbsr",'Pending','45678.98'),
 (2,2,"2026-01-01","2026-01-04","bbsr","kgp","Confirmed","45698.88"),
 (3,3,"2026-01-06","2026-01-10","delhi","mumbai","Pending","34567.98"),
 (4,4,"2026-01-14","2026-01-20","ctc","kdp","Completed","56789.87");
 
 select * from booking;
 
 insert into payment(bookingid,priceid,paymentstatus) values
(1,1,'Pending'),
(2,2,'Success'),
(3,3,'Pending'),
(4,4,'Success');

select * from payment;

insert into maintenance(vehicleid,servicedate,description, cost, nextservicedate) values
(1,"2026-01-14","gooood",3456.87, "2026-02-12"),
(2,"2026-02-27","bad tier",3457.76,"2026-05-13"),
(3,"2026-01-01","bad mirror",2348.66,"2026-01-19"),
(4,"2026-01-31","bad seat",3456.76,"2026-02-14");

select * from maintenance;
-- drop table maintenance;

insert into review(userid, bookingid, vehicleid, rating, comment) values
(1,1,1,3,"average"),
(2,2,2,5,"excellent"),
(3,3,3,4,"good"),
(4,4,4,2,"bad");


--select all items from review table 
select * from review;
--modifying datatype size of an item
alter table users modify phone varchar(30);
--edit one item of column
update review set rating=5 where userid=1;
--where clause
select * from review where rating>=4;
--alter and add clause
alter table users add altnumber varchar(20);
--inserting value in newly added column
update users set altnumber="123456" where userid=1;
--deletion
delete from review where comment="bad";
--union 
select phone from users union select bookingstatus from booking;
--like
select * from users where email like '%gmail%';
--group by and having
select vehicleid, SUM(cost) as total_cost
from maintenance
group by vehicleid
having SUM(cost) > 350;
--join
select * from vehicle v
join vehiclebrand vb on v.brandid = vb.brandid
where vb.brandname in ('toyota', 'bmw');
--between
select * from booking where pickupdate between '2026-01-01' and '2026-01-15';
--desc 
select * from payment order by paymentdate DESC limit 5;
--groupby
select state, COUNT(*) as user_count
from useraddress
group by state;





