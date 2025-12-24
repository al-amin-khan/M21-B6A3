# SQL Queries Documentation

This README lists each query from `queries.sql` with a short explanation and the SQL in code format. 

## Query 1: Booking details with customer name and vehicle name

Explanation: Returns booking records along with the user name and vehicle name for each booking.

```sql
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
```

Output:

![1766590011291](image/README/1766590011291.png)

## Query 2: Vehicles with no bookings

Explanation: Finds vehicles that have never been booked using a `NOT EXISTS` check.

```sql
select * from vehicles v
where not exists (
    select 1
    from bookings b
    where b.vehicle_id = v.vehicle_id
)
```

Output:
![1766590110387](image/README/1766590110387.png)

## Query 3: All cars

Explanation: Lists all vehicles where the type is `car`.

```sql
select * 
from vehicles
where type = 'car'
```

Output:

![1766590139280](image/README/1766590139280.png)

## Query 4: Vehicles booked more than twice

Explanation: Counts bookings per vehicle and keeps only those with more than two bookings.

```sql
select vehicle_id, count(*)
from bookings
group by vehicle_id
having count(*) > 2;
```

Output:

![1766590194066](image/README/1766590194066.png)
