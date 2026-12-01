-- ========================
-- STREAMFLIX SQL ANALYSIS
-- ========================

-- Select the project database
use streamflix;


-- Section A 
-- Question 1: All Premium users' name
select user_id, full_name, plan
from users
where plan = 'Premium';

-- Question 2: All users whose age is missing (IS NULL)
select user_id, full_name, age
from users
where age is null;

-- Question 3: StreamFlix's total monthly revenuefrom ACTIVE  users only 
select sum(monthly_price * is_active) as monthly_active_revenue
from users
where is_active = 1; 

-- Question 4: The average show rating 
select avg(rating) as average_show_rating
from shows;
# In this average one show which is the market day show was not added because its rating is null 


-- Section B
-- Question 5: Number of users on each plan
select plan, count(user_id) as number_of_users 
from users
group by plan;

-- Question 6: Average rating per genre, ordered best to worst
select genre, avg(rating) as average_rating_per_genre
from shows
group by genre
order by average_rating_per_genre desc;

-- Question 7: Only the genres that have more than 2 shows 
select genre, count(show_id)
from shows
group by genre
having count(show_id) > 2;

-- Question 8: Average minutes watching per device, highest first
select device, avg(minutes_watched) as average_of_minutes_watched
from views
group by device
order by average_of_minutes_watched desc;


-- Section C
-- Question 9: Each view shown with the users' name and the show's title
select v.view_id, u.full_name, s.title, v.minutes_watched 
from views as v
join users as u
	on v.user_id = u.user_id
join shows as s 
	on v.show_id = s.show_id;
    
-- Question 10: Total minutes watched per Genre
select s.genre, sum(minutes_watched) as total_min_watched
from views as v
join shows as s 
	on v.show_id = s.show_id
group by s.genre;

-- Question 11: The single most-watched show by number of plays  
select s.title, count(v.show_id) as number_of_plays 
from views as v
join shows as s 
	on v.show_id = s.show_id
group by s.title
order by number_of_plays desc
limit 1;

-- Question 12: Number of views per PLAN 
select u.plan, count(v.user_id) as number_of_views
from views as v
join users as u
	on v.user_id = u.user_id
group by u.plan;
-- Yes Premium plan users watch more than basic plan users

-- Question 13: The top 3 most-enganged users by total minutes watched, with their names
select u.user_id, u.full_name, sum(minutes_watched) as total_minutes_watched
from views as v 
join users as u
	on v.user_id = u.user_id
    group by v.user_id
    order by total_minutes_watched desc
    limit 3;
    
-- Question 14: Users who have NEVER watched anything
select u.user_id, u.full_name
from users as u
left join views as v
	on v.user_id = u.user_id
where v.user_id is null;


-- Section D
-- Question 15: Users who pay more than the average monthly price
select user_id, full_name, monthly_price
from users
where monthly_price > (select avg(monthly_price) from users);

-- Question 16: The churn RATE (% cancelled) for each plan
select plan,
	round(
		sum(
			case
				when cancel_date is not null then 1.0
                else 0
			end
		) / count(*) * 100.0,
        2
	) as plan_cancellation_percentage
from users
group by plan;

-- Question 17: Write a query that counts users per country treating both spellings as one
select country,
		CASE
        	when lower(country) = 'south africa' then 'South Africa'
            else country
        END as country,
        count(*) as number_of_users
from users

group by 
	CASE
    	when lower(country) = 'south africa' 
        then 'South Africa'
        else country
    end;
-- Question 18: Label each show as Highly rated (8+), Average (<8) or Not rated yet (NULL) 
select *, 
	case
		when rating is null then 'Not yet rated'
        when rating < 8 then 'Average'
        else 'Highly rated'
  end as Label
from shows;
  
