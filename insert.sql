SET search_path TO easytravel;

-- =====================================================
-- APP_USER (30)
-- =====================================================
INSERT INTO app_user (email, password, role) VALUES
('admin1@easytravel.com','admin','ADMIN'),
('admin2@easytravel.com','admin','ADMIN'),
('agent1@easytravel.com','agent','STAFF'),
('agent2@easytravel.com','agent','STAFF'),
('agent3@easytravel.com','agent','STAFF'),
('maria.garcia@gmail.com','pass','TRAVELLER'),
('john.smith@gmail.com','pass','TRAVELLER'),
('lucas.martin@gmail.com','pass','TRAVELLER'),
('emma.johnson@gmail.com','pass','TRAVELLER'),
('ahmed.benali@gmail.com','pass','TRAVELLER'),
('sara.rossi@gmail.com','pass','TRAVELLER'),
('pierre.dupont@gmail.com','pass','TRAVELLER'),
('anna.muller@gmail.com','pass','TRAVELLER'),
('david.brown@gmail.com','pass','TRAVELLER'),
('fatima.zahra@gmail.com','pass','TRAVELLER'),
('carlos.lopez@gmail.com','pass','TRAVELLER'),
('sofia.novak@gmail.com','pass','TRAVELLER'),
('mark.wilson@gmail.com','pass','TRAVELLER'),
('ines.santos@gmail.com','pass','TRAVELLER'),
('ali.hassan@gmail.com','pass','TRAVELLER'),
('lina.kacem@gmail.com','pass','TRAVELLER'),
('omar.saleh@gmail.com','pass','TRAVELLER'),
('noura.khaled@gmail.com','pass','TRAVELLER'),
('mohamed.trabelsi@gmail.com','pass','TRAVELLER'),
('laura.gomez@gmail.com','pass','TRAVELLER'),
('kevin.lee@gmail.com','pass','TRAVELLER'),
('yasmine.benamor@gmail.com','pass','TRAVELLER'),
('steven.miller@gmail.com','pass','TRAVELLER'),
('nadia.haddad@gmail.com','pass','TRAVELLER'),
('daniel.cruz@gmail.com','pass','TRAVELLER');

-- =====================================================
-- TRAVELLER (25)
-- =====================================================
INSERT INTO traveller (user_id, full_name, email, phone) VALUES
(6,'Maria Garcia','maria.garcia@gmail.com','600111111'),
(7,'John Smith','john.smith@gmail.com','600111112'),
(8,'Lucas Martin','lucas.martin@gmail.com','600111113'),
(9,'Emma Johnson','emma.johnson@gmail.com','600111114'),
(10,'Ahmed Ben Ali','ahmed.benali@gmail.com','600111115'),
(11,'Sara Rossi','sara.rossi@gmail.com','600111116'),
(12,'Pierre Dupont','pierre.dupont@gmail.com','600111117'),
(13,'Anna Muller','anna.muller@gmail.com','600111118'),
(14,'David Brown','david.brown@gmail.com','600111119'),
(15,'Fatima Zahra','fatima.zahra@gmail.com','600111120'),
(16,'Carlos Lopez','carlos.lopez@gmail.com','600111121'),
(17,'Sofia Novak','sofia.novak@gmail.com','600111122'),
(18,'Mark Wilson','mark.wilson@gmail.com','600111123'),
(19,'Ines Santos','ines.santos@gmail.com','600111124'),
(20,'Ali Hassan','ali.hassan@gmail.com','600111125'),
(21,'Lina Kacem','lina.kacem@gmail.com','600111126'),
(22,'Omar Saleh','omar.saleh@gmail.com','600111127'),
(23,'Noura Khaled','noura.khaled@gmail.com','600111128'),
(24,'Mohamed Trabelsi','mohamed.trabelsi@gmail.com','600111129'),
(25,'Laura Gomez','laura.gomez@gmail.com','600111130'),
(26,'Kevin Lee','kevin.lee@gmail.com','600111131'),
(27,'Yasmine Ben Amor','yasmine.benamor@gmail.com','600111132'),
(28,'Steven Miller','steven.miller@gmail.com','600111133'),
(29,'Nadia Haddad','nadia.haddad@gmail.com','600111134'),
(30,'Daniel Cruz','daniel.cruz@gmail.com','600111135');

