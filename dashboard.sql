CREATE DATABASE NFHS;
USE NFHS;
SET GLOBAL local_infile = 1;
CREATE TABLE nfhs_data (
    Unique_ID CHAR(20) PRIMARY KEY,
    Sex	INT,
    State INT,
	Type_of_place_of_residence INT,
	Wealth_index_combined INT,
	Age INT,
	Combined_BMI DOUBLE,
	BMI_Category VARCHAR(30),
	Obesity INT,
	Age_Group CHAR(10)
);
LOAD DATA LOCAL INFILE "D:/Extras/NFHS/NFHS_FEATURED_DATA.csv"
INTO TABLE nfhs_data
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'   -- Use '\r\n' if you are on Windows
IGNORE 1 LINES;            -- Skips the header row
CREATE VIEW obesity_data AS
SELECT

COUNT(*) AS Population,

SUM(Obesity) AS Obese,

ROUND(AVG(Obesity)*100,2) AS obesity_data

FROM nfhs_data;

CREATE VIEW wealth_vs_obesity AS
SELECT

wealth_index_combined,

COUNT(*) Population,

SUM(Obesity) Obese,

ROUND(AVG(Obesity)*100,2) Obesity_Rate

FROM nfhs_data

GROUP BY wealth_index_combined

ORDER BY wealth_index_combined;

CREATE VIEW residence_vs_obesity AS
SELECT

Type_of_place_of_residence,

COUNT(*) Population,

ROUND(AVG(Obesity)*100,2) Obesity_Rate

FROM nfhs_data

GROUP BY Type_of_place_of_residence;

CREATE VIEW gender_segment AS

SELECT
Sex,
COUNT(*) Population,

ROUND(AVG(Obesity)*100,2) Obesity_Rate

FROM nfhs_data

GROUP BY Sex;

-- Age Segmentation
CREATE VIEW age_seg AS
SELECT

CASE

WHEN Age<18 THEN 'Below 18'

WHEN Age BETWEEN 18 AND 30 THEN '18-30'

WHEN Age BETWEEN 31 AND 45 THEN '31-45'

WHEN Age BETWEEN 46 AND 60 THEN '46-60'

ELSE '60+'

END Age_Group1,

COUNT(*) Population,

ROUND(AVG(Obesity)*100,2) Obesity_Rate

FROM nfhs_data

GROUP BY Age_Group1;

-- WEALTH AND RESIDENCE
CREATE VIEW weal_resi AS
SELECT

wealth_index_combined,

Type_of_place_of_residence,

ROUND(AVG(Obesity)*100,2) Obesity_Rate

FROM nfhs_data

GROUP BY wealth_index_combined,Type_of_place_of_residence

ORDER BY wealth_index_combined,Type_of_place_of_residence;

-- Wealth × Gender
CREATE VIEW weal_gen AS
SELECT

wealth_index_combined,

Sex,

ROUND(AVG(Obesity)*100,2) Obesity_Rate

FROM nfhs_data

GROUP BY wealth_index_combined,Sex
ORDER BY wealth_index_combined,Sex;

-- Risk Segmentation
CREATE VIEW risk_seg AS
SELECT

wealth_index_combined,

Type_of_place_of_residence,

Sex,

ROUND(AVG(Obesity)*100,2) Obesity_Rate

FROM nfhs_data

GROUP BY

wealth_index_combined,

Type_of_place_of_residence,

Sex

ORDER BY Obesity_Rate DESC; 

-- dashboard summary
CREATE VIEW dashboard_summary AS

SELECT

wealth_index_combined,

Type_of_place_of_residence,

Sex,

COUNT(*) Population,

SUM(Obesity) Obese,

ROUND(AVG(Obesity)*100,2) Obesity_Rate,

AVG(age) Average_Age

FROM nfhs_data

GROUP BY

wealth_index_combined,

Type_of_place_of_residence,

Sex
order by Obesity_rate DESC;