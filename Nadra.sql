drop database if exists  NADRA;
create database NADRA;
use NADRA;

-- Creating Tables

create table citizen( Citizen_id varchar(10) primary key,name varchar (50), Dob date, Gender char (1),Email varchar (50),
  Phone_number VARCHAR(11), address varchar (100));
 
create table Id_card_type ( card_type_id varchar(13) primary key , card_type_name varchar (50));
 
create table Identity_Card( card_type_id varchar(13), Citizen_id varchar(10), card_id varchar(10) primary key, Issue_date date, Expiry_date date, 
    FOREIGN KEY (Citizen_id) REFERENCES citizen(Citizen_id), FOREIGN KEY (Card_type_id) REFERENCES Id_card_type(Card_type_id));
    
create table vote_registration ( vote_id varchar(10) primary key ,Constituency varchar (100),
    vote_number varchar (10), Registration_date date);
    
create table vote( Citizen_id varchar(10), vote_id varchar(10), FOREIGN KEY(Citizen_id) references citizen(Citizen_id), FOREIGN KEY(vote_id) references vote_registration(vote_id));
    
create table education_record ( Citizen_id varchar(10), Degree varchar (20),Institution varchar (100), CompletionYear int(4),
    FOREIGN KEY (Citizen_id) REFERENCES Citizen(Citizen_id));

create table Marriage_record( Citizen_id varchar(10), Marriage_id varchar(10), spouse_name varchar (20), spouse_card_id varchar (13), spouse_age int,
    Marriage_date date ,    FOREIGN KEY (Citizen_ID) REFERENCES Citizen(Citizen_ID));

create table Biometric_data( Citizen_id varchar(10), finger_print_data blob, IrisScanData blob,
    face_recognition_data blob, FOREIGN KEY (Citizen_id) REFERENCES Citizen(Citizen_ID));
    

-- Inserting data

INSERT INTO citizen (Citizen_id, name, Dob, Gender, Email, Phone_number, address) VALUES
('CIT001', 'Ali Khan', '1990-05-15', 'M', 'alikhan92@gmail.com', '03001234567', '123 Main Street, Lahore'),
('CIT002', 'Sana Ahmed', '1985-09-23', 'F', 'sana_ahmed85@yahoo.com', '03331234567', '456 Park Avenue, Karachi'),
('CIT003', 'Muhammad Khan', '1978-07-10', 'M', 'm.khan78@outlook.com', '03221234567', '789 River Road, Islamabad'),
('CIT004', 'Fatima Zahra', '1995-12-30', 'F', 'fatima_zahra95@gmail.com', '03451234567', '101 Green Lane, Peshawar'),
('CIT005', 'Ahmed Hassan', '1982-03-08', 'M', 'ahmed_hassan82@yahoo.com', '03151234567', '555 Hilltop Drive, Quetta'),
('CIT006', 'Aisha Khan', '1993-11-20', 'F', 'aisha.khan93@outlook.com', '03061234567', '888 Ocean Street, Lahore'),
('CIT007', 'Usman Ali', '1989-06-17', 'M', 'usman_ali89@gmail.com', '03361234567', '222 Sunset Boulevard, Karachi'),
('CIT008', 'Zainab Malik', '1980-02-14', 'F', 'zainab.malik80@yahoo.com', '03461234567', '777 Lakeview Drive, Islamabad'),
('CIT009', 'Hassan Khan', '1975-10-05', 'M', 'hassan.khan75@outlook.com', '03161234567', '333 Mountain Road, Peshawar'),
('CIT010', 'Saima Batool', '1991-08-12', 'F', 'saima.batool91@gmail.com', '03261234567', '999 Valley Avenue, Quetta'),
('CIT011', 'Bilal Ahmed', '1987-04-25', 'M', 'bilal_ahmed87@yahoo.com', '03071234567', '444 Forest Lane, Lahore'),
('CIT012', 'Nadia Khan', '1983-01-18', 'F', 'nadia.khan83@outlook.com', '03371234567', '666 Parkside Road, Karachi'),
('CIT013', 'Aamir Khan', '1977-11-02', 'M', 'aamir.khan77@gmail.com', '03471234567', '111 Riverfront Avenue, Islamabad'),
('CIT014', 'Sadia Malik', '1994-07-07', 'F', 'sadia.malik94@yahoo.com', '03171234567', '222 Maple Street, Peshawar'),
('CIT015', 'Nadeem Shah', '1981-05-14', 'M', 'nadeem.shah81@outlook.com', '03271234567', '333 Elm Road, Quetta'),
('CIT016', 'Farah Naz', '1990-09-03', 'F', 'farah_naz90@gmail.com', '03081234567', '888 Pine Avenue, Lahore'),
('CIT017', 'Khalid Mahmood', '1986-03-20', 'M', 'khalid.mahmood86@yahoo.com', '03381234567', '444 Cedar Lane, Karachi'),
('CIT018', 'Saba Ahmed', '1979-12-10', 'F', 'saba_ahmed79@outlook.com', '03481234567', '555 Oak Street, Islamabad'),
('CIT019', 'Imran Khan', '1974-08-22', 'M', 'imran.khan74@gmail.com', '03181234567', '666 Birch Avenue, Peshawar'),
('CIT020', 'Rabia Khan', '1992-06-05', 'F', 'rabia.khan92@yahoo.com', '03281234567', '777 Willow Road, Quetta');

