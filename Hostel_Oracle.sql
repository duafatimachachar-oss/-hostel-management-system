-- UNIVERSITY HOSTEL MANAGEMENT SYSTEM
-- Oracle SQL*Plus Compatible Code
-- Copy this entire file and paste in SQL*Plus

-- ============================================
-- STEP 1: SEQUENCES (Auto Increment ke liye)
-- ============================================

CREATE SEQUENCE seq_student START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_warden START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_room START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_allocation START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_fee START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_complaint START WITH 1 INCREMENT BY 1;

-- ============================================
-- STEP 2: TABLES
-- ============================================

CREATE TABLE Student (
    Student_ID NUMBER PRIMARY KEY,
    Roll_No VARCHAR2(20) NOT NULL UNIQUE,
    Name VARCHAR2(100) NOT NULL,
    Email VARCHAR2(100) NOT NULL UNIQUE,
    Phone VARCHAR2(15),
    Gender VARCHAR2(10) CHECK (Gender IN ('Male', 'Female', 'Other')) NOT NULL,
    Department VARCHAR2(50) NOT NULL,
    Year NUMBER NOT NULL CHECK (Year BETWEEN 1 AND 5),
    Address VARCHAR2(500)
);

CREATE TABLE Warden (
    Warden_ID NUMBER PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Email VARCHAR2(100) NOT NULL UNIQUE,
    Phone VARCHAR2(15),
    Block_Assigned VARCHAR2(20) NOT NULL
);

CREATE TABLE Room (
    Room_ID NUMBER PRIMARY KEY,
    Room_No VARCHAR2(10) NOT NULL,
    Block VARCHAR2(20) NOT NULL,
    Floor NUMBER NOT NULL,
    Capacity NUMBER DEFAULT 2 NOT NULL CHECK (Capacity BETWEEN 1 AND 4),
    Room_Type VARCHAR2(10) DEFAULT 'Non-AC' CHECK (Room_Type IN ('AC', 'Non-AC')),
    Status VARCHAR2(20) DEFAULT 'Available' CHECK (Status IN ('Available', 'Occupied', 'Maintenance')),
    Warden_ID NUMBER,
    FOREIGN KEY (Warden_ID) REFERENCES Warden(Warden_ID),
    UNIQUE (Room_No, Block)
);

CREATE TABLE Allocation (
    Allocation_ID NUMBER PRIMARY KEY,
    Student_ID NUMBER NOT NULL,
    Room_ID NUMBER NOT NULL,
    Allocation_Date DATE DEFAULT SYSDATE,
    Vacate_Date DATE,
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Room_ID) REFERENCES Room(Room_ID)
);

CREATE TABLE Fee_Record (
    Fee_ID NUMBER PRIMARY KEY,
    Student_ID NUMBER NOT NULL,
    Amount NUMBER(10,2) NOT NULL CHECK (Amount > 0),
    Semester VARCHAR2(20) NOT NULL,
    Due_Date DATE NOT NULL,
    Paid_Date DATE,
    Status VARCHAR2(10) DEFAULT 'Pending' CHECK (Status IN ('Paid', 'Pending', 'Overdue')),
    Payment_Mode VARCHAR2(20) CHECK (Payment_Mode IN ('Cash', 'UPI', 'Card', 'Bank Transfer')),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID)
);

CREATE TABLE Complaint (
    Complaint_ID NUMBER PRIMARY KEY,
    Student_ID NUMBER NOT NULL,
    Warden_ID NUMBER,
    Date_Filed TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Category VARCHAR2(20) CHECK (Category IN ('Electrical', 'Plumbing', 'Furniture', 'Security', 'Cleaning', 'Other')) NOT NULL,
    Description VARCHAR2(1000) NOT NULL,
    Status VARCHAR2(15) DEFAULT 'Open' CHECK (Status IN ('Open', 'In-Progress', 'Resolved', 'Closed')),
    Resolution_Date DATE,
    Feedback VARCHAR2(500),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Warden_ID) REFERENCES Warden(Warden_ID)
);

-- ============================================
-- STEP 3: TRIGGERS (Auto Increment ke liye)
-- ============================================

CREATE OR REPLACE TRIGGER trg_student
BEFORE INSERT ON Student
FOR EACH ROW
BEGIN
    SELECT seq_student.NEXTVAL INTO :NEW.Student_ID FROM DUAL;
END;
/

