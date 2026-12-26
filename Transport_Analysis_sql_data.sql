
## Create a new database and use that for the analysis
Create database TransportAnalysis;
Use TransportAnalysis;

##Upload the Csv files and check the data
show tables;
select * from transportanalysis_cleaned_data;
show tables;
select * from `transport_analysis_cleaned_data (1)`;

## Rename your tables to understand them quickly and easier to use while doing analysis
RENAME TABLE `transport_analysis_cleaned_data (1)`
TO `transport_interest_by_region`;
select * from transport_interest_by_region;
Rename table transportanalysis_cleaned_data to transport_interest_over_time;
select * from transport_interest_over_time;

## Find out the average search interest for each trainline using the table search_interest_over_time
select 
AVG(`London North Eastern Railway`) As AVGLNER,
AVG(`Northern Trains`) as AVGNorthernTrain,
AVG(`Avanti West Coast`) as AVGAvantiWestCoast,
AVG(`National Rail`) as AVGNationalRail,
AVG(`Transport For London`) as AVGTFL
from transport_interest_over_time;

## FInd out the average search interest for each trainline in each region using the table search_interest_by_region
select Region,
avg(`London North Eastern Railway`) As LNERAvg,
AVG(`Northern Trains`) as NorthernTrainsAvg,
AVG(`Avanti West Coast`) as AvantiWetCoatAvg,
AVG(`National Rail`) as NationalRailAvg,
AVG(`Transport For London`) as TFLAvg
from transport_interest_by_region
Group by Region;


## Find out each trainline's average search interest grouped by year so as to undertand which trainline had the highest search interest each year.
select 
YEAR(STR_TO_DATE(Time, '%d-%m-%Y')) AS Search_Year,
AVG(`London North Eastern Railway`) As AVGLNER,
AVG(`Northern Trains`) as AVGNorthernTrain,
AVG(`Avanti West Coast`) as AVGAvantiWestCoast,
AVG(`National Rail`) as AVGNationalRail,
AVG(`Transport For London`) as AVGTFL
from transport_interest_over_time
group by search_year
order by search_year;

#### Find out each trainline's average search interest grouped by month so as to undertand which trainline had the highest search interest each month.
select 
month(STR_TO_DATE(Time, '%d-%m-%Y')) AS Search_Month,
AVG(`London North Eastern Railway`) As AVGLNER,
AVG(`Northern Trains`) as AVGNorthernTrain,
AVG(`Avanti West Coast`) as AVGAvantiWestCoast,
AVG(`National Rail`) as AVGNationalRail,
AVG(`Transport For London`) as AVGTFL
from transport_interest_over_time
group by search_month
order by search_month;


