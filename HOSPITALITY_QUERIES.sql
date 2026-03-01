create database hospitality_project;
use hospitality_project;
desc fact_bookings;
select * from fact_bookings;
select count(*) from fact_bookings;

desc fact_aggregated_bookings;
desc dim_hotels;
desc dim_date;
desc dim_rooms;
select * from fact_aggregated_bookings;
select * from dim_hotels;
select * from dim_date;
select * from dim_rooms;



## KPI's - 
## Total Revenue , Total Booking , Occupancy % , Realisation % , Cancellation % , No Show % , Avg Rating

select concat(round (sum(revenue_realized)/1000000, 0)," M") as Total_Revenue from fact_bookings;

select concat(round (count(booking_id)/1000,2) , "k") as Total_Booking from fact_bookings;

select concat(round((Total_successful_Bookings/Total_Capacity)*100,2), " %") as Occupancy from
(select sum(capacity) as Total_Capacity,
sum(successful_bookings) as Total_successful_Bookings
from fact_aggregated_bookings)as fab;

select concat(round((Total_CheckedOut_Count/Total_Booking)*100,2), " %") as Realisation from
(select 
sum(if (booking_status = "Checked Out",1,0)) as Total_CheckedOut_Count, 
count(booking_ID) as Total_Booking from fact_bookings) as fb;

select concat(round((Total_Cancelled_Count/Total_Booking)*100,2), " %") as Cancellation from
(select 
sum(if (booking_status = "Cancelled",1,0)) as Total_Cancelled_Count, 
count(booking_ID) as Total_Booking from fact_bookings) as fb;

select concat(round((Total_NoShow_Count/Total_Booking)*100,2), " %") as NoShow from
(select 
sum(if (booking_status = "No Show",1,0)) as Total_NoShow_Count, 
count(booking_ID) as Total_Booking from fact_bookings) as fb;

select round(avg(ratings_given),2)as Avg_Rating
from fact_bookings where ratings_given is not null and ratings_given <>0;

---------------------------------------
## Revenue, Booking by city

select h.city, 
concat(round (sum(revenue_realized)/1000000, 0)," M") as Total_Revenue, 
concat(round (count(booking_id)/1000,2) , "k") as Total_Booking
from fact_bookings as fb inner join dim_hotels as h
On fb.property_id = h.property_id 
group by 1 order by 2 desc; 

# Occupancy % by city 

select h.city,  concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy from 
fact_aggregated_bookings as fab inner join dim_hotels as h
On fab.property_id = h.property_id 
group by 1   order by 2 desc;

---------------------------------------
## Revenue, Booking by hotel/ Property Name 

select h.property_name, 
concat(round (sum(revenue_realized)/1000000, 0)," M") as Total_Revenue, 
concat(round (count(booking_id)/1000,2) , "k") as Total_Booking
from fact_bookings as fb inner join dim_hotels as h
On fb.property_id = h.property_id 
group by 1 order by 2 desc; 


# Occupancy % by Hotel/Property Name  

select h.property_name,  concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy from 
fact_aggregated_bookings as fab inner join dim_hotels as h
On fab.property_id = h.property_id 
group by 1   order by 2 desc;

------------------------------------------
## Revenue, Booking by Hotel Category 

select h.category, 
concat(round (sum(revenue_realized)/1000000, 0)," M") as Total_Revenue, 
concat(round (count(booking_id)/1000,2) , "k") as Total_Booking
from fact_bookings as fb inner join dim_hotels as h
On fb.property_id = h.property_id 
group by 1 order by 2 desc; 

# Occupancy % by Hotel Category 

select h.category,  concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy from 
fact_aggregated_bookings as fab inner join dim_hotels as h
On fab.property_id = h.property_id 
group by 1   order by 2 desc;

-------------------------------------------
## Revenue, Booking by Room_class 

select r.room_class as Room_Type, 
concat(round (sum(revenue_realized)/1000000, 0)," M") as Total_Revenue, 
concat(round (count(booking_id)/1000,2) , "k") as Total_Booking
from fact_bookings as fb inner join dim_rooms as r
On fb.room_category = r.room_id 
group by 1 order by 2 desc; 


# Occupancy % by Room_class 

select r.room_class as Room_type,  concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy from 
fact_aggregated_bookings as fab inner join dim_rooms as r
On fab.room_category = r.room_id 
group by 1   order by 2 desc;

--------------------------------------------
# Revenue , booking by day_type

