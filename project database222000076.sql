create database if not exists biobankDb;
USE biobankDb;
CREATE TABLE if not exists BloodGroup (
    BloodGroup_ID INT PRIMARY KEY AUTO_INCREMENT,
    Blood_Group VARCHAR(5) NOT NULL
);
SHOW TABLES;
INSERT INTO BloodGroup (Blood_Group)
VALUES
('A+'),
('A-'),
('B+'),
('B-'),
('AB+'),
('AB-'),
('O+'),
('O-');
SELECT * FROM BloodGroup;
CREATE TABLE IF NOT EXISTS Donor (
    Donor_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Date_of_Birth DATE,
    Phone VARCHAR(20),
    BloodGroup_ID INT,
    FOREIGN KEY (BloodGroup_ID) REFERENCES BloodGroup(BloodGroup_ID)
);
SHOW TABLES;
INSERT INTO Donor
(Full_Name, Gender, Date_of_Birth, Phone, BloodGroup_ID)
VALUES
('Ahmed Hassan', 'Male', '2002-03-15', '01012345678', 1),
('Mariam Ali', 'Female', '2003-07-22', '01123456789', 8),
('Omar Mohamed', 'Male', '2001-11-10', '01234567890', 3),
('Sara Ahmed', 'Female', '2004-01-25', '01098765432', 5),
('Youssef Khaled', 'Male', '2002-09-18', '01512345678', 7);
SELECT * FROM Donor;
CREATE TABLE IF NOT EXISTS SampleType (
    SampleType_ID INT PRIMARY KEY AUTO_INCREMENT,
    Sample_Type VARCHAR(50) NOT NULL
);
INSERT INTO SampleType (Sample_Type)
VALUES
('Blood'),
('Plasma'),
('Serum'),
('Tissue'),
('Saliva');
CREATE TABLE IF NOT EXISTS Doctor (
    Doctor_ID INT PRIMARY KEY AUTO_INCREMENT,
    Doctor_Name VARCHAR(100) NOT NULL,
    Department VARCHAR(100),
    Phone VARCHAR(20)
);
INSERT INTO Doctor
(Doctor_Name, Department, Phone)
VALUES
('Dr. Ahmed Samir', 'Clinical Pathology', '01011112222'),
('Dr. Sara Mohamed', 'Hematology', '01122223333'),
('Dr. Omar Hassan', 'Laboratory Medicine', '01233334444');
CREATE TABLE IF NOT EXISTS StorageLocation (
    Storage_ID INT PRIMARY KEY AUTO_INCREMENT,
    Freezer_No VARCHAR(20) NOT NULL,
    Shelf_No VARCHAR(20) NOT NULL,
    Box_No VARCHAR(20) NOT NULL,
    Temperature DECIMAL(4,1)
);
INSERT INTO StorageLocation
(Freezer_No, Shelf_No, Box_No, Temperature)
VALUES
('Freezer 1', 'Shelf 1', 'Box 1', -80.0),
('Freezer 1', 'Shelf 1', 'Box 2', -80.0),
('Freezer 1', 'Shelf 2', 'Box 1', -20.0),
('Freezer 2', 'Shelf 1', 'Box 1', -80.0),
('Freezer 2', 'Shelf 2', 'Box 2', -20.0);
CREATE TABLE IF NOT EXISTS SampleStatus (
    Status_ID INT PRIMARY KEY AUTO_INCREMENT,
    Status_Name VARCHAR(30) NOT NULL
);
INSERT INTO SampleStatus (Status_Name)
VALUES
('Fresh'),
('Filtered'),
('Stored'),
('Used'),
('Discarded');
CREATE TABLE IF NOT EXISTS Sample (
    Sample_ID INT PRIMARY KEY AUTO_INCREMENT,
    Donor_ID INT NOT NULL,
    SampleType_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Storage_ID INT,
    Status_ID INT NOT NULL,
    Collection_Date DATE NOT NULL,
    Volume DECIMAL(6,2),

    FOREIGN KEY (Donor_ID) REFERENCES Donor(Donor_ID),
    FOREIGN KEY (SampleType_ID) REFERENCES SampleType(SampleType_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID),
    FOREIGN KEY (Storage_ID) REFERENCES StorageLocation(Storage_ID),
    FOREIGN KEY (Status_ID) REFERENCES SampleStatus(Status_ID)
);
INSERT INTO Sample
(Donor_ID, SampleType_ID, Doctor_ID, Storage_ID, Status_ID, Collection_Date, Volume)
VALUES
(1, 1, 1, 1, 1, '2026-08-01', 10.00),
(2, 2, 2, 2, 3, '2026-08-02', 5.00),
(3, 3, 1, 3, 2, '2026-08-03', 8.00),
(4, 4, 3, 4, 3, '2026-08-04', 15.00),
(5, 5, 2, 5, 1, '2026-08-05', 7.00);
SELECT
    Sample.Sample_ID,
    Donor.Full_Name,
    SampleType.Sample_Type,
    Doctor.Doctor_Name,
    Sample.Collection_Date,
    Sample.Volume,
    SampleStatus.Status_Name
FROM Sample
JOIN Donor
    ON Sample.Donor_ID = Donor.Donor_ID
JOIN SampleType
    ON Sample.SampleType_ID = SampleType.SampleType_ID
JOIN Doctor
    ON Sample.Doctor_ID = Doctor.Doctor_ID
