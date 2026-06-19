
CREATE TABLE patient(
    patient_id NUMBER PRIMARY KEY,
    patient_name VARCHAR2(20),
    gender VARCHAR2(10),
    age NUMBER(10),
    mobile VARCHAR2(15),
    address VARCHAR2(50)
);

CREATE TABLE doctor(
    doctor_id NUMBER PRIMARY KEY,
    doctor_name VARCHAR2(20),
    specialization VARCHAR2(30),
    salary NUMBER
);

CREATE TABLE appointment(
    apppintment_id NUMBER PRIMARY KEY,
    patient_id NUMBER,
    doctor_id NUMBER,
    appointment_date DATE,
    FOREIGN KEY(patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY(doctor_id) REFERENCES doctor(doctor_id)
);

CREATE TABLE room(
    room_id NUMBER PRIMARY KEY,
    room_type VARCHAR2(20),
    charges NUMBER
);

CREATE TABLE admission(
    admission_id NUMBER PRIMARY KEY,
    patient_id NUMBER,
    room_id NUMBER,
    admission_date DATE,
    discharge_date DATE,
    FOREIGN KEY(patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY(room_id) REFERENCES room(room_id)
);

CREATE TABLE medicine(
    medicine_id NUMBER PRIMARY KEY,
    medicine_name VARCHAR2(30),
    price NUMBER
);

CREATE TABLE prescription(
    presciption_id NUMBER PRIMARY KEY,
    patient_id NUMBER,
    doctor_id NUMBER,
    medicine_id NUMBER,
    FOREIGN KEY(patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY(doctor_id) REFERENCES doctor(doctor_id),
    FOREIGN KEY(medicine_id) REFERENCES medicine(medicine_id)
);

CREATE TABLE bill(
    bill_id NUMBER PRIMARY KEY,
    patient_id NUMBER,
    amount NUMBER,
    bill_date DATE,
    FOREIGN KEY(patient_id) REFERENCES patient(patient_id)
);