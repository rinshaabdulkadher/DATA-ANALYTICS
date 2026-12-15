create database health;
use health;


select * from healthcare;


# -- First 5 rows
SELECT * 
FROM healthcare 
LIMIT 5;

# last 5 rows
SELECT * FROM healthcare ORDER BY Room_Number DESC LIMIT 5;


# -- Total row count check
SELECT COUNT(*) AS Total_Rows 
FROM healthcare;

DESCRIBE healthcare;


# null and empty
select 
sum(name is null or name = '')as missing_name,
sum(age is null or age = '') as missing_age,
sum(gender is null or gender = '')as missing_gender,
sum(blood_type is null or blood_type= '')as missing_blood_type,
sum(medical_condition is null or medical_condition= '')as missing_medical_condition,
sum(date_of_admission is null or date_of_admission= '')as missing_date_of_admission,
sum(doctor is null or doctor ='')as missing_doctor,
sum(hospital is null or hospital = '')as  missing_hospital,
sum(insurance_provider is null or insurance_provider = '')as  missing_insurance_provider,
sum(billing_amount is null or billing_amount = '')as  missing_billing_amount,
sum(room_number is null or room_number = '')as  missing_room_number,
sum(admission_type is null or admission_type = '')as  missing_admission_type,
sum(discharge_date is null or discharge_date = '')as  missing_discharge_date,
sum(medication is null or medication = '')as  missing_medication,
sum(test_results is null or test_results = '')as  missing_test_results
from healthcare;



SELECT COUNT(*) - COUNT(DISTINCT name, age, gender, blood_type, medical_condition, 
                        date_of_admission, doctor, hospital, insurance_provider, 
                        billing_amount, room_number, admission_type, discharge_date, 
                        medication, test_results) AS duplicate_count 
FROM healthcare;



# countduplicate row
SELECT 
    Name, Age, Medical_Condition, Date_of_Admission, Hospital, 
    COUNT(*) AS occurrences
FROM healthcare
GROUP BY Name, Age, Medical_Condition, Date_of_Admission, Hospital
HAVING COUNT(*) > 1;

ALTER TABLE healthcare ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY FIRST;

WITH RankedDuplicates AS (
    SELECT id,
           ROW_NUMBER() OVER (
               PARTITION BY Name, Age, Gender, Blood_Type, Medical_Condition, 
                            Date_of_Admission, Doctor, Hospital, Insurance_Provider, 
                            Billing_Amount, Room_Number, Admission_Type, Discharge_Date, 
                            Medication, Test_Results
               ORDER BY id
           ) as rn
    FROM healthcare
)
DELETE FROM healthcare
WHERE id IN (SELECT id FROM RankedDuplicates WHERE rn > 1);



# varifying after removing duplicate
SELECT COUNT(*) AS Total_Rows_After_Cleaning 
FROM healthcare;

SELECT COUNT(*) - COUNT(DISTINCT name, age, gender, blood_type, medical_condition, 
                        date_of_admission, doctor, hospital, insurance_provider, 
                        billing_amount, room_number, admission_type, discharge_date, 
                        medication, test_results) AS duplicate_count 
FROM healthcare;

UPDATE healthcare 
SET Date_of_Admission = STR_TO_DATE(Date_of_Admission, '%d-%m-%Y'),
    Discharge_Date = STR_TO_DATE(Discharge_Date, '%d-%m-%Y');
    
ALTER TABLE healthcare MODIFY COLUMN Date_of_Admission DATE;
ALTER TABLE healthcare MODIFY COLUMN Discharge_Date DATE;

select  date_of_admission  from healthcare;

describe healthcare;

SELECT * FROM healthcare 
WHERE Age < 0 OR Age > 100;


SELECT * FROM healthcare 
WHERE Billing_Amount < 0;

SELECT DISTINCT Gender FROM healthcare;

CREATE TABLE healthcare_cleaned AS 
SELECT * FROM healthcare;




#analysing
SELECT medical_condition, COUNT(*) AS total_patients
FROM healthcare
GROUP BY medical_condition
ORDER BY total_patients DESC;



SELECT hospital, SUM(billing_amount) AS total_billing
FROM healthcare
GROUP BY hospital
ORDER BY total_billing DESC
LIMIT 5;


SELECT insurance_provider, COUNT(*) AS patient_count
FROM healthcare
GROUP BY insurance_provider
ORDER BY patient_count DESC;

SELECT gender, COUNT(*) AS patient_count
FROM healthcare
GROUP BY gender;

SELECT admission_type, COUNT(*) AS total_admissions
FROM healthcare
GROUP BY admission_type
ORDER BY total_admissions DESC;


SELECT medical_condition, ROUND(AVG(billing_amount), 2) AS avg_billing
FROM healthcare
GROUP BY medical_condition
ORDER BY avg_billing DESC;


SELECT test_results, COUNT(*) AS result_count
FROM healthcare
GROUP BY test_results
ORDER BY result_count DESC;

SELECT doctor, COUNT(*) AS patient_count
FROM healthcare
GROUP BY doctor
ORDER BY patient_count DESC
LIMIT 5;

SELECT medical_condition, ROUND(AVG(age), 1) AS avg_age
FROM healthcare
GROUP BY medical_condition
ORDER BY avg_age DESC;

SELECT medication, COUNT(*) AS usage_count
FROM healthcare
GROUP BY medication
ORDER BY usage_count DESC;



