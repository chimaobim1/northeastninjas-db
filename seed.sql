-- Seed data for NorthEastNinjas (fictitious; no real personal data)

-- EMPLOYEE
INSERT INTO Employee (EmployeeID, EmployeeName, PhoneNo, Street, City, County, PostCode, Email, Position, ManagerID, IsManager) VALUES
('E01','Priya Patel','+44 7700 900001','123 Main Street','Gateshead','Tyne and Wear','NE1 1AA','priya.patel@example.com','Operations Manager',NULL,'Y');
INSERT INTO Employee VALUES ('E02','Kamal Khan','+44 7700 900002','456 High Street','Gosforth','Tyne and Wear','NE2 2BB','kamal.khan@example.com','Supervisor','E01','Y');
INSERT INTO Employee VALUES ('E03','David Smith','+44 7700 900003','789 Station Road','Whitley Bay','Tyne and Wear','NE3 3CC','david.smith@example.com','Supervisor','E01','Y');
INSERT INTO Employee VALUES ('E04','Nasir Ahmed','+44 7700 900004','12 North Avenue','Gateshead','Tyne and Wear','NE4 4DD','nasir.ahmed@example.com','Officer','E02','N');
INSERT INTO Employee VALUES ('E05','Emily Johnson','+44 7700 900005','34 South Road','Gosforth','Tyne and Wear','NE5 5EE','emily.johnson@example.com','Officer','E02','N');
INSERT INTO Employee VALUES ('E06','Rajesh Singh','+44 7700 900006','56 West Street','Whitley Bay','Tyne and Wear','NE6 6FF','rajesh.singh@example.com','Officer','E03','N');
INSERT INTO Employee VALUES ('E07','Sophie Brown','+44 7700 900007','78 East Road','Gateshead','Tyne and Wear','NE7 7GG','sophie.brown@example.com','Officer','E03','N');
INSERT INTO Employee VALUES ('E08','Ali Khan','+44 7700 900008','90 North Street','Gosforth','Tyne and Wear','NE8 8HH','ali.khan@example.com','Officer','E03','N');
INSERT INTO Employee VALUES ('E09','Sarah Wilson','+44 7700 900009','2 South Avenue','Whitley Bay','Tyne and Wear','NE9 9II','sarah.wilson@example.com','Officer','E03','N');
INSERT INTO Employee VALUES ('E10','David Lee','+44 7700 900010','45 West Road','Gateshead','Tyne and Wear','NE10 0JJ','david.lee@example.com','Officer','E03','N');

-- CLIENT
INSERT INTO Client (ClientID, ClientName, Phone, Email) VALUES
('C01','Abimbola Adeyemi','+44 7700 800001','abimbola.adequate@example.com');
INSERT INTO Client VALUES ('C02','Chiamaka Nwosu','+44 7700 800002','chiamaka.nwosu@example.com');
INSERT INTO Client VALUES ('C03','Kwame Agyeman','+44 7700 800003','kwame.agyeman@example.com');
INSERT INTO Client VALUES ('C04','Fatima Ahmed','+44 7700 800004','fatima.ahmed@example.com');
INSERT INTO Client VALUES ('C05','Nkosana Dube','+44 7700 800005','nkosana.dube@example.com');
INSERT INTO Client VALUES ('C06','Kwabena Mensah','+44 7700 800006','kwabena.mensah@example.com');
INSERT INTO Client VALUES ('C07','Aisha Mohammed','+44 7700 800007','aisha.mohammed@example.com');
INSERT INTO Client VALUES ('C08','Sekou Bah','+44 7700 800008','sekou.bah@example.com');
INSERT INTO Client VALUES ('C09','Naledi Mokwena','+44 7700 800009','naledi.mokwena@example.com');
INSERT INTO Client VALUES ('C10','Tendai Moyo','+44 7700 800010','tendai.moyo@example.com');

-- SITE
INSERT INTO Site (SiteID, SiteName, Location, ClientID, ManagerID) VALUES
('S01','HYDR','Newcastle','C01','E01');
INSERT INTO Site VALUES ('S02','LITH','Sunderland','C02','E02');
INSERT INTO Site VALUES ('S03','BERY','Gateshead','C03','E03');
INSERT INTO Site VALUES ('S04','SODI','Whitley Bay','C04','E01');
INSERT INTO Site VALUES ('S05','MAGN','North Shields','C05','E02');
INSERT INTO Site VALUES ('S06','ALUM','South Shields','C06','E03');
INSERT INTO Site VALUES ('S07','SULF','Gosforth','C07','E01');
INSERT INTO Site VALUES ('S08','CHLO','Jesmond','C08','E02');
INSERT INTO Site VALUES ('S09','ARGO','Tynemouth','C09','E03');
INSERT INTO Site VALUES ('S10','POTY','Whickham','C10','E01');

