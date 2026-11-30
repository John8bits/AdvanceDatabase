-- CREATE TABLE dim_age (
--     age_id SMALLINT AUTO_INCREMENT PRIMARY KEY,
--     age TINYINT NOT NULL UNIQUE,
--     age_group VARCHAR(20) NOT NULL
-- );

-- CREATE TABLE dim_gender (
--     gender_id SMALLINT AUTO_INCREMENT PRIMARY KEY,
--     gender VARCHAR(30) NOT NULL UNIQUE
-- );

-- CREATE TABLE dim_blood_group (
--     blood_group_id SMALLINT AUTO_INCREMENT PRIMARY KEY,
--     blood_group VARCHAR(10) NOT NULL UNIQUE
-- );

-- CREATE TABLE dim_location (
--     location_id INT AUTO_INCREMENT PRIMARY KEY,
--     city VARCHAR(100) NOT NULL,
--     state_name VARCHAR(100) NOT NULL,
--     country VARCHAR(100) NOT NULL,
--     UNIQUE (city, state_name, country)
-- );	

-- CREATE TABLE dim_donation_center (
--     center_id SMALLINT AUTO_INCREMENT PRIMARY KEY,
--     center_name VARCHAR(150) NOT NULL UNIQUE
-- );

-- CREATE TABLE dim_date (
--     date_id INT PRIMARY KEY,
--     full_date DATE NOT NULL UNIQUE,
--     calendar_year SMALLINT NOT NULL,
--     calendar_month TINYINT NOT NULL,
--     month_name VARCHAR(15) NOT NULL
-- );

-- CREATE TABLE fact_donor_summary (
--     donor_summary_id INT AUTO_INCREMENT PRIMARY KEY,
--     donor_id VARCHAR(30) NOT NULL UNIQUE,

--     blood_group_id SMALLINT NOT NULL,
--     location_id INT NOT NULL,
--     center_id SMALLINT NOT NULL,
--     registration_date_id INT NOT NULL,
--     last_donation_date_id INT NULL,
--     age_id SMALLINT NOT NULL,
--     gender_id SMALLINT NOT NULL,

--     total_donations SMALLINT NOT NULL,
--     eligible_flag TINYINT(1) NOT NULL,
--     weight_kg DECIMAL(5,1),
--     hemoglobin_g_dl DECIMAL(4,1),

--     CONSTRAINT fk_fact_blood_group
--         FOREIGN KEY (blood_group_id)
--         REFERENCES dim_blood_group(blood_group_id),

--     CONSTRAINT fk_fact_location
--         FOREIGN KEY (location_id)
--         REFERENCES dim_location(location_id),

--     CONSTRAINT fk_fact_center
--         FOREIGN KEY (center_id)
--         REFERENCES dim_donation_center(center_id),

--     CONSTRAINT fk_fact_registration_date
--         FOREIGN KEY (registration_date_id)
--         REFERENCES dim_date(date_id),

--     CONSTRAINT fk_fact_last_donation_date
--         FOREIGN KEY (last_donation_date_id)
--         REFERENCES dim_date(date_id),

--     CONSTRAINT fk_fact_age
--         FOREIGN KEY (age_id)
--         REFERENCES dim_age(age_id),

--     CONSTRAINT fk_fact_gender
--         FOREIGN KEY (gender_id)
--         REFERENCES dim_gender(gender_id)
-- );

-- DESCRIBE blood_donor_raw_dataset;

-- SELECT COUNT(*) AS total_records
-- FROM blood_donor_raw_dataset;
