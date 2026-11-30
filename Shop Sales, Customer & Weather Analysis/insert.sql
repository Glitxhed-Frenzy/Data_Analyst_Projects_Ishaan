-- 1. Sales table
CREATE TABLE sales_raw (
    date DATE NOT NULL,
    shop_id SMALLINT NOT NULL,
    shop_name VARCHAR(100) NOT NULL,
    customers INTEGER NOT NULL,
    sales_usd NUMERIC(12,2) NOT NULL,

    PRIMARY KEY (date, shop_id)
);

SELECT * FROM sales_raw

-- 2. Customer survey table
CREATE TABLE survey_raw (
    date DATE PRIMARY KEY,
    pct_male NUMERIC(5,2),
    pct_female NUMERIC(5,2),
    pct_family NUMERIC(5,2),
    pct_single NUMERIC(5,2)
);

SELECT * FROM survey_raw

-- 3. Weather table
CREATE TABLE weather_raw (
    date DATE PRIMARY KEY,
    avg_temp_f NUMERIC(5,1),
    precip_in NUMERIC(6,2),
    is_rain SMALLINT,
    humidity_pct NUMERIC(5,1)
);


SELECT * FROM weather_raw



SELECT 
	s.date,
	TO_CHAR(s.date, 'FMDay') AS day_of_week,
	CASE WHEN EXTRACT(ISODOW FROM s.date) IN (6,7) THEN 'Weekend' ELSE 'Weekday' END AS is_weekend,
	EXTRACT(ISODOW FROM s.date),
	s.shop_id,
	s.shop_name,
	s.customers,
	s.sales_usd,
	ROUND(s.sales_usd/s.customers,2)::NUMERIC as sales_per_customer,
	sv.pct_male,
	sv.pct_female,
	sv.pct_family,
	sv.pct_single,
	w.avg_temp_f,
	w.precip_in,
	w.is_rain,
	humidity_pct
FROM sales_raw s
LEFT JOIN survey_raw sv
ON s.date = sv.date
LEFT JOIN weather_raw w
ON s.date = w.date
