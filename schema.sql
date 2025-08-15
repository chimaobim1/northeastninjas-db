-- NorthEastNinjas Schema (Oracle 11g/12c/19c)
-- Cleaned and portfolio-ready. All identifiers are CamelCase; tables are singular.
-- Drop existing objects (idempotent-ish; ignore errors if objects don't exist)
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Invoice CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Payment CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE SecurityArrangement CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Availability CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Assignment CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE MasterCalendar CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Site CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Client CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Employee CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN NULL;
END;
/

-- EMPLOYEE
CREATE TABLE Employee (
  EmployeeID   VARCHAR2(3)   CONSTRAINT PK_Employee PRIMARY KEY,
  EmployeeName VARCHAR2(30)  CONSTRAINT NN_Employee_Name NOT NULL,
  PhoneNo      VARCHAR2(15),
  Street       VARCHAR2(30),
  City         VARCHAR2(20),
  County       VARCHAR2(15),
  PostCode     VARCHAR2(7),
  Email        VARCHAR2(60),
  Position     VARCHAR2(30),
  ManagerID    VARCHAR2(3),
  IsManager    CHAR(1) DEFAULT 'N' CHECK (IsManager IN ('Y','N')),
  CONSTRAINT FK_Employee_Manager
    FOREIGN KEY (ManagerID) REFERENCES Employee(EmployeeID)
);

-- CLIENT
CREATE TABLE Client (
  ClientID   VARCHAR2(3)  CONSTRAINT PK_Client PRIMARY KEY,
  ClientName VARCHAR2(40) CONSTRAINT NN_Client_Name NOT NULL,
  Phone      VARCHAR2(20),
  Email      VARCHAR2(60)
);

-- SITE
CREATE TABLE Site (
  SiteID    VARCHAR2(6)  CONSTRAINT PK_Site PRIMARY KEY,
  SiteName  VARCHAR2(20) CONSTRAINT NN_Site_Name NOT NULL,
  Location  VARCHAR2(30) CONSTRAINT NN_Site_Location NOT NULL,
  ClientID  VARCHAR2(3)  CONSTRAINT NN_Site_Client NOT NULL,
  ManagerID VARCHAR2(3)  CONSTRAINT NN_Site_Manager NOT NULL,
  CONSTRAINT FK_Site_Client   FOREIGN KEY (ClientID)  REFERENCES Client(ClientID),
  CONSTRAINT FK_Site_Manager  FOREIGN KEY (ManagerID) REFERENCES Employee(EmployeeID)
);

-- MASTERCALENDAR
CREATE TABLE MasterCalendar (
  MasterCalendarID VARCHAR2(6) CONSTRAINT PK_MasterCalendar PRIMARY KEY,
  StartDate        DATE        CONSTRAINT NN_MC_Start NOT NULL,
  EndDate          DATE        CONSTRAINT NN_MC_End   NOT NULL,
  SiteID           VARCHAR2(6) CONSTRAINT NN_MC_Site  NOT NULL,
  ManagerID        VARCHAR2(3) CONSTRAINT NN_MC_Mgr   NOT NULL,
  CONSTRAINT FK_MC_Site   FOREIGN KEY (SiteID)   REFERENCES Site(SiteID),
  CONSTRAINT FK_MC_Mgr    FOREIGN KEY (ManagerID)REFERENCES Employee(EmployeeID),
  CONSTRAINT CK_MC_DateRange CHECK (StartDate < EndDate)
);

-- ASSIGNMENT
CREATE TABLE Assignment (
  AssignmentID     VARCHAR2(6) CONSTRAINT PK_Assignment PRIMARY KEY,
  TypeOfSecurity   VARCHAR2(12) CONSTRAINT CK_Assignment_Type CHECK (TypeOfSecurity IN ('BUSINESS','INDIVIDUAL')),
  MasterCalendarID VARCHAR2(6),
  SiteID           VARCHAR2(6),
  EmployeeID       VARCHAR2(3),
  CONSTRAINT FK_Assignment_MC  FOREIGN KEY (MasterCalendarID) REFERENCES MasterCalendar(MasterCalendarID),
  CONSTRAINT FK_Assignment_Site FOREIGN KEY (SiteID) REFERENCES Site(SiteID),
  CONSTRAINT FK_Assignment_Emp  FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- AVAILABILITY
CREATE TABLE Availability (
  AvailabilityID VARCHAR2(6) CONSTRAINT PK_Availability PRIMARY KEY,
  Month          NUMBER(2)   CONSTRAINT NN_Avail_Month NOT NULL,
  Year           NUMBER(4)   CONSTRAINT NN_Avail_Year  NOT NULL,
  WeekdayHours   NUMBER(4,2) CONSTRAINT NN_Avail_Weekday NOT NULL,
  WeekendHours   NUMBER(4,2) CONSTRAINT NN_Avail_Weekend NOT NULL,
  EmployeeID     VARCHAR2(3) CONSTRAINT NN_Avail_Emp NOT NULL,
  CONSTRAINT FK_Availability_Employee FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
  CONSTRAINT CK_Avail_Month CHECK (Month BETWEEN 1 AND 12),
  CONSTRAINT CK_Avail_Hours CHECK (WeekdayHours >= 0 AND WeekendHours >= 0)
);

-- SECURITYARRANGEMENT
CREATE TABLE SecurityArrangement (
  SecurityArrangementID VARCHAR2(6) CONSTRAINT PK_SA PRIMARY KEY,
  StartDate      DATE        CONSTRAINT NN_SA_Start NOT NULL,
  EndDate        DATE        CONSTRAINT NN_SA_End   NOT NULL,
  TotalHours     NUMBER(6,2) CONSTRAINT NN_SA_Total NOT NULL,
  RatePerHour    NUMBER(6,2) CONSTRAINT NN_SA_Rate  NOT NULL,
  SiteID         VARCHAR2(6) CONSTRAINT NN_SA_Site  NOT NULL,
  EmployeeID     VARCHAR2(3) CONSTRAINT NN_SA_Emp   NOT NULL,
  MasterCalendarID VARCHAR2(6) CONSTRAINT NN_SA_MC  NOT NULL,
  CONSTRAINT FK_SA_Site  FOREIGN KEY (SiteID) REFERENCES Site(SiteID),
  CONSTRAINT FK_SA_Emp   FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
  CONSTRAINT FK_SA_MC    FOREIGN KEY (MasterCalendarID) REFERENCES MasterCalendar(MasterCalendarID),
  CONSTRAINT CK_SA_DateRange CHECK (StartDate <= EndDate)
);

-- PAYMENT
CREATE TABLE Payment (
  PaymentID    VARCHAR2(6) CONSTRAINT PK_Payment PRIMARY KEY,
  AmountPaid   NUMBER(10,2) CONSTRAINT NN_Pay_Paid NOT NULL,
  Balance      NUMBER(10,2) CONSTRAINT NN_Pay_Bal  NOT NULL,
  PaymentDate  DATE         CONSTRAINT NN_Pay_Date NOT NULL,
  PaymentMethod VARCHAR2(12) CONSTRAINT CK_Pay_Method CHECK (PaymentMethod IN ('CASH','TRANSFER','CARD','CHEQUE')),
  Contingency  NUMBER(10,2) DEFAULT 0,
  Tax          NUMBER(10,2) DEFAULT 0,
  ClientID     VARCHAR2(3) CONSTRAINT NN_Pay_Client NOT NULL,
  CONSTRAINT FK_Payment_Client FOREIGN KEY (ClientID) REFERENCES Client(ClientID)
);

-- INVOICE
CREATE TABLE Invoice (
  InvoiceID   VARCHAR2(10) CONSTRAINT PK_Invoice PRIMARY KEY,
  TotalAmount NUMBER(10,2) CONSTRAINT NN_Inv_Total NOT NULL,
  Balance     NUMBER(10,2) CONSTRAINT NN_Inv_Bal   NOT NULL,
  PaymentID   VARCHAR2(6),
  ClientID    VARCHAR2(3) CONSTRAINT NN_Inv_Client NOT NULL,
  SiteID      VARCHAR2(6) CONSTRAINT NN_Inv_Site   NOT NULL,
  CONSTRAINT FK_Invoice_Client  FOREIGN KEY (ClientID) REFERENCES Client(ClientID),
  CONSTRAINT FK_Invoice_Site    FOREIGN KEY (SiteID)   REFERENCES Site(SiteID),
  CONSTRAINT FK_Invoice_Payment FOREIGN KEY (PaymentID) REFERENCES Payment(PaymentID)
);

-- Helpful indexes (optional; Oracle auto-indexes PKs)
CREATE INDEX IX_Site_Client   ON Site(ClientID);
CREATE INDEX IX_Site_Manager  ON Site(ManagerID);
CREATE INDEX IX_SA_Site       ON SecurityArrangement(SiteID);
CREATE INDEX IX_SA_Employee   ON SecurityArrangement(EmployeeID);
CREATE INDEX IX_Payment_Client ON Payment(ClientID);