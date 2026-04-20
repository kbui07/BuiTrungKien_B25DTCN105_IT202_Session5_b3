-- Input: order_id, restaurant_id, min_trust_score
-- Logic: Nhận đơn hàng mới -> Validate min_trust_score	-> Nếu hợp lệ → tìm tài xế

create database delivery_system;
use delivery_system;

create table drivers (
    driver_id int primary key auto_increment,
    driver_name varchar(100) not null,
    status varchar(20) not null,
    trust_score int not null check (trust_score >= 0),
    distance_km decimal(5,2) not null
);

insert into drivers (driver_name, status, trust_score, distance_km) values
('nguyen van a', 'available', 90, 1.2),
('tran van b', 'available', 85, 1.2),
('le van c', 'busy', 95, 0.8),
('pham van d', 'available', 70, 2.5),
('hoang van e', 'available', 88, 0.5);

select driver_id, driver_name, distance_km, trust_score
from drivers
where status = 'available'
	  and trust_score >= 80
order by distance_km asc,
         trust_score desc;