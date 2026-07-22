Create database Airline_Reservation_SystemDB ;

use Airline_Reservation_SystemDB

-- Table : waxa kujira ama uu kaydinaya xogta dadka safraya ama racaya diyaradda!
Create Table Passengers (
PassengerID INT PRIMARY KEY IDENTITY(1,1), 
Full_ame varchar(50), 
Passport_Number int , 
Email varchar(50), 
Phone varchar(50)
)

-- Table : waxa ku jira Waa jadwalka duulimaadyada diyaaradaha!
Create table Flights (
FlightID INT PRIMARY KEY IDENTITY(1,1), 
Flight_Number varchar(50),
Departure_Airport  varchar(50), 
Arrival_Airport varchar (50), 
Depart_Ture_Time DateTime , 
price  Decimal (12,2)
);

-- Talbe  Waxa Ku jira Mashiinada Diyaarada ee Yaaalah garoonka! 
Create table Air_Carafts (
AircraftID INT PRIMARY KEY IDENTITY(1,1), 
Aircraft_Model varchar(50), 
Total_Seat  varchar(50),
)

delete Table 


-- Table : halkna waa meesha tigidada lgu goosto 
Create table Bookings (
BookingID INT PRIMARY KEY IDENTITY(1,1), 
PassengerID INT , 
FlightID INT ,
BookingDate date Default getdate(), 
Seat_Number varchar(50), 
Status varchar(50),
Foreign key (PassengerID) REFERENCES Passengers(PassengerID), 
Foreign key (FlightID) REFERENCES Flights(FlightID)
);

insert into Passengers ( Full_ame, Passport_Number, Phone, Email)
Values ('Mohamed Abdullahi Yuusuf', 'P48372615', '0905909447', 'mohamed@gmail.com'),
       ('Yacquub Mohamed Cumar', 'P91754028', '0907724534', 'yacquub@gmail.com'),
       ('Xusni Cali Ahmed', 'P26489173', '0905212345', 'xusni@gmail.com');

insert into Flights (Flight_Number, Departure_Airport, Arrival_Airport,Depart_Ture_Time, price )
values 
('QA-721', 'Mogadishu (MGQ)', 'Garowe (GGR)', '2026-07-05 08:30:00', 150.00),
('ET-302', 'Addis Ababa (ADD)', 'Mogadishu (MGQ)', '2026-07-05 11:15:00', 320.50),
('TK-647', 'Istanbul (IST)', 'Mogadishu (MGQ)', '2026-07-06 02:00:00', 850.00),


select  P.Full_ame ,  B.BookingDate, B.Seat_Number from Passengers P
inner join Bookings B ON P.PassengerID = P.BookingID;

select * from Flights;

select Format(Sum(price), 'N0') as Total_Price, 
       avg(price) as Average_Price,  
       max(price) as Maximum_Price, 
       min(price) as Minimum_Price 
from Flights;

--2050.50 = Before 
--2,051 = After 

select * from Air_Carafts;