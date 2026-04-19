-- 1.Patient Admission Details with Assigned Doctor and Department 
use hospital;

SELECT 
    a.Admission_ID,
    p.Patient_Name,
    d.Doctor_Name,
    d.Department,
    a.Admission_Date
FROM admissions a
JOIN patients p ON a.Patient_ID = p.Patient_ID
JOIN doctors d ON a.Doctor_ID = d.Doctor_ID;

-- 2. Average Length of Stay (LOS) by Department
SELECT 
    d.Department,
    AVG(a.Length_of_Stay) AS avg_los
FROM admissions a
JOIN doctors d ON a.Doctor_ID = d.Doctor_ID
GROUP BY d.Department;

-- 3. Bed Utilization by Bed Type
SELECT 
    b.Bed_Type,
    COUNT(a.Admission_ID) AS usage_count
FROM admissions a
JOIN beds b ON a.Bed_ID = b.Bed_ID
GROUP BY b.Bed_Type;

-- 4. Average Waiting Time by Patient Gender
SELECT 
    p.Gender,
    AVG(a.Waiting_Time_Minutes) AS avg_wait
FROM admissions a
JOIN patients p ON a.Patient_ID = p.Patient_ID
GROUP BY p.Gender;

-- 5. Top 5 Doctors by Number of Patients Handled
SELECT 
    d.Doctor_Name,
    COUNT(a.Admission_ID) AS total_patients
FROM admissions a
JOIN doctors d ON a.Doctor_ID = d.Doctor_ID
GROUP BY d.Doctor_Name
ORDER BY total_patients DESC
LIMIT 5;

-- 6. Daily Admission Trends
SELECT 
    Admission_Date,
    COUNT(*) AS total_admissions
FROM admissions
GROUP BY Admission_Date
ORDER BY Admission_Date;

-- 7. Department and Bed Type Analysis (Patient Count & Avg LOS)
SELECT 
    d.Department,
    b.Bed_Type,
    COUNT(a.Admission_ID) AS patients,
    AVG(a.Length_of_Stay) AS avg_los
FROM admissions a
JOIN doctors d ON a.Doctor_ID = d.Doctor_ID
JOIN beds b ON a.Bed_ID = b.Bed_ID
GROUP BY d.Department, b.Bed_Type;

-- 8. Total Patients by Department
SELECT d.Department, COUNT(*) AS patients
FROM admissions a
JOIN doctors d ON a.Doctor_ID = d.Doctor_ID
GROUP BY d.Department;