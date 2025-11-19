-- Task 3: SQL for Data Analysis (MySQL) using provided dataset

SET @@local_infile=1;


-- Table: customer_dim

DROP TABLE IF EXISTS `customer_dim`;

CREATE TABLE `customer_dim` (

  `coustomer_key` VARCHAR(255),
  `name` VARCHAR(255),
  `contact_no` INT,
  `nid` INT

) ENGINE=InnoDB;


-- Table: item_dim

DROP TABLE IF EXISTS `item_dim`;

CREATE TABLE `item_dim` (

  `item_key` VARCHAR(255),
  `item_name` VARCHAR(255),
  `desc` VARCHAR(255),
  `unit_price` DECIMAL(14,2),
  `man_country` VARCHAR(255),
  `supplier` VARCHAR(255),
  `unit` VARCHAR(255)

) ENGINE=InnoDB;


-- Table: store_dim

DROP TABLE IF EXISTS `store_dim`;

CREATE TABLE `store_dim` (

  `store_key` VARCHAR(255),
  `division` VARCHAR(255),
  `district` VARCHAR(255),
  `upazila` VARCHAR(255)

) ENGINE=InnoDB;


-- Table: time_dim

DROP TABLE IF EXISTS `time_dim`;

CREATE TABLE `time_dim` (

  `time_key` VARCHAR(255),
  `date` DATE,
  `hour` INT,
  `day` INT,
  `week` VARCHAR(255),
  `month` INT,
  `quarter` VARCHAR(255),
  `year` INT

) ENGINE=InnoDB;


-- Table: fact_table

DROP TABLE IF EXISTS `fact_table`;

CREATE TABLE `fact_table` (

  `payment_key` VARCHAR(255),
  `coustomer_key` VARCHAR(255),
  `time_key` VARCHAR(255),
  `item_key` VARCHAR(255),
  `store_key` VARCHAR(255),
  `quantity` INT,
  `unit` VARCHAR(255),
  `unit_price` DECIMAL(14,2),
  `total_price` DECIMAL(14,2)

) ENGINE=InnoDB;


-- Table: Trans_dim

DROP TABLE IF EXISTS `Trans_dim`;

CREATE TABLE `Trans_dim` (

  `payment_key` VARCHAR(255),
  `trans_type` VARCHAR(255),
  `bank_name` VARCHAR(255)

) ENGINE=InnoDB;


-- Load data into customer_dim

LOAD DATA LOCAL INFILE 'dataset/customer_dim.csv'

INTO TABLE `customer_dim`

FIELDS TERMINATED BY ','

OPTIONALLY ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 LINES;


-- Load data into item_dim

LOAD DATA LOCAL INFILE 'dataset/item_dim.csv'

INTO TABLE `item_dim`

FIELDS TERMINATED BY ','

OPTIONALLY ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 LINES;


-- Load data into store_dim

LOAD DATA LOCAL INFILE 'dataset/store_dim.csv'

INTO TABLE `store_dim`

FIELDS TERMINATED BY ','

OPTIONALLY ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 LINES;


-- Load data into time_dim

LOAD DATA LOCAL INFILE 'dataset/time_dim.csv'

INTO TABLE `time_dim`

FIELDS TERMINATED BY ','

OPTIONALLY ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 LINES;


-- Load data into fact_table

LOAD DATA LOCAL INFILE 'dataset/fact_table.csv'

INTO TABLE `fact_table`

FIELDS TERMINATED BY ','

OPTIONALLY ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 LINES;


-- Load data into Trans_dim

LOAD DATA LOCAL INFILE 'dataset/Trans_dim.csv'

INTO TABLE `Trans_dim`

FIELDS TERMINATED BY ','

OPTIONALLY ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 LINES;


-- 1. Total revenue by store (using total_price and store_key)
SELECT store_key, SUM(total_price) AS total_revenue
FROM fact_table
GROUP BY store_key
ORDER BY total_revenue DESC;

-- 2. Top 10 customers by total spending
SELECT coustomer_key, SUM(total_price) AS total_spent
FROM fact_table
GROUP BY coustomer_key
ORDER BY total_spent DESC
LIMIT 10;

-- 3. Revenue by month and year (joining time_dim)
SELECT t.year, t.month, SUM(f.total_price) AS total_revenue
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key
GROUP BY t.year, t.month
ORDER BY t.year, t.month;

-- 4. Items with average total_price above overall average
SELECT item_key, AVG(total_price) AS avg_sales
FROM fact_table
GROUP BY item_key
HAVING AVG(total_price) > (SELECT AVG(total_price) FROM fact_table)
ORDER BY avg_sales DESC;

-- 5. View for customer revenue with names
DROP VIEW IF EXISTS customer_revenue;
CREATE VIEW customer_revenue AS
SELECT c.coustomer_key,
       c.name AS customer_name,
       SUM(f.total_price) AS total_revenue
FROM fact_table f
JOIN customer_dim c ON f.coustomer_key = c.coustomer_key
GROUP BY c.coustomer_key, c.name;

-- 6. Indexes for optimization on foreign-key-like columns
CREATE INDEX idx_fact_customer ON fact_table(coustomer_key);
CREATE INDEX idx_fact_store ON fact_table(store_key);
CREATE INDEX idx_fact_time ON fact_table(time_key);
CREATE INDEX idx_fact_item ON fact_table(item_key);
