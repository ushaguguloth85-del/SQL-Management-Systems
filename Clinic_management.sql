CREATE TABLE clinics (
  cid VARCHAR(50),
  clinic_name VARCHAR(100),
  city VARCHAR(50),
  state VARCHAR(50),
  country VARCHAR(50)
);

CREATE TABLE customer (
  uid VARCHAR(50),
  name VARCHAR(100),
  mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
  oid VARCHAR(50),
  uid VARCHAR(50),
  cid VARCHAR(50),
  amount INT,
  datetime DATETIME,
  sales_channel VARCHAR(50)
);

CREATE TABLE expenses (
  eid VARCHAR(50),
  cid VARCHAR(50),
  description VARCHAR(100),
  amount INT,
  datetime DATETIME
);


INSERT INTO clinics VALUES
('C1','ABC Clinic','Hyderabad','Telangana','India'),
('C2','XYZ Clinic','Chennai','Tamil Nadu','India');

INSERT INTO customer VALUES
('U1','Kiran','9999999991'),
('U2','Ravi','9999999992'),
('U3','Usha','9999999993');

INSERT INTO clinic_sales VALUES
('O1','U1','C1',20000,'2021-01-10 10:00:00','online'),
('O2','U2','C1',15000,'2021-02-15 11:00:00','offline'),
('O3','U3','C2',30000,'2021-02-20 12:00:00','online'),
('O4','U1','C2',10000,'2021-03-10 09:00:00','offline');

INSERT INTO expenses VALUES
('E1','C1','Medicines',5000,'2021-01-15 10:00:00'),
('E2','C1','Equipment',7000,'2021-02-18 11:00:00'),
('E3','C2','Staff Salary',10000,'2021-02-25 12:00:00'),
('E4','C2','Maintenance',4000,'2021-03-12 09:00:00');


SELECT sales_channel,
   SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;


SELECT uid,
   SUM(amount) AS total_spent
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;


SELECT 
   r.month, 
   r.revenue, 
   e.expense,
   (r.revenue - e.expense) AS profit,
   CASE 
      WHEN (r.revenue - e.expense) > 0 THEN 'Profitable'
      ELSE 'Not-Profitable'
   END AS status
FROM
    (SELECT MONTH(datetime) AS month, SUM(amount) AS revenue
     FROM clinic_sales
     WHERE YEAR(datetime) = 2021
     GROUP BY MONTH(datetime)) r
JOIN
    (SELECT MONTH(datetime) AS month, SUM(amount) AS expense
     FROM expenses
     WHERE YEAR(datetime) = 2021
     GROUP BY MONTH(datetime)) e
ON r.month = e.month;


SELECT 
    t.city, 
    t.cid, 
    t.profit
FROM (
    SELECT 
        c.city,
        c.cid,
        (SUM(cs.amount) - IFNULL(SUM(e.amount),0)) AS profit
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE MONTH(cs.datetime) = 2 AND YEAR(cs.datetime) = 2021
    GROUP BY c.city, c.cid
) t
WHERE t.profit = (
    SELECT MAX(t2.profit)
    FROM (
        SELECT 
            c.city,
            c.cid,
            (SUM(cs.amount) - IFNULL(SUM(e.amount),0)) AS profit
        FROM clinics c
        LEFT JOIN clinic_sales cs ON c.cid = cs.cid
        LEFT JOIN expenses e ON c.cid = e.cid
        WHERE MONTH(cs.datetime) = 2 AND YEAR(cs.datetime) = 2021
        GROUP BY c.city, c.cid
    ) t2
    WHERE t2.city = t.city
);


SELECT 
    c.state,
    c.cid,
    (SUM(cs.amount) - IFNULL(SUM(e.amount),0)) AS profit
FROM clinics c
LEFT JOIN clinic_sales cs ON c.cid = cs.cid
LEFT JOIN expenses e ON c.cid = e.cid
WHERE MONTH(cs.datetime) = 2 AND YEAR(cs.datetime) = 2021
GROUP BY c.state, c.cid;

















