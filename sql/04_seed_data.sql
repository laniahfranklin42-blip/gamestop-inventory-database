USE gamestop_db;

INSERT INTO store VALUES
(1,'GameStop Oxon Hill','Maryland'),
(2,'GameStop Alexandria','Virginia'),
(3,'GameStop Washington','Washington DC');

INSERT INTO supplier VALUES
(1,'Sony'),
(2,'Microsoft'),
(3,'Nintendo'),
(4,'Electronic Arts'),
(5,'Funko');

INSERT INTO products VALUES
(1,'PlayStation 5','Console',499.99,1),
(2,'Xbox Series X','Console',499.99,2),
(3,'Nintendo Switch','Console',299.99,3),
(4,'PS5 Controller','Accessory',69.99,1),
(5,'Xbox Controller','Accessory',59.99,2),
(6,'Mario Kart','Game',59.99,3),
(7,'Madden NFL','Game',69.99,4),
(8,'Funko Spider-Man','Collectible',14.99,5),
(9,'Funko Batman','Collectible',14.99,5),
(10,'Nintendo Controller','Accessory',49.99,3);

INSERT INTO inventory VALUES
(1,1,1,10),
(2,1,2,5),
(3,1,3,12),
(4,1,4,20),
(5,1,8,3),
(6,2,1,8),
(7,2,5,15),
(8,2,6,10),
(9,2,7,4),
(10,2,9,9),
(11,3,2,6),
(12,3,3,11),
(13,3,8,2),
(14,3,9,7),
(15,3,10,13);

INSERT INTO customer VALUES
(1,'James','Smith','james@example.com'),
(2,'Maria','Johnson','maria@example.com'),
(3,'Chris','Brown','chris@example.com'),
(4,'Taylor','Davis','taylor@example.com'),
(5,'Jordan','Wilson','jordan@example.com'),
(6,'Alex','Moore','alex@example.com'),
(7,'Morgan','White','morgan@example.com'),
(8,'Casey','Thomas','casey@example.com'),
(9,'Drew','Hall',NULL),
(10,'Jamie','Clark','jamie@example.com');

INSERT INTO employee VALUES
(1,'Michael Jones',1),
(2,'Sarah Williams',1),
(3,'David Miller',2),
(4,'Ashley Anderson',2),
(5,'Robert Jackson',3);

INSERT INTO customer_order VALUES
(1,1,1,'2026-11-01'),
(2,2,1,'2026-11-02'),
(3,3,2,'2026-11-03'),
(4,4,2,'2026-11-04'),
(5,5,3,'2026-11-05'),
(6,1,1,'2026-11-06'),
(7,6,3,'2026-11-07');

INSERT INTO order_item VALUES
(1,1,1,1,499.99),
(2,1,4,2,69.99),
(3,2,3,1,299.99),
(4,3,5,1,59.99),
(5,3,6,1,59.99),
(6,4,7,1,69.99),
(7,5,8,2,14.99),
(8,6,8,1,14.99),
(9,7,9,1,14.99),
(10,7,10,1,49.99);