-- MASTERCALENDAR
INSERT INTO MasterCalendar VALUES ('M01', DATE '2023-01-01', DATE '2023-01-31', 'S01', 'E01');
INSERT INTO MasterCalendar VALUES ('M02', DATE '2023-02-01', DATE '2023-02-28', 'S02', 'E01');
INSERT INTO MasterCalendar VALUES ('M03', DATE '2023-03-01', DATE '2023-03-31', 'S03', 'E01');
INSERT INTO MasterCalendar VALUES ('M04', DATE '2023-01-01', DATE '2023-01-31', 'S04', 'E02');
INSERT INTO MasterCalendar VALUES ('M05', DATE '2023-02-01', DATE '2023-02-28', 'S05', 'E02');
INSERT INTO MasterCalendar VALUES ('M06', DATE '2023-03-01', DATE '2023-03-31', 'S06', 'E02');
INSERT INTO MasterCalendar VALUES ('M07', DATE '2023-01-01', DATE '2023-01-31', 'S07', 'E03');
INSERT INTO MasterCalendar VALUES ('M08', DATE '2023-02-01', DATE '2023-02-28', 'S08', 'E03');
INSERT INTO MasterCalendar VALUES ('M09', DATE '2023-03-01', DATE '2023-03-31', 'S09', 'E03');
INSERT INTO MasterCalendar VALUES ('M10', DATE '2023-04-01', DATE '2023-04-30', 'S10', 'E03');

-- ASSIGNMENT
INSERT INTO Assignment VALUES ('A001','BUSINESS','M01','S01','E04');
INSERT INTO Assignment VALUES ('A002','INDIVIDUAL','M02','S02','E05');
INSERT INTO Assignment VALUES ('A003','BUSINESS','M03','S03','E06');
INSERT INTO Assignment VALUES ('A004','BUSINESS','M04','S04','E07');
INSERT INTO Assignment VALUES ('A005','INDIVIDUAL','M05','S05','E08');
INSERT INTO Assignment VALUES ('A006','BUSINESS','M06','S06','E09');
INSERT INTO Assignment VALUES ('A007','BUSINESS','M07','S07','E04');
INSERT INTO Assignment VALUES ('A008','INDIVIDUAL','M08','S08','E05');
INSERT INTO Assignment VALUES ('A009','BUSINESS','M09','S09','E06');
INSERT INTO Assignment VALUES ('A010','BUSINESS','M10','S10','E07');

-- AVAILABILITY
INSERT INTO Availability VALUES ('AV01',1,2023,40,16,'E01');
INSERT INTO Availability VALUES ('AV02',1,2023,36,12,'E02');
INSERT INTO Availability VALUES ('AV03',1,2023,32, 8,'E03');
INSERT INTO Availability VALUES ('AV04',1,2023,28, 4,'E04');
INSERT INTO Availability VALUES ('AV05',1,2023,24, 0,'E05');
INSERT INTO Availability VALUES ('AV06',1,2023,20, 0,'E06');
INSERT INTO Availability VALUES ('AV07',1,2023,16, 0,'E07');
INSERT INTO Availability VALUES ('AV08',1,2023,12, 0,'E08');
INSERT INTO Availability VALUES ('AV09',1,2023, 8, 0,'E09');
INSERT INTO Availability VALUES ('AV10',1,2023, 4, 0,'E10');

