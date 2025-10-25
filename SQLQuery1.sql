create database ShopDB
use ShopDB
go
create table Customers (
    id int primary key identity(1,1),
    Fullname nvarchar(100),
    City nvarchar(50)
)
go
create table Products (
	id int primary key identity(1,1),
	Name nvarchar(50),
	Price money
)
go
create table Orders (
	id int primary key identity(1,1),
	CustomerId int,
	OrderDate date
)
go
create table OrderItems (
	id int primary key identity(1,1),
	OrderId int,
	ProductId int,
	Quantity int
)
go

insert into Customers (Fullname, City) values
('Bonnie', 'Kiyv'),
('Mark', 'Lviv'),
('Lu', 'Kiyv'),
('Luigi', 'Odessa'),
('Kate', 'Kharkiv'),
('Anrew', 'Dnipro'),
('Alex', 'Kiyv'),
('Daniel', 'Lviv'),
('Daria', 'Poltava'),
('Mikgail', 'Kiyv');
go

insert into Products (Name, Price) values
('Acer aspire laptop', 25000),
('Samsung Galaxy smartphone', 18000),
('Smartphone iphone 15', 42000),
('Tablet lenovo tab', 15000),
('lg 27" monitor', 9000),
('logitech mouse', 600),
('hyperx keyboard', 1200),
('64gb flash drive', 350),
('Sony headphones', 2500),
('xiaomi power bank', 1100),
('phone case', 250),
('notebook', 45),
('smart watch apple watch', 15000),
('xiaomi smart watch', 4000),
('usb-c cable', 200),
('Samsung charger', 800),
('canon eos camera', 38000),
('tripod for the camera', 900),
('hp printer', 8500),
('a set of pens', 90);
go

insert into Orders (CustomerId, OrderDate) values
(1, '2025-01-10'),
(1, '2025-02-14'),
(2, '2025-03-05'),
(3, '2025-03-20'),
(4, '2025-04-12'),
(5, '2025-05-01'),
(6, '2025-05-15'),
(7, '2025-06-02'),
(8, '2025-06-18'),
(9, '2025-07-07'),
(10, '2025-07-20'),
(1, '2025-08-03'),
(2, '2025-08-15'),
(3, '2025-09-01'),
(5, '2025-09-22'),
(7, '2025-10-10'),
(8, '2025-10-11');

go
insert into OrderItems (OrderId, ProductId, Quantity) values
(1, 1, 1),
(1, 6, 2),
(2, 2, 1),
(2, 8, 3),
(3, 7, 1),
(3, 9, 1),
(4, 10, 2),
(5, 11, 2),
(6, 3, 1),
(6, 15, 3),
(7, 4, 1),
(7, 5, 1),
(8, 13, 1),
(9, 12, 5),
(10, 14, 2),
(10, 7, 1),
(11, 19, 1),
(12, 17, 1),
(12, 18, 1),
(13, 8, 2),
(13, 15, 1),
(14, 6, 4),
(14, 16, 1),
(15, 9, 2),
(16, 20, 3);
go
select c.Fullname, count(o.id) as OrderCount
from Customers c
left join Orders o on c.id = o.CustomerId
group by c.Fullname;
go
select distinct p.Name
from Products p
join OrderItems oi on p.id = oi.ProductId;
go
select p.Name
from Products p
left join OrderItems oi on p.id = oi.ProductId
where oi.ProductId is not null;
go
select c.Fullname, c.City, count(o.id) as OrderCount
from Customers c
join Orders o on c.id = o.CustomerId
where c.City = 'Kiyv'
group by c.id, c.Fullname, c.City
having count(o.id) > 1;
go
select c.Fullname,
sum(p.Price * oi.Quantity) as totalspent
from Customers c
join Orders o on c.id = o.CustomerId
join OrderItems oi on o.id = oi.OrderId
join Products p on oi.ProductId = p.id
group by c.Fullname;
go
select c.Fullname,
avg(cast(oi.Quantity as float)) as avgitemsperorder
from Customers c
join Orders o on c.id = o.CustomerId
join OrderItems oi on o.id = oi.OrderId
group by c.Fullname;
go
update Products
set Price = Price * 1.10
where Price > 500;
go
delete from Products
where Price < 50;
go
insert into customers (Fullname, City)
values ('Anna', 'Kharkiv');
go
select p.Name, sum(oi.Quantity) as totalsold
from Products p
join OrderItems oi on p.id = oi.ProductId
group by p.Name;