-- =====================================================
-- FLIGHT_ROUTE (30)
-- =====================================================
INSERT INTO flight_route (route_code, departure, arrival) VALUES
('BCN-PAR','Barcelona','Paris'),
('BCN-ROM','Barcelona','Rome'),
('MAD-LON','Madrid','London'),
('PAR-ROM','Paris','Rome'),
('ROM-ATH','Rome','Athens'),
('BCN-BER','Barcelona','Berlin'),
('BCN-AMS','Barcelona','Amsterdam'),
('LON-NYC','London','New York'),
('PAR-NYC','Paris','New York'),
('MAD-DXB','Madrid','Dubai'),
('BCN-DXB','Barcelona','Dubai'),
('ROM-IST','Rome','Istanbul'),
('ATH-CAI','Athens','Cairo'),
('PAR-TUN','Paris','Tunis'),
('MAD-TUN','Madrid','Tunis'),
('BCN-MAR','Barcelona','Marrakesh'),
('BCN-LIS','Barcelona','Lisbon'),
('LIS-BRA','Lisbon','Brasilia'),
('NYC-LAX','New York','Los Angeles'),
('LAX-TYO','Los Angeles','Tokyo'),
('TYO-SEO','Tokyo','Seoul'),
('SEO-BKK','Seoul','Bangkok'),
('BKK-SYD','Bangkok','Sydney'),
('SYD-AKL','Sydney','Auckland'),
('DXB-DEL','Dubai','Delhi'),
('DEL-BOM','Delhi','Mumbai'),
('BOM-SIN','Mumbai','Singapore'),
('SIN-KUL','Singapore','Kuala Lumpur'),
('KUL-HKG','Kuala Lumpur','Hong Kong'),
('HKG-SHA','Hong Kong','Shanghai');

-- =====================================================
-- ACCOMMODATION (30)
-- =====================================================
INSERT INTO accommodation (name, city, star_rating) VALUES
('Hotel Arts','Barcelona',5),
('W Barcelona','Barcelona',5),
('Ritz Paris','Paris',5),
('Hotel Lutetia','Paris',5),
('Hotel Eden','Rome',4),
('Hotel Artemide','Rome',4),
('NH Madrid','Madrid',4),
('InterContinental Madrid','Madrid',5),
('The Savoy','London',5),
('Park Plaza','London',4),
('Marina Bay Sands','Singapore',5),
('Raffles Hotel','Singapore',5),
('Atlantis The Palm','Dubai',5),
('Burj Al Arab','Dubai',5),
('Four Seasons Cairo','Cairo',5),
('La Mamounia','Marrakesh',5),
('Radisson Blu Tunis','Tunis',4),
('Sheraton Tunis','Tunis',5),
('Hilton Athens','Athens',5),
('Hotel Grande Bretagne','Athens',5),
('Hyatt Regency','Tokyo',5),
('Hilton Seoul','Seoul',5),
('Bangkok Palace','Bangkok',4),
('Shangri-La','Sydney',5),
('SkyCity Hotel','Auckland',4),
('Mandarin Oriental','Hong Kong',5),
('Peninsula Shanghai','Shanghai',5),
('Renaissance','Istanbul',5),
('Sofitel Lisbon','Lisbon',5),
('Hotel Mundial','Lisbon',4);