-- SECURITYARRANGEMENT
INSERT INTO SecurityArrangement VALUES ('SA01', DATE '2023-01-01', DATE '2023-01-31', 80, 25, 'S01', 'E01','M01');
INSERT INTO SecurityArrangement VALUES ('SA02', DATE '2023-02-01', DATE '2023-02-28', 60, 25, 'S02', 'E02','M02');
INSERT INTO SecurityArrangement VALUES ('SA03', DATE '2023-03-01', DATE '2023-03-31', 40, 25, 'S03', 'E03','M03');
INSERT INTO SecurityArrangement VALUES ('SA04', DATE '2023-01-01', DATE '2023-01-31', 48, 20, 'S04', 'E04','M04');
INSERT INTO SecurityArrangement VALUES ('SA05', DATE '2023-02-01', DATE '2023-02-28', 36, 20, 'S05', 'E05','M05');
INSERT INTO SecurityArrangement VALUES ('SA06', DATE '2023-03-01', DATE '2023-03-31', 24, 20, 'S06', 'E06','M06');
INSERT INTO SecurityArrangement VALUES ('SA07', DATE '2023-01-01', DATE '2023-01-31', 16, 18, 'S07', 'E07','M07');
INSERT INTO SecurityArrangement VALUES ('SA08', DATE '2023-02-01', DATE '2023-02-28', 12, 18, 'S08', 'E08','M08');
INSERT INTO SecurityArrangement VALUES ('SA09', DATE '2023-03-01', DATE '2023-03-31',  8, 18, 'S09', 'E09','M09');
INSERT INTO SecurityArrangement VALUES ('SA10', DATE '2023-04-01', DATE '2023-04-30',  4, 18, 'S10', 'E10','M10');

-- PAYMENT (2023)
INSERT INTO Payment VALUES ('P00001', 5000, 5000, DATE '2023-01-01','CASH',     0, 750,'C01');
INSERT INTO Payment VALUES ('P00002', 4000, 1000, DATE '2023-01-15','CARD',     0, 600,'C02');
INSERT INTO Payment VALUES ('P00003', 3000,    0, DATE '2023-01-31','TRANSFER', 0, 450,'C03');
INSERT INTO Payment VALUES ('P00004', 7000, 7000, DATE '2023-02-01','CARD',     0,1050,'C04');
INSERT INTO Payment VALUES ('P00005', 8000, 1000, DATE '2023-02-15','TRANSFER', 0,1200,'C05');
INSERT INTO Payment VALUES ('P00006', 6000,    0, DATE '2023-02-28','CHEQUE',   0, 900,'C06');
INSERT INTO Payment VALUES ('P00007', 2000, 2000, DATE '2023-03-01','CASH',     0, 300,'C07');
INSERT INTO Payment VALUES ('P00008', 3500, 1500, DATE '2023-03-15','CARD',     0, 525,'C08');
INSERT INTO Payment VALUES ('P00009', 4500,    0, DATE '2023-03-31','TRANSFER', 0, 675,'C09');
INSERT INTO Payment VALUES ('P00010', 6000, 6000, DATE '2023-04-01','CASH',     0, 900,'C10');

-- INVOICE
INSERT INTO Invoice (InvoiceID, TotalAmount, Balance, ClientID, SiteID, PaymentID) VALUES
('INV001',10000,5000,'C01','S01','P00001');
INSERT INTO Invoice VALUES ('INV002', 5000,4000,'P00001','C01','S02'); -- example partial linkage
UPDATE Invoice SET PaymentID = NULL WHERE InvoiceID = 'INV002';
INSERT INTO Invoice VALUES ('INV003', 3000,   0,'P00003','C03','S03');
UPDATE Invoice SET PaymentID = 'P00003' WHERE InvoiceID = 'INV003';
INSERT INTO Invoice (InvoiceID, TotalAmount, Balance, ClientID, SiteID) VALUES ('INV004',14000,7000,'C04','S04');
INSERT INTO Invoice (InvoiceID, TotalAmount, Balance, ClientID, SiteID) VALUES ('INV005', 9000,1000,'C05','S05');
INSERT INTO Invoice (InvoiceID, TotalAmount, Balance, ClientID, SiteID) VALUES ('INV006', 6000,6000,'C06','S06');
INSERT INTO Invoice (InvoiceID, TotalAmount, Balance, ClientID, SiteID) VALUES ('INV007', 4000,2000,'C07','S07');
INSERT INTO Invoice (InvoiceID, TotalAmount, Balance, ClientID, SiteID) VALUES ('INV008', 5000,1500,'C08','S08');
INSERT INTO Invoice (InvoiceID, TotalAmount, Balance, ClientID, SiteID) VALUES ('INV009', 4500,   0,'C09','S09');
INSERT INTO Invoice (InvoiceID, TotalAmount, Balance, ClientID, SiteID) VALUES ('INV010',12000,6000,'C10','S10');