select d.day_type as Day_type, 
concat(round (sum(revenue_realized)/1000000, 0)," M") as Total_Revenue, 
concat(round (count(booking_id)/1000,2) , "k") as Total_Booking
from fact_bookings as fb inner join dim_date as d
On fb.check_in_date = d.date 
group by 1 order by 2 desc;

# Occupancy % by day_type 

select d.day_type as Day_type,  concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy from 
fact_aggregated_bookings as fab inner join dim_date as d
On fab.check_in_date = d.date
group by 1   order by 2 desc;

---------------------------------------------
# Revenue , booking by day_name

select d.day_name as Day_Name, 
concat(round (sum(revenue_realized)/1000000, 0)," M") as Total_Revenue, 
concat(round (count(booking_id)/1000,2) , "k") as Total_Booking
from fact_bookings as fb inner join dim_date as d
On fb.check_in_date = d.date 
group by 1 order by 2 desc;

# Occupancy % by day_name

select d.day_name as Day_Name, 
concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy 
from fact_aggregated_bookings as fab inner join dim_date as d
On fab.check_in_date = d.date
group by 1 order by 2 desc;

----------------------------------------------
# Revenue ,booking by week no

select d.Week_No, concat(round (sum(revenue_realized)/1000000, 2)," M") as Total_Revenue,
concat(round (count(booking_id)/1000,2) , "k") as Total_Booking
from
fact_bookings as fb inner join dim_date as d
on fb.check_in_date = d.date 
group by 1 order by 1,2 desc ;

# Occupancy % by week no

select d.Week_No as Week_No,  concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy from 
fact_aggregated_bookings as fab inner join dim_date as d
On fab.check_in_date = d.date
group by 1   order by 1,2 desc;

---------------------------------------------
## Total Revenue , Total Booking by room_class and by city

select h.city as City , 
r.room_class as Room_type, 
concat(round(sum(fb.revenue_realized)/1000000,0) , " M")as Total_Revenue,
concat(round (count(fb.booking_id)/1000,2) , "k") as Total_Booking
from
fact_bookings as fb inner join dim_hotels as h
on fb.property_id = h.property_id inner join dim_rooms as r
on fb.room_category = r.room_id
group by 1,2 order by 1,2,3 desc;


# Occupancy % by room_class and by city 

select h.city as City ,r.room_class as Room_type,  concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy 
from fact_aggregated_bookings as fab inner join dim_hotels as h
On fab.property_id = h.property_id  inner join dim_rooms as r
on fab.room_category = r.room_id
group by 1,2  order by 1,2,3 desc;

----------------------------------------------
## Total Revenue ,Total Booking by hotel category, room_type and city

select h.city as City , 
h.category as Hotel_Category, 
r.room_class as Room_type,
concat(round(sum(fb.revenue_realized)/1000000,0) , " M")as Total_Revenue,
concat(round (count(fb.booking_id)/1000,2) , "k") as Total_Booking
from
fact_bookings as fb inner join dim_hotels as h
on fb.property_id = h.property_id inner join dim_rooms as r
on fb.room_category = r.room_id
group by 1,2,3 order by 1,2,3,4,5 desc;


## Occupancy % by hotel category, room_type and city

select h.city as City , 
h.category as Hotel_Category, 
r.room_class as Room_type,
concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy 
from
fact_aggregated_bookings as fab inner join dim_hotels as h
On fab.property_id = h.property_id  inner join dim_rooms as r
on fab.room_category = r.room_id
group by 1,2,3 order by 1,4 desc;

---------------------------------------------------
# Revenue WoW%
select week_no, 
weekly_revenue, 
Prev_week_revenue, 
concat(round(((weekly_revenue - Prev_week_revenue)/Prev_week_revenue)*100,2), " %") as Revenue_WoW_prtcent 
from 
(select week_no, weekly_revenue, lag(weekly_revenue) over ( order by week_no) as Prev_week_revenue 
from
(select d.week_no, concat(round(sum(fb.revenue_realized)/1000000,0) , " M")as weekly_revenue
from fact_bookings as fb inner join dim_date as d
on fb.check_in_date = d.date
group by 1 order by 1,2 desc) as rd) as revenue_wow;


# Booking WoW%
select week_no, 
weekly_booking, 
Prev_week_booking, 
concat(round(((weekly_booking - Prev_week_booking)/Prev_week_booking)*100,2), " %") as Booking_WoW_prtcent 
from 
(select week_no, weekly_booking, lag(weekly_booking) over ( order by week_no) as Prev_week_booking 
from
(select d.week_no, concat(round(count(fb.booking_id)/1000,2) , " k")as weekly_booking
from fact_bookings as fb inner join dim_date as d
on fb.check_in_date = d.date
group by 1 order by 1,2 desc) as bd) as booking_wow;


