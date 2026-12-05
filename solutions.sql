-- Netflix Project

DROP TABLE if exists netflix;
CREATE TABLE netflix

				(
					show_id	varchar(10),
					type varchar(10),	
					title varchar(200),	
					director varchar(300),	 	
					casts varchar(1000),		
					country	varchar(200),	
					date_added varchar(50),	
					release_year int,
					rating varchar(20),		
					duration varchar(20),		
					listed_in varchar(100),		
					description varchar(300)	
					
				);



select * from netflix;


select count(*) from netflix;


select distinct type from netflix;

















-- 15 Business Problems & Solutions

-- 1. Count the Number of Movies vs TV Shows


SELECT	
	type,
	count(*) as total_content
FROM netflix
group by type






-- 2. Find the most common rating for movies and TV shows

SELECT
	type,
	rating
FROM
(

SELECT	
	type,
	rating,
	count(*),
	rank() over(partition by type order by count(*) desc ) as ranking
FROM netflix
group by 1, 2
) as t1
WHERE
	ranking = 1




-- 3. List all movies released in a specific year (e.g., 2020)

select * from netflix
where type = 'Movie' and release_year = 2020





-- 4. Find the Top 5 Countries with the Most Content on Netflix

select
	unnest(STRING_TO_ARRAY(country, ',')) as new_country,
	count(show_id) as total_content
from netflix
group by 1
ORDER by 2 DESC
LIMIT 5



-- 5. Identify the Longest Movie



SELECT * from netflix
WHERE
	type = 'Movie'
	and
	duration = (select max(duration) from netflix)




-- 6. Find Content Added in the Last 10 Years



select 
	*
from netflix
where 
	to_date(date_added, 'Month DD, YYYY') >= CURRENT_DATE - INTERVAL '10 years'



-- 7. Find All Movies/TV Shows by Director 'Rajiv Chilaka'


select * from netflix
where director ilike '%Rajiv Chilaka%'




--8. List All TV Shows with More Than 5 Seasons


select 
	*
from netflix
where
	type = 'TV Show'
	and
	split_part(duration, ' ', 1) :: numeric > 5 




-- 9. Count the Number of Content Items in Each Genre



select 
	unnest(string_to_array(listed_in, ',')) as genre,
	count(show_id) as total_content
from netflix
group by 1





-- 10. Find each year and the avarage nymber of content release by india on netflix.
--return top 5 tear with highest avg content relaease ! 



select 
	extract(year from to_date(date_added, 'Month DD, YYYY')) as year,
	count(*) as yearly_content,
	round(count(*)::numeric/(select count(*) from netflix where country = 'India')::numeric * 100, 2 )as avg_content_per_year
from netflix
where country = 'India'
group by 1





-- 11. List All Movies that are Documentaries




SELECT * from netflix
where 
	listed_in ilike '%documentaries%'






-- 12. Find All Content Without a Director


select * from netflix
where
	director is null




-- 13. Find How Many Movies Actor 'Salman Khan' Appeared in the Last 10 Years


select * from netflix
where
	casts ilike '%Salman Khan%'
	and
	release_year > extract(year from current_date) - 10



-- 14. Find the Top 10 Actors Who Have Appeared in the Highest Number of Movies Produced in India



select
	unnest(string_to_array(casts, ',')) as actros,
	count(*) as total
from netflix
where country ilike '%india'
group by 1
order by 2 desc
limit 10





-- 15. Categorize Content Based on the Presence of 'Kill' and 'Violence' Keywords

with new_table
as(
SELECT 
	*,
	case
	WHEN
		description ILIKE '%kill%'
		or
		description ILIKE '%violence%' 
			THEN 'Bad_Content'
		ELSE 'Good_Content'
	end category
 from netflix
)

select 
	category,
	count(*) as total_content
FROM new_table
group by 1
















				