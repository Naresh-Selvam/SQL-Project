use movie;
select * from movies;
select title,genre from movies;
select distinct genre from movies;
select * from customers where city="chennai";
select * from booking where seatsbooked >=3;
select * from payment where status="pending";
select * from movies where releasedate between '2023-01-01 00:00:00' and '2024-01-01 00:00:00';
select * from shows where ticketprice between 200 and 400;
select name from customers where name like 'c%';
select * from movies order by releasedate asc;
select * from booking order by bookingdate desc;
select sum(seatsbooked) from booking group by customerid;
select sum(amount) from payment group by paymentid;
select count(bookingid),showid from booking group by showid;
select count(customerid) from booking group by showid having count(customerid)>2;
select sum(seatsbooked) from booking group by showid having sum(seatsbooked)>10;
delete from booking where bookingid=5;
SET SQL_SAFE_UPDATES = 0;
select * from booking;
delete from payment where status="pending" and paymentdate<'2024-01-01';
select * from customers order by customerid limit 5;
select * from customers order by customerid limit 5 offset 5;
select customers.name,booking.bookingid from customers inner join booking on customers.customerid=booking.customerid;
select shows.showid,movies.title from shows left join movies on shows.movieid=movies.movieid;
select shows.showdate,theaters.name,movies.title from shows inner join movies on shows.movieid=movies.movieid inner join theaters on shows.theatreid=theaters.theatreid;
DESCRIBE shows;




