CREATE OR REPLACE TRIGGER patient_insert_trigger
BEFORE INSERT
ON patient
FOR EACH ROW
BEGIN
   DBMS_OUTPUT.PUT_LINE('New Patient Added');
END;
/