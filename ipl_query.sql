create database ipl_db;
use ipl_db;
select count(*) from delivery_data;
select count(*) from match_data;

-- Toss winner vs match winner 
SELECT 
    CASE WHEN toss_winner = winner THEN 'Won' ELSE 'Lost' END AS match_result,
    COUNT(*) as matches
FROM match_data
GROUP BY match_result;

-- Player of the Match — most awards
select player_of_match , count(player_of_match) as most_awards from match_data group by player_of_match order by most_awards desc limit 10;

-- Season wise highest run scorer
select season , batter , sum(total_runs) as total_runs from match_data m
join delivery_data d
on d.match_id = m.id group by season,batter ;

select season ,max((total_runs)) from (select season , batter , sum(total_runs) as total_runs from match_data m
join delivery_data d
on d.match_id = m.id group by season,batter) as temp group by season;

-- -------------------------------------------------------------------------------------------------------------------------
SELECT t.season, t.batter, t.total_runs
FROM (
    SELECT season, batter, SUM(total_runs) as total_runs 
    FROM match_data m
    JOIN delivery_data d ON d.match_id = m.id 
    GROUP BY season, batter
) as t
JOIN (
    SELECT season, MAX(total_runs) as max_runs
    FROM (
        SELECT season, batter, SUM(total_runs) as total_runs 
        FROM match_data m
        JOIN delivery_data d ON d.match_id = m.id 
        GROUP BY season, batter
    ) as temp
    GROUP BY season
) as max_t
ON t.season = max_t.season AND t.total_runs = max_t.max_runs
ORDER BY t.season;

-- MI vs CSK Head to Head 
SELECT winner, COUNT(*) as wins
FROM match_data
WHERE (team1 = 'Mumbai Indians' AND team2 = 'Chennai Super Kings')
   OR (team1 = 'Chennai Super Kings' AND team2 = 'Mumbai Indians')
GROUP BY winner;

-- Best Win Margin (by runs) 
select * from match_data;

select winner, case
				when team1 != winner then team1 else team2 end as against,
 result_margin from match_data where result = 'runs' order by result_margin desc limit 10;

-- Most Matches Played City wise
select city , count(*)as matches from match_data group by city order by matches desc limit 10 ;

