INSERT INTO Id_card_type (card_type_id, card_type_name) VALUES
('CID001', 'National Identity Card'),
('CID002', 'Driving License');

INSERT INTO Identity_Card (card_type_id, Citizen_id, card_id, Issue_date, Expiry_date) VALUES
('CID001', 'CIT011', 'NIC009', '2014-04-25', '2029-04-25'),
('CID001', 'CIT012', 'NIC010', '2006-01-18', '2021-01-18'),
('CID001', 'CIT013', 'NIC011', '2004-11-02', '2019-11-02'),
('CID001', 'CIT014', 'NIC012', '2017-07-07', '2032-07-07'),
('CID001', 'CIT015', 'NIC013', '2018-05-14', '2033-05-14'),
('CID001', 'CIT016', 'NIC014', '2019-09-03', '2034-09-03'),
('CID001', 'CIT017', 'NIC015', '2020-03-20', '2035-03-20'),
('CID001', 'CIT018', 'NIC016', '2011-12-10', '2026-12-10'),
('CID001', 'CIT019', 'NIC017', '2009-08-22', '2024-08-22'),
('CID001', 'CIT020', 'NIC018', '2012-06-05', '2027-06-05');

INSERT INTO vote_registration (vote_id, Constituency, vote_number, Registration_date) VALUES
('VOT001', 'Karachi East', '123456', '2024-05-01'),
('VOT002', 'Lahore North', '654321', '2024-05-02'),
('VOT003', 'Islamabad Central', '987654', '2024-05-03'),
('VOT004', 'Peshawar West', '456789', '2024-05-04'),
('VOT005', 'Quetta South', '987123', '2024-05-05');

INSERT INTO vote (Citizen_id, vote_id) VALUES
('CIT001', 'VOT001'),
('CIT002', 'VOT002'),
('CIT003', 'VOT003'),
('CIT004', 'VOT004'),
('CIT005', 'VOT005');
ALTER TABLE education_record
MODIFY Degree VARCHAR(100);

INSERT INTO education_record (Citizen_id, Degree, Institution, CompletionYear) VALUES
('CIT006', 'Bachelor of Computer Science', 'FAST University Islamabad', 2013),
('CIT007', 'Master of Arts in Economics', 'Lahore School of Economics', 2011),
('CIT008', 'Bachelor of Business Administration', 'IBA Karachi', 2007),
('CIT009', 'Master of Science in Engineering', 'NUST Islamabad', 2015),
('CIT010', 'Bachelor of Commerce', 'University of Punjab', 2009),
('CIT011', 'Doctor of Philosophy in Chemistry', 'COMSATS Islamabad', 2018),
('CIT012', 'Bachelor of Arts in English Literature', 'Government College University Lahore', 2014),
('CIT013', 'Master of Laws', 'Shaheed Zulfiqar Ali Bhutto University Islamabad', 2012),
('CIT014', 'Bachelor of Dental Surgery', 'Ziauddin University Karachi', 2010),
('CIT015', 'Master of Pharmacy', 'University of Sargodha', 2016),
('CIT016', 'Bachelor of Architecture', 'NED University of Engineering and Technology Karachi', 2008),
('CIT017', 'Master of Fine Arts', 'Beaconhouse National University Lahore', 2013),
('CIT018', 'Bachelor of Science in Nursing', 'Aga Khan University Karachi', 2011),
('CIT019', 'Master of Social Work', 'University of Karachi', 2017),
('CIT020', 'Bachelor of Technology', 'Air University Islamabad', 2006);

INSERT INTO Marriage_record (Citizen_id, Marriage_id, spouse_name, spouse_card_id, spouse_age, Marriage_date) VALUES
('CIT001', 'MRG001', 'Ayesha Khan', 'NIC020', 30, '2015-08-20'),
('CIT002', 'MRG002', 'Ali Ahmed', 'NIC021', 35, '2012-06-10'),
('CIT003', 'MRG003', 'Fatima Ali', 'NIC022', 28, '2008-12-05'),
('CIT004', 'MRG004', 'Zubair Khan', 'NIC023', 32, '2020-03-15'),
('CIT005', 'MRG005', 'Sara Hassan', 'NIC024', 29, '2011-11-25');

INSERT INTO Biometric_data (Citizen_id, finger_print_data, IrisScanData, face_recognition_data) VALUES
('CIT001', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT002', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT003', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT004', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT005', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT006', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT007', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT008', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT009', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT010', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT011', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT012', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT013', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT014', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT015', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT016', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT017', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT018', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT019', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg')),
('CIT020', LOAD_FILE('D:\University\DataBase\DB phase 2\fingerprint.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\iris.jpg'), LOAD_FILE('D:\University\DataBase\DB phase 2\face.jpg'));
