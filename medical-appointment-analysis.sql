USE healthcare_db;

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/SMARTECH/Documents/KaggleV2-May-2016.csv'
INTO TABLE patient_appointments
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select *
from patient_appointments
limit 10;

SELECT * 
FROM patient_appointments
WHERE Age < 0 OR Age > 115;

delete from patient_appointments
WHERE Age < 0 OR Age > 115;

select appointmentid, count(*) occurence_count
from patient_appointments
group by appointmentid
having count(*) > 1;

select *
from patient_appointments;

select distinct gender from patient_appointments;
select distinct No_show from patient_appointments;

UPDATE patient_appointments
SET Gender = UPPER(TRIM(Gender)),
    No_show = UPPER(TRIM(No_show));
    
UPDATE patient_appointments
set scheduledday = TRIM(ScheduledDay),
	appointmentday = TRIM(AppointmentDay);
    
UPDATE patient_appointments
SET 
    ScheduledDay = STR_TO_DATE(ScheduledDay, '%Y-%m-%dT%H:%i:%sZ'),
    AppointmentDay = STR_TO_DATE(AppointmentDay, '%Y-%m-%dT%H:%i:%sZ');
    
SELECT * 
FROM patient_appointments
WHERE DATE(AppointmentDay) < DATE(ScheduledDay);
    
DELETE FROM patient_appointments
WHERE DATE(AppointmentDay) < DATE(ScheduledDay);

ALTER TABLE patient_appointments
ADD COLUMN waiting_days INT;

UPDATE patient_appointments
SET waiting_days = DATEDIFF(DATE(AppointmentDay), DATE(ScheduledDay));

SELECT ScheduledDay, AppointmentDay, waiting_days 
FROM patient_appointments 
LIMIT 5;

SELECT 
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN No_show = 'YES' THEN 1 ELSE 0 END) total_noshows,
    ROUND(
        (SUM(CASE WHEN No_show = 'YES' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 
        2
    ) AS noshow_percentage
FROM patient_appointments;

SELECT No_show,
    COUNT(*) AS total_appointments,
    ROUND(AVG(waiting_days), 1) AS avg_waiting_days
FROM patient_appointments
GROUP BY No_show;

SELECT SMS_received,
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN No_show = 'YES' THEN 1 ELSE 0 END) AS total_noshows,
    ROUND(
        (SUM(CASE WHEN No_show = 'YES' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 
        2
    ) AS noshow_percentage
FROM patient_appointments
GROUP BY SMS_received;

SELECT 
    SMS_received,
    COUNT(*) AS total_appointments,
    ROUND(AVG(waiting_days), 1) AS avg_wait_time,
    ROUND(
        (SUM(CASE WHEN No_show = 'YES' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 
        2
    ) AS noshow_percentage
FROM patient_appointments
GROUP BY SMS_received;

SELECT 
    CASE 
        WHEN Age BETWEEN 0 AND 12 THEN '0-12 (Child)'
        WHEN Age BETWEEN 13 AND 24 THEN '13-24 (Youth)'
        WHEN Age BETWEEN 25 AND 54 THEN '25-54 (Adult)'
        WHEN Age BETWEEN 55 AND 74 THEN '55-74 (Older Adult)'
        ELSE '75+ (Senior)'
    END AS age_group,
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN No_show = 'YES' THEN 1 ELSE 0 END) AS total_noshows,
    ROUND(
        (SUM(CASE WHEN No_show = 'YES' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 
        2
    ) AS noshow_percentage
FROM patient_appointments
GROUP BY age_group
ORDER BY noshow_percentage DESC;

SELECT 
    SMS_received,
    COUNT(*) AS total_appointments,
    ROUND(AVG(waiting_days), 1) AS avg_waiting_days,
    ROUND(
        (SUM(CASE WHEN No_show = 'YES' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 
        2
    ) AS noshow_percentage
FROM patient_appointments
GROUP BY SMS_received;