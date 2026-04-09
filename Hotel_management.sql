CREATE TABLE users (
    user_id VARCHAR(50),
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id VARCHAR(50),
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50)
);

CREATE TABLE items (
    item_id VARCHAR(50),
    item_name VARCHAR(100),
    item_rate INT
);

CREATE TABLE booking_commercials (
    id VARCHAR(50),
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity FLOAT
);


INSERT INTO users VALUES
('U1','Kiran','9999999991','kiran@gmail.com','Hyd'),
('U2','Ravi','9999999992','ravi@gmail.com','Chennai');

INSERT INTO bookings VALUES
('B1','2021-11-10 10:00:00','R101','U1'),
('B2','2021-11-15 11:00:00','R102','U2'),
('B3','2021-10-20 09:00:00','R103','U1');

INSERT INTO items VALUES
('I1','Tawa Paratha',20),
('I2','Mix Veg',100);

INSERT INTO booking_commercials VALUES
('C1','B1','BL1','2021-11-10 12:00:00','I1',2),
('C2','B1','BL1','2021-11-10 12:00:00','I2',1),
('C3','B2','BL2','2021-11-15 12:00:00','I2',10),
('C4','B3','BL3','2021-10-20 12:00:00','I2',20);

SELECT b.user_id, b.room_no
FROM bookings b
JOIN (
    SELECT user_id, MAX(booking_date) AS last_date
    FROM bookings
    GROUP BY user_id
) t
ON b.user_id = t.user_id AND b.booking_date = t.last_date;


SELECT bc.booking_id,
       SUM(i.item_rate * bc.item_quantity) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY bc.booking_id;


SELECT bc.bill_id,
       SUM(i.item_rate * bc.item_quantity) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date BETWEEN '2021-10-01' AND '2021-10-31'
GROUP BY bc.bill_id
HAVING bill_amount > 1000;


SELECT i.item_name,
       MONTH(bc.bill_date) AS month,
       SUM(bc.item_quantity) AS total_qty
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021
GROUP BY i.item_name, MONTH(bc.bill_date)
ORDER BY month, total_qty DESC;


SELECT 
    b.user_id,
    MONTH(bc.bill_date) AS month,
    SUM(i.item_rate * bc.item_quantity) AS total_bill
FROM booking_commercials bc
JOIN bookings b ON bc.booking_id = b.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021
GROUP BY b.user_id, MONTH(bc.bill_date);

















