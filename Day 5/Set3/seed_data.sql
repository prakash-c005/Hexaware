USE HospitalDB;
GO
INSERT INTO Department VALUES (1,'Cardiology'),(2,'Orthopaedics');
INSERT INTO Doctor VALUES (1,'Dr. Anitha',1),(2,'Dr. Bala',2),(3,'Dr. Farah',1);
INSERT INTO Patient VALUES (1,'Asha','Coimbatore'),(2,'Ravi','Salem'),(3,'Meena','Erode');
INSERT INTO Visit (VisitID,PatientID,DoctorID,VisitDate,Diagnosis) VALUES
(1,1,1,'2026-11-05','Hypertension'),(2,2,2,'2026-11-18','Fracture'),(3,3,3,'2026-12-02','Arrhythmia');
INSERT INTO Prescription VALUES (1,1,'Amlodipine'),(2,1,'Paracetamol'),(3,1,'Metoprolol');
INSERT INTO Billing VALUES (1,1,800),(2,2,4500),(3,3,1200);
GO
UPDATE Visit SET Status = 'Closed' WHERE VisitID = 1;
DELETE FROM Visit WHERE VisitID = 2;
-- Patients visited in November 2026
SELECT p.PatientName, v.VisitDate FROM Patient p JOIN Visit v ON v.PatientID=p.PatientID
WHERE v.VisitDate >= '2026-11-01' AND v.VisitDate < '2026-12-01';
-- Doctors of a department
SELECT d.DoctorName FROM Doctor d JOIN Department x ON x.DeptID=d.DeptID WHERE x.DeptName LIKE 'Cardio%';
GO
-- ALTER TABLE: add column
ALTER TABLE Patient ADD insurance_id VARCHAR(20) NULL;  -- existing rows get NULL
GO
SELECT * FROM Patient;
GO
-- Rename table: data and constraints stay; old name stops working
EXEC sp_rename 'Billing', 'Invoice';
GO
SELECT * FROM Invoice;
GO
-- Drop constraint: negative amounts are now accepted
ALTER TABLE Invoice DROP CONSTRAINT CK_Amount;
GO
BEGIN TRAN; UPDATE Invoice SET Amount = -1 WHERE BillID = 1; SELECT * FROM Invoice WHERE BillID = 1; ROLLBACK;
GO