# Occupancy % WoW
select week_no, 
weekly_occupancy, 
Prev_week_occupancy, 
concat(round(((weekly_occupancy - Prev_week_occupancy)/Prev_week_occupancy)*100,2), " %") as Occupancy_WoW_prtcent 
from 
(select week_no, weekly_occupancy, lag(weekly_occupancy) over ( order by week_no) as Prev_week_occupancy 
from
(select d.week_no, concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as weekly_occupancy
from fact_aggregated_bookings as fab inner join dim_date as d
on fab.check_in_date = d.date
group by 1 order by 1,2 desc) as od) as occupancy_wow;

-----------------------------------------------------

#ADR - Avg Daily Rate 
select total_revenue, total_booking, round(((total_revenue)/(total_booking)),2)as ADR from
(select sum(revenue_realized) as total_revenue, 
count(booking_id) as total_booking from fact_bookings) as fb; 


#DBRN  -Daily Booked Room Nights
select round(count(booking_id)/count(distinct check_in_date),2) as DBRN from fact_bookings;

#DSRN - Daily Sellable Room Nights
select round(sum(capacity)/count(distinct check_in_date),2) as DSRN from fact_aggregated_bookings;

#DURN  - Daily Utilized Room Nights 
select round(count(booking_id)/count(distinct check_in_date),2) as DBRN from fact_bookings where booking_status = "Checked Out";


-----------------------------------------------------
select str_to_date(date, '%d-%m-%Y') as proper_Date, year, week_no from dim_date;
select str_to_date(date, '%d-%m-%Y') as proper_Date, 
year(str_to_date(date, '%d-%m-%Y')) as year, 
month(str_to_date(date, '%d-%m-%Y')) as month, 
week(str_to_date(date, '%d-%m-%Y')) as week_no from dim_date;

## Citywise total booking

select h.city, count(fb.booking_id) as Total_Booking
from fact_bookings as fb inner join dim_hotels as h
On fb.property_id = h.property_id
group by 1 order by 2 desc; 

## Citywise, room classwise  total booking 

select h.city as City ,r.room_class as Room_type, count(fb.booking_id) as Total_Booking
from fact_bookings as fb inner join dim_hotels as h
on fb.property_id = h.property_id inner join dim_rooms as r
on fb.room_category = r.room_id
group by 1,2 order by 1,2,3 desc;

## Total Revenue

select concat(round (sum(revenue_realized)/1000000, 0)," M") as Total_Revenue from fact_bookings;

## Citywise Total Revenue

 select h.city, concat (round(sum(fb.revenue_realized)/1000000,2), " M") as Total_Revenue from 
 fact_bookings as fb inner join dim_hotels as h
 on fb.property_id = h.property_id
 group by 1 order by 2 desc;

## Citywise room class wise total revenue

select h.city as City , r.room_class as Room_type, concat(round(sum(fb.revenue_realized)/1000000,0) , " M")as Total_Revenue from
fact_bookings as fb inner join dim_hotels as h
on fb.property_id = h.property_id inner join dim_rooms as r
on fb.room_category = r.room_id
group by 1,2 order by 1,2,3 desc;

## Occupancy % 
select Total_Capacity, Total_successful_Bookings, concat(round((Total_successful_Bookings/Total_Capacity)*100,2), " %") as Occupancy from
(select sum(capacity) as Total_Capacity,
sum(successful_bookings) as Total_successful_Bookings
from fact_aggregated_bookings)as fab;


## City Wise , Room class wise Occupancy % 
select h.city,  r.room_class as Room_Type,concat(round((sum(fab.successful_bookings)/sum(fab.capacity))*100,2), " %") as Occupancy from 
fact_aggregated_bookings as fab inner join dim_hotels as h
On fab.property_id = h.property_id inner join  dim_rooms as r
on fab.room_category = r.room_id
group by 1, 2  order by 1,3 desc;

## Cancellation % 

select concat(round((Total_Cancelled_Count/Total_Booking)*100,2), " %") as Cancellation from
(select 
sum(if (booking_status = "Cancelled",1,0)) as Total_Cancelled_Count, 
count(booking_ID) as Total_Booking from fact_bookings) as fb; 

#ADR
select total_revenue, total_booking, round(((total_revenue)/(total_booking)),2)as ADR from
(select concat(round(sum(revenue_realized)/1000000,2), ' M') as total_revenue, 
concat(round(count(booking_id)/1000,2), ' k') as total_booking from fact_bookings) as fb; 