-- =====================================================
-- MARKETING_CAMPAIGN (30)
-- =====================================================
INSERT INTO marketing_campaign (campaign_name, start_date, end_date) VALUES
('Summer Escape','2024-06-01','2024-06-30'),
('Winter Deals','2024-12-01','2024-12-31'),
('City Breaks','2024-04-01','2024-04-20'),
('Luxury Travel','2024-05-01','2024-05-31'),
('Beach Holidays','2024-07-01','2024-07-31'),
('Adventure Trips','2024-08-01','2024-08-31'),
('Family Packages','2024-03-01','2024-03-31'),
('Romantic Getaways','2024-02-01','2024-02-14'),
('Spring Offers','2024-03-15','2024-04-15'),
('Autumn Sales','2024-09-01','2024-09-30'),
('New Year Sale','2024-01-01','2024-01-10'),
('Flight Discounts','2024-05-10','2024-05-20'),
('Hotel Specials','2024-06-10','2024-06-20'),
('Loyalty Exclusive','2024-07-10','2024-07-20'),
('Early Booking','2024-01-15','2024-02-15'),
('Last Minute','2024-08-15','2024-08-31'),
('City Explorer','2024-09-10','2024-09-25'),
('Island Escape','2024-10-01','2024-10-20'),
('Cultural Tours','2024-11-01','2024-11-20'),
('Black Friday','2024-11-25','2024-11-30'),
('Cyber Monday','2024-12-02','2024-12-03'),
('Festive Sale','2024-12-20','2024-12-31'),
('Luxury Asia','2024-05-15','2024-06-15'),
('Europe Special','2024-04-10','2024-05-10'),
('Middle East','2024-06-05','2024-06-25'),
('Africa Discover','2024-07-05','2024-07-25'),
('USA Deals','2024-08-05','2024-08-25'),
('South America','2024-09-05','2024-09-25'),
('Oceania Trips','2024-10-05','2024-10-25');

-- =====================================================
-- EXTRA_SERVICE (30)
-- =====================================================
INSERT INTO extra_service (service_name, unit_price) VALUES
('Extra Baggage',50),
('Priority Boarding',30),
('In-flight Meal',20),
('Window Seat',15),
('Aisle Seat',15),
('Business Upgrade',200),
('First Class Upgrade',500),
('WiFi Access',10),
('Lounge Access',40),
('Travel Insurance',60),
('Airport Transfer',35),
('Private Taxi',80),
('Shared Shuttle',25),
('City Tour',90),
('Guided Museum Tour',45),
('Snorkeling',120),
('Desert Safari',150),
('Mountain Hiking',70),
('Ski Package',200),
('Surf Lessons',110),
('Child Seat',15),
('Wheelchair Support',0),
('Late Checkout',25),
('Early Check-in',25),
('Breakfast Package',20),
('Half Board',45),
('Full Board',70),
('Spa Access',60),
('Gym Access',20),
('Laundry Service',30);

-- =====================================================
-- RESERVATION (25)
-- =====================================================
INSERT INTO reservation (traveller_id, route_id, accommodation_id, reservation_date, reservation_status) VALUES
(1,1,1,'2024-05-01','CONFIRMED'),
(2,2,2,'2024-05-02','CONFIRMED'),
(3,3,3,'2024-05-03','PENDING'),
(4,4,4,'2024-05-04','CONFIRMED'),
(5,5,5,'2024-05-05','CANCELLED'),
(6,6,6,'2024-05-06','CONFIRMED'),
(7,7,7,'2024-05-07','CONFIRMED'),
(8,8,8,'2024-05-08','PENDING'),
(9,9,9,'2024-05-09','CONFIRMED'),
(10,10,10,'2024-05-10','CONFIRMED'),
(11,11,11,'2024-05-11','CONFIRMED'),
(12,12,12,'2024-05-12','CANCELLED'),
(13,13,13,'2024-05-13','CONFIRMED'),
(14,14,14,'2024-05-14','CONFIRMED'),
(15,15,15,'2024-05-15','PENDING'),
(16,16,16,'2024-05-16','CONFIRMED'),
(17,17,17,'2024-05-17','CONFIRMED'),
(18,18,18,'2024-05-18','CONFIRMED'),
(19,19,19,'2024-05-19','CANCELLED'),
(20,20,20,'2024-05-20','CONFIRMED'),
(21,21,21,'2024-05-21','CONFIRMED'),
(22,22,22,'2024-05-22','PENDING'),
(23,23,23,'2024-05-23','CONFIRMED'),
(24,24,24,'2024-05-24','CONFIRMED'),
(25,25,25,'2024-05-25','CONFIRMED');

