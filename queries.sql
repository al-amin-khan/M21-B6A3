-- query 1
select 
    b.booking_id,
    u.name,
    v.vehicle_name,
    b.start_date,
    b.end_date,
    b.total_cost
from bookings b
join users u
on u.user_id = b.user_id
join vehicles v
on v.vehicle_id = b.vehicle_id;

-- query 2
select * from vehicles v
where not exists (
    select 1
    from bookings b
    where b.vehicle_id = v.vehicle_id
)

-- query 3
select * 
from vehicles
where type = 'car'


-- query 4
select vehicle_id, count(*)
from bookings
group by vehicle_id
having count(*) > 2;