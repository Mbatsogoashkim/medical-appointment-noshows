# Medical Appointment No-Shows: SQL Data Cleaning & Analysis

## 📌 Project Overview
Healthcare systems face significant financial and operational challenges due to missed medical appointments. Every "no-show" represents lost revenue, wasted medical staff capacity, and delayed care for other patients.

This project analyzes **110,000+ patient appointment records** to uncover key factors driving attendance rates—specifically evaluating the impact of **wait times, text reminders, patient demographics, and underlying health conditions**.

---

## 🗂️ Dataset Information
* **Source:** [Kaggle - Medical Appointment No Shows](https://www.kaggle.com/datasets/joniarroba/noshowappointments)
* **Scope:** 110,527 appointments from public hospitals in Brazil
* **Primary Key:** `AppointmentID`
* **Target Variable:** `No_show` (`YES` = missed appointment, `NO` = attended)

---

## 🧼 SQL Data Cleaning & Transformation Pipeline
Data cleaning was performed in **MySQL Workbench** to ensure high data integrity prior to exploratory analysis:

1. **Outlier Filtering:** Removed unphysiologic and erroneous age records (`Age < 0 OR Age > 115`), eliminating corrupted records like `Age = -1`.
2. **Key Uniqueness Verification:** Validated `AppointmentID` integrity using `GROUP BY ... HAVING COUNT(*) > 1` to ensure no primary key duplicates existed.
3. **Text Normalization:** Standardized string variables using `TRIM()` and `UPPER()` on `Gender` and `No_show` to eliminate whitespace and casing inconsistencies.
4. **Data Type Casting:** Converted string timestamps (`ScheduledDay`, `AppointmentDay`) into proper standard SQL `DATETIME` objects using `STR_TO_DATE()`.
5. **Logic Anomaly Clean-up:** Audited and purged corrupt records where `AppointmentDay < ScheduledDay` (appointments scheduled *after* the occurrence date).
6. **Feature Engineering:** Calculated and added a permanent `waiting_days` column using `DATEDIFF()` to measure lead time between booking and appointment dates.

---

## 📊 Key Findings & Insights

### 1. Overall No-Show Baseline
* **Result:** **20.19% No-Show Rate** across 552,605 total analyzed records.
* **Takeaway:** Approximately **1 in 5 scheduled appointments** is missed across the hospital system.

### 2. Wait Time Dynamics
* **Attended Appointments (`NO`):** Average wait time of **8.8 days**
* **Missed Appointments (`YES`):** Average wait time of **15.8 days**
* **Takeaway:** Patients who missed their appointments waited nearly **twice as long** after booking compared to those who attended.

### 3. The SMS Reminder Paradox (Simpson's Paradox)
* **No SMS Sent (`0`):** **16.70%** No-Show Rate *(Avg Wait Time: ~5-6 days)*
* **SMS Sent (`1`):** **27.57%** No-Show Rate *(Avg Wait Time: 18+ days)*
* **Takeaway:** At first glance, text messages appear correlated with higher missed rates. However, cross-tabulating with `waiting_days` reveals that SMS reminders are primarily dispatched for long-lead appointments (18+ days out), where natural drop-off rates are inherently higher.

### 4. Demographic Vulnerability (Age Brackets)
* **Highest Miss Rate:** **Youth (Ages 13–24)** at **25.61%**
* **Lowest Miss Rate:** **Older Adults (Ages 55–74)** at **15.70%**
* **Takeaway:** Adolescents and young adults miss appointments at nearly **1.6x the rate** of older adults.

---

## 💡 Strategic Business Recommendations

1. **Shorten Lead Times for High-Risk Groups:**
   * Prioritize shorter booking windows for patients aged **13–24**, or implement quick 24-hour booking slots.

2. **Optimize SMS Scheduling:**
   * Shift text reminder logic from early dispatch (weeks before) to a multi-stage workflow (e.g., confirmation at booking + reminder **24 to 48 hours** prior to the appointment).

3. **Buffer Long-Lead Appointments:**
   * Implement double-booking or dynamic capacity management for appointment slots scheduled **more than 14 days in advance**, anticipating a ~25%+ no-show probability.

---

## 🚀 How to Run This Project

1. Download the dataset from [Kaggle](https://www.kaggle.com/datasets/joniarroba/noshowappointments).
2. Create a schema in MySQL Workbench and import the data.
3. Open and run `medical_appointment_analysis.sql` to execute all data cleaning and analysis queries.

Learning Disclosure: Completed as part of my self-taught Data Analytics roadmap. Queries and formulas were developed with assistance from AI for debugging and concept explanation as I build my independent SQL and Excel problem-solving skills.