CREATE OR REPLACE TRIGGER trg_warden
BEFORE INSERT ON Warden
FOR EACH ROW
BEGIN
    SELECT seq_warden.NEXTVAL INTO :NEW.Warden_ID FROM DUAL;
END;
/

CREATE OR REPLACE TRIGGER trg_room
BEFORE INSERT ON Room
FOR EACH ROW
BEGIN
    SELECT seq_room.NEXTVAL INTO :NEW.Room_ID FROM DUAL;
END;
/

CREATE OR REPLACE TRIGGER trg_allocation
BEFORE INSERT ON Allocation
FOR EACH ROW
BEGIN
    SELECT seq_allocation.NEXTVAL INTO :NEW.Allocation_ID FROM DUAL;
END;
/

CREATE OR REPLACE TRIGGER trg_fee
BEFORE INSERT ON Fee_Record
FOR EACH ROW
BEGIN
    SELECT seq_fee.NEXTVAL INTO :NEW.Fee_ID FROM DUAL;
END;
/

CREATE OR REPLACE TRIGGER trg_complaint
BEFORE INSERT ON Complaint
FOR EACH ROW
BEGIN
    SELECT seq_complaint.NEXTVAL INTO :NEW.Complaint_ID FROM DUAL;
END;
/

-- ============================================
-- STEP 4: SAMPLE DATA
-- ============================================

INSERT INTO Student (Roll_No, Name, Email, Phone, Gender, Department, Year, Address) VALUES ('CS2024001', 'Rahul Sharma', 'rahul.s@university.edu', '9876543210', 'Male', 'Computer Science', 2, 'Delhi');
INSERT INTO Student (Roll_No, Name, Email, Phone, Gender, Department, Year, Address) VALUES ('EC2024002', 'Priya Patel', 'priya.p@university.edu', '9876543211', 'Female', 'Electronics', 3, 'Mumbai');
INSERT INTO Student (Roll_No, Name, Email, Phone, Gender, Department, Year, Address) VALUES ('ME2024003', 'Amit Kumar', 'amit.k@university.edu', '9876543212', 'Male', 'Mechanical', 1, 'Bangalore');
INSERT INTO Student (Roll_No, Name, Email, Phone, Gender, Department, Year, Address) VALUES ('CS2024004', 'Sneha Gupta', 'sneha.g@university.edu', '9876543213', 'Female', 'Computer Science', 2, 'Chennai');
INSERT INTO Student (Roll_No, Name, Email, Phone, Gender, Department, Year, Address) VALUES ('CV2024005', 'Vikram Singh', 'vikram.s@university.edu', '9876543214', 'Male', 'Civil', 4, 'Hyderabad');

INSERT INTO Warden (Name, Email, Phone, Block_Assigned) VALUES ('Dr. Rajesh Verma', 'rajesh.v@university.edu', '9876543220', 'Block A');
INSERT INTO Warden (Name, Email, Phone, Block_Assigned) VALUES ('Prof. Sunita Rao', 'sunita.r@university.edu', '9876543221', 'Block B');
INSERT INTO Warden (Name, Email, Phone, Block_Assigned) VALUES ('Dr. Mohan Das', 'mohan.d@university.edu', '9876543222', 'Block C');

INSERT INTO Room (Room_No, Block, Floor, Capacity, Room_Type, Status, Warden_ID) VALUES ('101', 'Block A', 1, 2, 'Non-AC', 'Occupied', 1);
INSERT INTO Room (Room_No, Block, Floor, Capacity, Room_Type, Status, Warden_ID) VALUES ('102', 'Block A', 1, 2, 'Non-AC', 'Occupied', 1);
INSERT INTO Room (Room_No, Block, Floor, Capacity, Room_Type, Status, Warden_ID) VALUES ('103', 'Block A', 1, 3, 'AC', 'Occupied', 1);
INSERT INTO Room (Room_No, Block, Floor, Capacity, Room_Type, Status, Warden_ID) VALUES ('201', 'Block A', 2, 2, 'Non-AC', 'Available', 1);
INSERT INTO Room (Room_No, Block, Floor, Capacity, Room_Type, Status, Warden_ID) VALUES ('101', 'Block B', 1, 2, 'Non-AC', 'Occupied', 2);
INSERT INTO Room (Room_No, Block, Floor, Capacity, Room_Type, Status, Warden_ID) VALUES ('102', 'Block B', 1, 2, 'Non-AC', 'Occupied', 2);
INSERT INTO Room (Room_No, Block, Floor, Capacity, Room_Type, Status, Warden_ID) VALUES ('101', 'Block C', 1, 4, 'Non-AC', 'Occupied', 3);

