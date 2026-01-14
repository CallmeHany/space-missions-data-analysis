select *  from spacemissions

--                  Data Understanding        --
-- What is the total number of space missions in the dataset?

select count(Mission) from spacemissions


--How many missions have missing launch cost values?

select count(*) as [Missing launch cost]
from spacemissions
where price Is Null


--What distinct mission status values exist in the dataset?

select DISTINCT MissionStatus from spacemissions 


-- How many missions were launched by each company?

select Company,COUNT(Mission) as [count of launches]
from spacemissions
group by Company 
order by  [count of launches] desc


-- How many missions were launched from each country?

select country,COUNT(Mission) as [count of launches]
from spacemissions
group by country 
order by  [count of launches] desc



--               Mission Success Analysis             --



-- What percentage of missions were successful overall?

SELECT  round( (SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 2 ) AS [Success Percentage]
FROM spacemissions


-- How many successful missions were launched by each company?

SELECT company ,count (Mission) as [count of Successful launches]
FROM spacemissions
where MissionStatus = 'Success'
group by company
order by  [count of Successful launches] desc


-- What is the mission success rate for each company?

SELECT Company,
    count(*) AS [Total Missions],
    SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) AS [Successful Missions],
    round( (SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 2  ) AS [Success Rate Percentage]
FROM spacemissions
GROUP BY Company
ORDER BY [Success Rate Percentage] DESC;


-- How does mission success vary by rocket status (Active vs Retired)?

SELECT  RocketStatus,
    COUNT(*) AS [Total Missions], SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) AS [Successful Missions],
    ROUND( (SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 2 ) AS [Success Rate Percentage]
FROM spacemissions
GROUP BY RocketStatus
ORDER BY [Success Rate Percentage] DESC;


-- Which rockets have the highest number of successful launches?

SELECT Rocket, COUNT(*) AS [Successful Launches]
FROM spacemissions
WHERE MissionStatus = 'Success'
GROUP BY Rocket
ORDER BY [Successful Launches] DESC


--              Time Based Analysis          --



-- How many space missions were launched each year?

select year(Date) as 'Year', COUNT(*) as 'Missions'
from spacemissions
group by year(Date)
order by Missions desc


-- How has the mission success rate changed over time?

select YEAR(Date) as 'Year',
count (*) as [Total missions] ,
sum (case when MissionStatus = 'Success' then 1 else 0 end)  as [Successful Missions] ,
ROUND(   (SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),2) AS [Success Rate Percentage]
from spacemissions
group by YEAR(Date)
order by [Success Rate Percentage] desc


-- Which year recorded the highest number of launches?

select top 1  YEAR(date) as 'Year'  , count(*) as 'launches'
from spacemissions
group by YEAR(Date)
order by launches desc 


-- How do mission outcomes compare before and after the year 2000?

SELECT  CASE WHEN YEAR(Date) < 2000 THEN 'Before 2000' ELSE 'After 2000' END AS [Time Period],
    COUNT(*) AS [Total Missions],
    SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) AS [Successful Missions],
    SUM(CASE WHEN MissionStatus <> 'Success' THEN 1 ELSE 0 END) AS [Failed Missions]
FROM spacemissions
GROUP BY  CASE WHEN YEAR(Date) < 2000 THEN 'Before 2000' ELSE 'After 2000' END ;


-- What is the average number of launches per year by decade?

SELECT  (YEAR(Date) / 10) * 10 AS Decade, COUNT(*) / COUNT(DISTINCT YEAR(Date)) AS [Avg Launches Per Year]
FROM spacemissions
GROUP BY (YEAR(Date) / 10) * 10
ORDER BY Decade


--                    Cost & Efficiency           --



--What is the average launch cost for successful missions (excluding missing values)?

select round ( avg (price),2) as [Launch Cost]
from spacemissions
where MissionStatus = 'Success' and price is not null


--How does average launch cost vary by company?

select company , round ( avg (price),2) as [Launch Cost]
from spacemissions
WHERE Price IS NOT NULL
group by Company
order by [Launch Cost] desc


--Is there a noticeable difference in launch cost between successful and failed missions?

select MissionStatus , round ( avg (price),2) as [Launch Cost]
from spacemissions
WHERE Price IS NOT NULL
group by MissionStatus
order by [Launch Cost] desc





--Which companies rank highest by mission success rate (minimum 10 launches)?

SELECT Company, COUNT(*) AS [Total Missions],
SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) AS [Successful Missions],
ROUND((SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) * 100.0)/ COUNT(*), 2) AS [Success Rate Percentage]
FROM spacemissions
GROUP BY Company
HAVING COUNT(*) >= 10
ORDER BY [Success Rate Percentage] DESC;


--What are the top 10 most reliable rockets based on mission success rate?

SELECT top 10 Rocket, COUNT(*) AS [Total Missions],
    SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) AS [Successful Missions],
    ROUND((SUM(CASE WHEN MissionStatus = 'Success' THEN 1 ELSE 0 END) * 100.0)/ COUNT(*), 2) AS [Success Rate Percentage]
FROM spacemissions
GROUP BY Rocket
ORDER BY [Success Rate Percentage] desc , [Total Missions] DESC;