-- =====================================================
-- RESERVATION_SERVICE
-- =====================================================
INSERT INTO reservation_service (reservation_id, service_id) VALUES
(1,1),(1,2),
(2,3),
(3,4),(3,5),
(4,6),
(5,10),
(6,8),(6,9),
(7,11),
(8,12),
(9,13),
(10,14),
(11,15),
(12,16),
(13,17),
(14,18),
(15,19),
(16,20),
(17,21),
(18,22),
(19,23),
(20,24),
(21,25),
(22,26),
(23,27),
(24,28),
(25,29);

-- =====================================================
-- PAYMENT_TRANSACTION
-- =====================================================
INSERT INTO payment_transaction
(reservation_id, amount, payment_channel, payment_date, payment_status, provider) VALUES
(1,500,'Credit Card','2024-05-01','PAID','Visa'),
(2,450,'Bank Transfer','2024-05-02','PAID','SEPA'),
(3,300,'Credit Card','2024-05-03','PENDING','Mastercard'),
(4,700,'Credit Card','2024-05-04','PAID','Visa'),
(5,400,'Credit Card','2024-05-05','REFUNDED','Visa'),
(6,350,'PayPal','2024-05-06','PAID','PayPal'),
(7,600,'Credit Card','2024-05-07','PAID','Visa'),
(8,200,'Bank Transfer','2024-05-08','PENDING','SEPA'),
(9,550,'Credit Card','2024-05-09','PAID','Mastercard'),
(10,650,'Credit Card','2024-05-10','PAID','Visa');

-- =====================================================
-- REFUND_TRANSACTION
-- =====================================================
INSERT INTO refund_transaction (payment_id, refund_amount, refund_date, reason) VALUES
(5,400,'2024-05-06','Booking cancelled'),
(12,200,'2024-05-13','Service issue');

-- =====================================================
-- CUSTOMER_FEEDBACK
-- =====================================================
INSERT INTO customer_feedback
(reservation_id, traveller_id, score, review_text, feedback_date) VALUES
(1,1,5,'Excellent experience','2024-06-01'),
(2,2,4,'Very good','2024-06-02'),
(3,3,3,'Average','2024-06-03'),
(4,4,5,'Perfect trip','2024-06-04'),
(6,6,4,'Good service','2024-06-05');

-- =====================================================
-- CAMPAIGN_PARTICIPATION
-- =====================================================
INSERT INTO campaign_participation (traveller_id, campaign_id) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

INSERT INTO loyalty_account (traveller_id, points, tier) VALUES
(1,1200,'PLATINUM'),
(2,850,'GOLD'),
(3,600,'SILVER'),
(4,300,'BRONZE'),
(5,150,'BRONZE'),
(6,980,'GOLD'),
(7,720,'SILVER'),
(8,200,'BRONZE'),
(9,890,'GOLD'),
(10,1100,'PLATINUM'),
(11,540,'SILVER'),
(12,260,'BRONZE'),
(13,670,'SILVER'),
(14,910,'GOLD'),
(15,180,'BRONZE'),
(16,760,'GOLD'),
(17,430,'SILVER'),
(18,840,'GOLD'),
(19,90,'BRONZE'),
(20,1050,'PLATINUM'),
(21,510,'SILVER'),
(22,240,'BRONZE'),
(23,880,'GOLD'),
(24,1300,'PLATINUM'),
(25,690,'SILVER');
-- =====================================================
-- LOYALTY_ACCOUNT
SET search_path TO easytravel;

INSERT INTO loyalty_account (traveller_id, points, tier) VALUES
(1,1200,'PLATINUM'),
(2,850,'GOLD'),
(3,600,'SILVER'),
(4,300,'BRONZE'),
(5,150,'BRONZE'),
(6,980,'GOLD'),
(7,720,'SILVER'),
(8,200,'BRONZE'),
(9,890,'GOLD'),
(10,1100,'PLATINUM'),
(11,540,'SILVER'),
(12,260,'BRONZE'),
(13,670,'SILVER'),
(14,910,'GOLD'),
(15,180,'BRONZE'),
(16,760,'GOLD'),
(17,430,'SILVER'),
(18,840,'GOLD'),
(19,90,'BRONZE'),
(20,1050,'PLATINUM'),
(21,510,'SILVER'),
(22,240,'BRONZE'),
(23,880,'GOLD'),
(24,1300,'PLATINUM'),
(25,690,'SILVER');