INSERT INTO Allocation (Student_ID, Room_ID, Allocation_Date) VALUES (1, 1, TO_DATE('2024-07-15', 'YYYY-MM-DD'));
INSERT INTO Allocation (Student_ID, Room_ID, Allocation_Date) VALUES (2, 5, TO_DATE('2024-07-15', 'YYYY-MM-DD'));
INSERT INTO Allocation (Student_ID, Room_ID, Allocation_Date) VALUES (3, 7, TO_DATE('2024-07-16', 'YYYY-MM-DD'));
INSERT INTO Allocation (Student_ID, Room_ID, Allocation_Date) VALUES (4, 2, TO_DATE('2024-07-16', 'YYYY-MM-DD'));
INSERT INTO Allocation (Student_ID, Room_ID, Allocation_Date) VALUES (5, 3, TO_DATE('2024-07-17', 'YYYY-MM-DD'));

INSERT INTO Fee_Record (Student_ID, Amount, Semester, Due_Date, Paid_Date, Status, Payment_Mode) VALUES (1, 25000.00, 'Semester 3', TO_DATE('2024-08-15', 'YYYY-MM-DD'), TO_DATE('2024-08-10', 'YYYY-MM-DD'), 'Paid', 'UPI');
INSERT INTO Fee_Record (Student_ID, Amount, Semester, Due_Date, Paid_Date, Status, Payment_Mode) VALUES (2, 25000.00, 'Semester 5', TO_DATE('2024-08-15', 'YYYY-MM-DD'), TO_DATE('2024-08-12', 'YYYY-MM-DD'), 'Paid', 'Bank Transfer');
INSERT INTO Fee_Record (Student_ID, Amount, Semester, Due_Date, Paid_Date, Status, Payment_Mode) VALUES (3, 25000.00, 'Semester 1', TO_DATE('2024-08-15', 'YYYY-MM-DD'), NULL, 'Pending', NULL);
INSERT INTO Fee_Record (Student_ID, Amount, Semester, Due_Date, Paid_Date, Status, Payment_Mode) VALUES (4, 35000.00, 'Semester 3', TO_DATE('2024-08-15', 'YYYY-MM-DD'), TO_DATE('2024-08-14', 'YYYY-MM-DD'), 'Paid', 'Card');
INSERT INTO Fee_Record (Student_ID, Amount, Semester, Due_Date, Paid_Date, Status, Payment_Mode) VALUES (5, 25000.00, 'Semester 7', TO_DATE('2024-08-15', 'YYYY-MM-DD'), TO_DATE('2024-07-20', 'YYYY-MM-DD'), 'Paid', 'Cash');

INSERT INTO Complaint (Student_ID, Warden_ID, Category, Description, Status, Resolution_Date, Feedback) VALUES (1, 1, 'Electrical', 'Fan not working', 'Resolved', TO_DATE('2024-08-20', 'YYYY-MM-DD'), 'Fixed quickly');
INSERT INTO Complaint (Student_ID, Warden_ID, Category, Description, Status, Resolution_Date, Feedback) VALUES (2, 2, 'Plumbing', 'Water leakage', 'In-Progress', NULL, NULL);
INSERT INTO Complaint (Student_ID, Warden_ID, Category, Description, Status, Resolution_Date, Feedback) VALUES (3, 3, 'Furniture', 'Bed broken', 'Open', NULL, NULL);
INSERT INTO Complaint (Student_ID, Warden_ID, Category, Description, Status, Resolution_Date, Feedback) VALUES (4, 1, 'Security', 'Door lock loose', 'Resolved', TO_DATE('2024-08-18', 'YYYY-MM-DD'), 'Good service');

COMMIT;

-- ============================================
-- STEP 5: CHECK QUERIES
-- ============================================

SELECT s.Name, s.Roll_No, r.Room_No, r.Block FROM Student s JOIN Allocation a ON s.Student_ID = a.Student_ID JOIN Room r ON a.Room_ID = r.Room_ID;

SELECT s.Name, f.Amount, f.Due_Date FROM Student s JOIN Fee_Record f ON s.Student_ID = f.Student_ID WHERE f.Status = 'Pending';

SELECT c.Complaint_ID, s.Name AS Student, w.Name AS Warden, c.Category, c.Status FROM Complaint c JOIN Student s ON c.Student_ID = s.Student_ID LEFT JOIN Warden w ON c.Warden_ID = w.Warden_ID;
