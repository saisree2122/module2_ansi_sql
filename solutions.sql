select u.full_name,e.title,e.city,e.start_date
from Users u
join Registrations r on u.user_id = r.user_id
join Events e on r.event_id = e.event_id
where e.status = "upcoming"
and u.city = e.city
order by e.start_date;

select e.event_id,e.title,avg(f.rating) as avg_rating,count(f.feedback_id) as feedback_count
from Events e
join Feedback f
on e.event_id=f.event_id
group by e.event_id,e.title
having count(f.feedback_id) >=10
order by avg_rating desc;

select * from Users 
where user_id not in (
 select user_id from Registrations
);

select e.event_id,count(s.session_id) as session_count
from Sessions s
join Events e
on s.event_id = e.event_id
where hour(start_time) between 10 and 12
group by event_id;

select u.city,count(distinct r.user_id) as registrations
from Users u
join Registrations r
on u.user_id = r.user_id
group by u.city
order by registrations desc
limit 5;

select e.event_id,
count(case when resource_type='pdf' then 1 end) as pdf_count,
count(case when resource_type='image' then 1 end) as image_count,
count(case when resource_type='link' then 1 end) as link_count
from Events e
left join Resources r
on e.event_id = r.event_id
group by e.event_id;

select u.full_name,f.rating,f.comments,e.title
from Users u 
join Feedback f
on u.user_id = f.user_id
join Events e
on e.event_id = f.event_id
where f.rating < 3;

select e.title,count(s.session_id) as session_count
from Events e
join Sessions s
on e.event_id = s.event_id
where e.status = 'upcoming'
group by e.event_id,e.title;

SELECT u.full_name,
       e.status,
       COUNT(e.event_id) AS total_events
FROM Users u
JOIN Events e
ON u.user_id = e.organizer_id
GROUP BY u.full_name, e.status;




