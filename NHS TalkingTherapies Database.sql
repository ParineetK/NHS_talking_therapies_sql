USE PortfolioProject;

DROP TABLE IF EXISTS NHSTalkingTherapies;

CREATE TABLE NHSTalkingTherapies (
    REPORTING_PERIOD_START DATE,
    REPORTING_PERIOD_END   DATE,
    GROUP_TYPE             VARCHAR(50),
    ORG_CODE1              VARCHAR(50),
    ORG_NAME1              VARCHAR(255),
    ORG_CODE2              VARCHAR(50),
    ORG_NAME2              VARCHAR(255),
    MEASURE_ID             VARCHAR(20),
    MEASURE_NAME           VARCHAR(255),
    MEASURE_VALUE          VARCHAR(50)
);

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE '/Users/parineetkaur/Downloads/nhstalkingtherapies_time_series_feb_2025_feb_2026_key_measures 3.csv'
INTO TABLE NHSTalkingTherapies
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM NHSTalkingTherapies;

SELECT GROUP_TYPE, COUNT(*) AS row_count
FROM NHSTalkingTherapies
GROUP BY GROUP_TYPE;