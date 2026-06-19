CREATE OR REPLACE PROCEDURE increase_salary(
p_doctor_id NUMBER,
p_inc NUMBER
)
IS
BEGIN
   UPDATE doctor
   SET salary = salary + p_inc
   WHERE doctor_id = p_doctor_id;

   COMMIT;
END;
/