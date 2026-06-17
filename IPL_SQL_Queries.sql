USE ipl_analysis;
#Query_1
SELECT * FROM matches;
#Query_2
SELECT * FROM deliveries;
#Query_3
SELECT COUNT(*) AS Total_Matches
FROM matches;
#Query_4
SELECT COUNT(DISTINCT Season) AS Total_Seasons
FROM matches;
#Query_5
SELECT Winner,
COUNT(*) AS Wins
FROM matches
GROUP BY Winner
ORDER BY Wins DESC;
#Query_6
SELECT Player_of_match,
COUNT(*) AS Awards
FROM matches
GROUP BY Player_of_match
ORDER BY Awards DESC
LIMIT 10;
#Query_7
SELECT Toss_winner,
COUNT(*) AS Toss_Wins
FROM matches
GROUP BY Toss_winner
ORDER BY Toss_Wins DESC;
#Query_8
SELECT batsman,
SUM(batsman_runs) AS Total_Runs
FROM deliveries
GROUP BY batsman
ORDER BY Total_Runs DESC
LIMIT 10;
#Query_9
SELECT bowler,
COUNT(player_dismissed) AS Wickets
FROM deliveries
WHERE player_dismissed IS NOT NULL
GROUP BY bowler
ORDER BY Wickets DESC
LIMIT 10;
#Query_10
SELECT Season,
COUNT(*) AS Total_Matches
FROM matches
GROUP BY Season
ORDER BY Season;
#Query_11
SELECT Winner,
COUNT(*) AS Wins
FROM matches
WHERE Winner IS NOT NULL
GROUP BY Winner
ORDER BY Wins DESC;
#Query_12
SELECT Winner,
SUM(Win_by_runs) AS Total_Run_Margin
FROM matches
GROUP BY Winner
ORDER BY Total_Run_Margin DESC;
#Query_13
SELECT Winner,
SUM(Win_by_wickets) AS Total_Wicket_Margin
FROM matches
GROUP BY Winner
ORDER BY Total_Wicket_Margin DESC;
#Query_14
SELECT batsman,
SUM(batsman_runs) AS Total_Runs
FROM deliveries
GROUP BY batsman
ORDER BY Total_Runs DESC
LIMIT 10;
#Query_15
SELECT batsman,
COUNT(*) AS Sixes
FROM deliveries
WHERE batsman_runs = 6
GROUP BY batsman
ORDER BY Sixes DESC
LIMIT 10;
#Query_16
SELECT batsman,
COUNT(*) AS Fours
FROM deliveries
WHERE batsman_runs = 4
GROUP BY batsman
ORDER BY Fours DESC
LIMIT 10;
#Query_17
SELECT bowler,
COUNT(player_dismissed) AS Wickets
FROM deliveries
WHERE player_dismissed IS NOT NULL
GROUP BY bowler
ORDER BY Wickets DESC
LIMIT 10;
#Query_18
SELECT
m.Winner,
m.Player_of_match,
COUNT(*) AS Awards
FROM matches m
GROUP BY m.Winner,m.Player_of_match
ORDER BY Awards DESC
LIMIT 10;
#Query_19
SELECT Season,
Winner,
COUNT(*) AS Wins
FROM matches
GROUP BY Season,Winner
ORDER BY Season;