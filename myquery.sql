
create table Users (
  user_id serial,
  name varchar(50),
  email varchar(50),
  phone int,
  role varchar(50)
);

insert into Users (name, email, phone, role)
  values
  ('Alice', 'alice@example.com', 1234567890, 'Customer'),
  ('Bob', 'bob@example.com', 0987654321, 'Admin'),
  ('Charlie', 'charlie@example.com', 1122334455, 'Customer');
  
create table Vehicles(
  vehicle_id serial,
  name varchar(50),
  type varchar(50),
  model varchar(50),
  registration_number varchar(50),
  rental_price int,
  status varchar(50)
);

insert into Vehicles(name, type, model, registration_number, rental_price, status)
  values
  ('Toyota Corolla',	'car', 2022, 'ABC-123', 50, 'available'),
  ('Honda Civic', 'car', 2021, 'DEF-456', 60, 'rented'),
  ('Yamaha R15',	'bike',	2023, 'GHI-789', 30, 'available'),
  ('Ford F-150',	'truck',	2020, 'JKL-012', 100, 'maintenance');


create table Bookings(
  booking_id serial,
  user_id int,
  vehicle_id int,
  start_date date,
  end_date date,
  status varchar(50),
  total_cost int
);

insert into Bookings(user_id, vehicle_id, start_date, end_date, status, total_cost)
  values
  (1, 2, '2023-10-01', '2023-10-05', 'completed', 240),
  (1, 2, '2023-11-01', '2023-11-03', 'completed', 120),
  (3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60),
  (1, 1, '2023-12-10', '2023-12-12', 'pending', 100);

-- question 1

select
    b.booking_id,
    u.name as customer_name,
    v.name as vehicle_name,
    b.start_date,
    b.end_date,
    b.status
from bookings b
join users u on b.user_id = u.user_id
join vehicles v on b.vehicle_id = v.vehicle_id;

-- question 2

select * from vehicles v where not exists (
    select from bookings b
    where b.vehicle_id = v.vehicle_id
);

-- question 3

select * from vehicles
where type = 'car' and status = 'available';
  

-- question 4

select v.name as vehicle_name, count(b.booking_id) as total_bookings from bookings b
join vehicles v on b.vehicle_id = v.vehicle_id
group by v.name having count(b.booking_id) > 2;