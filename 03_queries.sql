SELECT * FROM patient;

SELECT * FROM doctor;

SELECT * FROM bill;

SELECT *
FROM patient
WHERE age > 30;

SELECT AVG(salary)
FROM doctor;

SELECT MAX(amount)
FROM bill;

SELECT COUNT(*)
FROM patient;

SELECT d.doctor_name,
       COUNT(*) total_patients
FROM doctor d
JOIN appointment a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name;

SELECT p.patient_name,
       d.doctor_name,
       d.specialization
FROM patient p
JOIN appointment a
ON p.patient_id = a.patient_id
JOIN doctor d
ON a.doctor_id = d.doctor_id;

SELECT p.patient_name,
       m.medicine_name
FROM prescription pr
JOIN patient p
ON pr.patient_id = p.patient_id
JOIN medicine m
ON pr.medicine_id = m.medicine_id;