JOIN SampleStatus
    ON Sample.Status_ID = SampleStatus.Status_ID;
    CREATE TABLE IF NOT EXISTS LaboratoryTest (
    Test_ID INT PRIMARY KEY AUTO_INCREMENT,
    Sample_ID INT NOT NULL,
    Test_Name VARCHAR(100) NOT NULL,
    Test_Date DATE NOT NULL,
    Result VARCHAR(100),
    
    FOREIGN KEY (Sample_ID) REFERENCES Sample(Sample_ID)
);
INSERT INTO LaboratoryTest
(Sample_ID, Test_Name, Test_Date, Result)
VALUES
(1, 'CBC', '2026-08-06', 'Normal'),
(2, 'Blood Glucose', '2026-08-06', '95 mg/dL'),
(3, 'Cholesterol', '2026-08-07', '180 mg/dL'),
(4, 'PCR', '2026-08-07', 'Negative'),
(5, 'Hemoglobin', '2026-08-08', '13.2 g/dL');
SELECT * FROM Donor;
SELECT Full_Name, Gender, Phone
FROM Donor;
SELECT Full_Name, Gender, Phone
FROM Donor
WHERE Gender = 'Female';
SELECT
    Donor.Full_Name,
    BloodGroup.Blood_Group
FROM Donor
JOIN BloodGroup
    ON Donor.BloodGroup_ID = BloodGroup.BloodGroup_ID;
    SELECT
    Sample.Sample_ID,
    Donor.Full_Name,
    SampleType.Sample_Type,
    Doctor.Doctor_Name,
    Sample.Collection_Date,
    SampleStatus.Status_Name
FROM Sample
JOIN Donor
    ON Sample.Donor_ID = Donor.Donor_ID
JOIN SampleType
    ON Sample.SampleType_ID = SampleType.SampleType_ID
JOIN Doctor
    ON Sample.Doctor_ID = Doctor.Doctor_ID
JOIN SampleStatus
    ON Sample.Status_ID = SampleStatus.Status_ID;
    SELECT
    Sample.Sample_ID,
    Donor.Full_Name,
    SampleType.Sample_Type,
    Doctor.Doctor_Name,
    Sample.Collection_Date,
    SampleStatus.Status_Name
FROM Sample
JOIN Donor
    ON Sample.Donor_ID = Donor.Donor_ID
JOIN SampleType
    ON Sample.SampleType_ID = SampleType.SampleType_ID
JOIN Doctor
    ON Sample.Doctor_ID = Doctor.Doctor_ID
JOIN SampleStatus
    ON Sample.Status_ID = SampleStatus.Status_ID
WHERE SampleStatus.Status_Name = 'Fresh';
SELECT
    Sample.Sample_ID,
    Donor.Full_Name,
    SampleType.Sample_Type,
    Sample.Collection_Date,
    SampleStatus.Status_Name
FROM Sample
JOIN Donor
    ON Sample.Donor_ID = Donor.Donor_ID
JOIN SampleType
    ON Sample.SampleType_ID = SampleType.SampleType_ID
JOIN SampleStatus
    ON Sample.Status_ID = SampleStatus.Status_ID
ORDER BY Sample.Collection_Date DESC;
UPDATE Sample
SET Status_ID = 2
WHERE Sample_ID = 1;
SELECT
    Sample.Sample_ID,
    Donor.Full_Name,
    SampleStatus.Status_Name
FROM Sample
JOIN Donor
    ON Sample.Donor_ID = Donor.Donor_ID
JOIN SampleStatus
    ON Sample.Status_ID = SampleStatus.Status_ID
WHERE Sample.Sample_ID = 1;
INSERT INTO LaboratoryTest
(Sample_ID, Test_Name, Test_Date, Result)
VALUES
(1, 'Temporary Test', '2026-08-09', 'Test Record');
DELETE FROM LaboratoryTest
WHERE Test_Name = 'Temporary Test';
CREATE OR REPLACE VIEW SampleDetails AS
SELECT
    Sample.Sample_ID,
    Donor.Full_Name,
    SampleType.Sample_Type,
    Doctor.Doctor_Name,
    Sample.Collection_Date,
    SampleStatus.Status_Name
FROM Sample
JOIN Donor
    ON Sample.Donor_ID = Donor.Donor_ID
JOIN SampleType
    ON Sample.SampleType_ID = SampleType.SampleType_ID
JOIN Doctor
    ON Sample.Doctor_ID = Doctor.Doctor_ID
JOIN SampleStatus
    ON Sample.Status_ID = SampleStatus.Status_ID;
    SELECT * FROM SampleDetails;
    CREATE TABLE IF NOT EXISTS SampleStatusLog (
    Log_ID INT PRIMARY KEY AUTO_INCREMENT,
    Sample_ID INT NOT NULL,
    Old_Status_ID INT,
    New_Status_ID INT,
    Changed_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER $$

CREATE TRIGGER AfterSampleStatusUpdate
AFTER UPDATE ON Sample
FOR EACH ROW
BEGIN
    IF OLD.Status_ID <> NEW.Status_ID THEN
        INSERT INTO SampleStatusLog
        (Sample_ID, Old_Status_ID, New_Status_ID)
        VALUES
        (NEW.Sample_ID, OLD.Status_ID, NEW.Status_ID);
    END IF;
END$$

DROP TRIGGER IF EXISTS
 AfterSampleStatusUpdate;
 SHOW TRIGGERS;
 DELIMITER //

DELIMITER //

CREATE TRIGGER AfterSampleStatusUpdate
AFTER UPDATE ON Sample
FOR EACH ROW
BEGIN
    IF OLD.Status_ID <> NEW.Status_ID THEN
        INSERT INTO SampleStatusLog
        (Sample_ID, Old_Status_ID, New_Status_ID)
        VALUES
        (NEW.Sample_ID, OLD.Status_ID, NEW.Status_ID);
    END IF;
END //

DELIMITER ;
SHOW TRIGGERS; 
select* from sample; 
UPDATE Sample
SET Status_ID = 2
WHERE Sample_ID = 1;
SELECT * FROM SampleStatusLog;