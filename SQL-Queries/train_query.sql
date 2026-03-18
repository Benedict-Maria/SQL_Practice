USE mydb;
DROP TABLE IF EXISTS TRAINS;

CREATE TABLE trains (
    trainid INT PRIMARY KEY,
    trainsname VARCHAR(100) NOT NULL,
    departure DATETIME NOT NULL,
    arrival DATETIME NOT NULL,
    male INT,
    female INT
);

INSERT INTO trains (trainid, trainsname, departure, arrival, male, female)
VALUES
(101, 'Chennai Express', '2025-12-26 06:30:00', '2025-12-26 12:45:00', 480, 520),
(
102, 'Madurai Superfast', '2025-12-26 08:00:00', '2025-12-26 15:30:00', 510, 470),
(103, 'Coimbatore Intercity', '2025-12-26 07:15:00', '2025-12-26 13:40:00', 460, 540),
(104, 'Trichy Passenger', '2025-12-26 05:45:00', '2025-12-26 11:20:00', 495, 505),
(105, 'Coramandal Express', '2025-12-23 09:00:00', '2025-12-26 14:50:00', 520, 480),
(106, 'Mumbai Express', '2025-12-24 10:15:00', '2025-12-26 16:30:00', 470, 530),
(107, 'Villupuram Mail', '2025-12-26 11:00:00', '2025-12-26 17:20:00', 490, 510),
(108, 'Thanjavur Special', '2025-12-26 12:30:00', '2025-12-26 18:45:00', 505, 495),
(109, 'Kanyakumari Express', '2025-12-26 13:00:00', '2025-12-26 20:15:00', 480, 520),
(110, 'Tuticorin Passenger', '2025-12-26 14:20:00', '2025-12-26 21:00:00', 510, 490),
(111, 'Nagercoil Superfast', '2025-12-26 15:00:00', '2025-12-26 22:10:00', 465, 535),
(112, 'Dindigul Express', '2025-12-26 16:30:00', '2025-12-26 23:40:00', 500, 500),
(113, 'Karur Passenger', '2025-12-26 17:15:00', '2025-12-27 00:30:00', 470, 530),
(114, 'Tirunelveli Mail', '2025-12-26 18:00:00', '2025-12-27 01:20:00', 495, 505),
(115, 'Puducherry Express', '2025-12-26 19:00:00', '2025-12-27 02:15:00', 520, 480),
(116, 'Vellore Passenger', '2025-12-26 20:00:00', '2025-12-27 03:10:00', 485, 515),
(117, 'Cuddalore Special', '2025-12-26 21:00:00', '2025-12-27 04:20:00', 500, 490),
(118, 'Nagapattinam Express', '2025-12-26 22:00:00', '2025-12-27 05:30:00', 475, 525),
(119, 'Ariyalur Passenger', '2025-12-26 23:00:00', '2025-12-27 06:15:00', 510, 490),
(120, 'Sivakasi Superfast', '2025-12-27 00:30:00', '2025-12-27 07:45:00', 495, 505),
(121, 'Theni Express', '2025-12-27 02:00:00', '2025-12-27 09:20:00', 480, 510),
(122, 'Rameswaram Mail', '2025-12-27 03:30:00', '2025-12-27 10:50:00', 490, 500),
(123, 'Manamadurai Passenger', '2025-12-27 05:00:00', '2025-12-27 12:15:00', 470, 530);

select * from trains;

#DATE AND TIME FUNCTIONS 
select trainid , trainsname , date(departure),date(arrival) from trains;
select trainsname, date(departure) , day(departure) , month(departure) , year(departure) from trains;
select * from trains where day(departure) > 23;

#DATEDIFF FUNCTION --> how many days difference
#TIMEDIFF FUNCTION
select trainid , trainsname, departure ,arrival, 
	datediff(arrival,departure) as date_difference,
    timediff(arrival,departure) as time_difference from trains; # always recent date - old date --> otherwise negative

#assume all trains will late by 2 hrs
select trainid, trainsname , departure, arrival, addtime(arrival,'2:0') as delay_time from trains;
#adding 2 seconds
select trainid, trainsname , departure, arrival, addtime(arrival,'2') as delay_time from trains;
select trainid, trainsname , departure, arrival, addtime(arrival,'88:00') as delay_time from trains;

#interval--->another way to add hours --> constant format--> works everywhere
select trainid , trainsname, departure, arrival,
     arrival+interval '2' hour from trains;
select trainid , trainsname, departure, arrival,
     arrival-interval '4' day from trains;

select trainid,departure, hour(departure), minute(departure),
     second(departure) from trains;

select * from trains where hour(departure)<12; #less tthan 12o clock





