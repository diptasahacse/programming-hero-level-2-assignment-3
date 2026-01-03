-- Create database
create database vehicle_rental_system;

-- Create Users Table
create table users(
  user_id serial primary key,
  name varchar(100) not null,
  email varchar(100) not null unique,
  phone varchar(25) not null,
  role varchar(50) not null default 'Customer' check (role in ('Admin', 'Customer')),
  password varchar(255) not null
);

-- Create Vehicles Table
create table vehicles(
  vehicle_id serial primary key,
  name varchar(100) not null,
  type varchar(50) not null check (type in ('car', 'bike', 'truck')),
  model varchar(50) not null,
  registration_number varchar(100) not null unique,
  rental_price numeric(10, 2) not null check(rental_price >= 0),
  status varchar(50) not null default 'available' check(status in ('available', 'rented', 'maintenance'))
);

-- Create Bookings Table
create table bookings(
  booking_id serial primary key,
  user_id int not null references users(user_id),
  vehicle_id int not null references vehicles(vehicle_id),
  start_date date not null,
  end_date date not null check(end_date > start_date),
  status varchar(50) not null default 'pending' check(status in ('pending', 'confirmed', 'completed', 'cancelled')),
  total_cost numeric(10, 2) not null
);


-- Insert data to users table
insert into users(name, email, phone, role, password)
values
('Alice', 'alice@example.com', '1234567890', 'Customer', '12345678'),
('Bob', 'bob@example.com', '0987654321', 'Admin', '12345678'),
('Charlie', 'charlie@example.com', '1122334455', 'Customer', '12345678')
;

-- Insert data to vehicles table
insert into vehicles
(name, type, model, registration_number, rental_price, status)
values
('Toyota Corolla', 'car', '2022', 'ABC-123', 50, 'available'),
('Honda Civic', 'car', '2021', 'DEF-456', 60, 'rented'),
('Yamaha R15', 'bike', '2023', 'GHI-789', 30, 'available'),
('Ford F-150', 'truck', '2020', 'JKL-012', 100, 'maintenance');

-- Insert data to bookings
INSERT INTO bookings
(user_id, vehicle_id, start_date, end_date, status, total_cost)
VALUES
(2, 2, '2023-10-01', '2023-10-05', 'completed', 240.00),
(2, 2, '2023-11-01', '2023-11-03', 'completed', 120.00),
(3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60.00),
(4, 1, '2023-12-10', '2023-12-12', 'pending', 100.00);


-- Query 1: JOIN
-- Retrieve booking information along with:
-- Customer name
-- Vehicle name
select b.booking_id, u.name as customer_name, v.name as vehicle_name, b.start_date, b.end_date,b.status
  from bookings as b 
  join users as u using(user_id) 
  join vehicles as v using(vehicle_id);


-- Query 2: EXISTS
-- Find all vehicles that have never been booked.

select * from vehicles as v where not exists(
  select * from bookings as b where b.vehicle_id = v.vehicle_id
);

-- Query 3: WHERE
-- Retrieve all available vehicles of a specific type (e.g. cars).
select * from vehicles where type = 'car' and status = 'available';

-- Query 4: GROUP BY and HAVING
-- Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.
select v.name as vehicle_name, count(*) as total_bookings from bookings as b join vehicles as v using(vehicle_id) group by v.name having count(*) > 2;



