
LOAD DATA INFILE 'forex_analytical_system.csv'
INTO TABLE forexmarket_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@timestamp, PAIRS, BID, ASK, LOW, HIGH, SPREAD, SPREAD_PIPS)
SET TIMESTAMP = STR_TO_DATE(@timestamp, '%d-%m-%Y %H:%i');

SELECT TIMESTAMP FROM forexmarket_data;

#1. to find the total number of records in the dataset
SELECT COUNT(*) AS total_rows
FROM forexmarket_data;

#2.Count how many records exist for each currency pair
SELECT PAIRS, COUNT(*) AS record_count
FROM forexmarket_data
GROUP BY PAIRS
ORDER BY record_count DESC;

#3.Calculate the average spread for each pair
SELECT PAIRS, AVG(SPREAD_PIPS) AS avg_spread_pips
FROM forexmarket_data
GROUP BY PAIRS
ORDER BY avg_spread_pips ASC;

#4.to find the minimum and maximum spread values recorded
SELECT MIN(SPREAD_PIPS) AS min_spread,
       MAX(SPREAD_PIPS) AS max_spread
FROM forexmarket_data;

#4.to find the costliest trade
SELECT *
FROM forexmarket_data
ORDER BY SPREAD_PIPS DESC
LIMIT 10;

#5.to find chepest trade
SELECT *
FROM forexmarket_data
ORDER BY SPREAD_PIPS ASC
LIMIT 10;

#6.to find the volatility for each pair
SELECT PAIRS, AVG(HIGH - LOW) AS avg_volatility
FROM forexmarket_data
GROUP BY PAIRS
ORDER BY avg_volatility DESC;

#7.how many times the spread was above 100 pips
SELECT PAIRS,COUNT(*) AS count_above_100_pips
FROM forexmarket_data
WHERE SPREAD_PIPS > 100;

#8.Daily average spread for each currency pair
SELECT DATE(TIMESTAMP) AS trade_date, PAIRS,
       AVG(SPREAD_PIPS) AS avg_daily_spread
FROM forexmarket_data
GROUP BY DATE(TIMESTAMP), PAIRS
ORDER BY trade_date, PAIRS;

#9.Average bid, ask, low, and high for each pair
SELECT PAIRS,
       AVG(BID) AS avg_bid,
       AVG(ASK) AS avg_ask,
       AVG(LOW) AS avg_low,
       AVG(HIGH) AS avg_high
FROM forexmarket_data
GROUP BY PAIRS;


#10.Spread variation (Difference between max and min spread)
SELECT PAIRS,
       MAX(SPREAD_PIPS) - MIN(SPREAD_PIPS) AS spread_variation
FROM forexmarket_data
GROUP BY PAIRS
ORDER BY spread_variation DESC;

#11.Identify the time when spread was highest
SELECT TIMESTAMP, PAIRS, SPREAD_PIPS
FROM forexmarket_data
ORDER BY SPREAD_PIPS DESC
LIMIT 1;


#12.Count number of trades with spread below 10 pips
SELECT COUNT(*) AS low_cost_trades
FROM forexmarket_data
WHERE SPREAD_PIPS < 10;

#13.Find how many trades happened each day
SELECT DATE(TIMESTAMP) AS trade_date, COUNT(*) AS total_trades
FROM forexmarket_data
GROUP BY DATE(TIMESTAMP)
ORDER BY total_trades DESC;

#14.Identify the top 5 most volatile days
SELECT DATE(TIMESTAMP) AS trade_date,
       AVG(HIGH - LOW) AS avg_daily_volatility
FROM forexmarket_data
GROUP BY DATE(TIMESTAMP)
ORDER BY avg_daily_volatility DESC
LIMIT 5;

#15.Classify spreads into “Low, Medium, High” for risk analysis
SELECT 
    CASE 
        WHEN SPREAD_PIPS < 10 THEN 'LOW COST'
        WHEN SPREAD_PIPS BETWEEN 10 AND 50 THEN 'MEDIUM COST'
        ELSE 'HIGH COST'
    END AS spread_category,
    COUNT(*) AS total_records
FROM forexmarket_data
GROUP BY spread_category;



