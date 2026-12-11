create database right_join_practice;
CREATE TABLE apartments(
    apartment_id INT PRIMARY KEY,
    apartment_number VARCHAR(10) NOT NULL,
    floor_number INT NOT NULL,
    wing_name CHAR(1) NOT NULL
);
CREATE TABLE residents(
    resident_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    occupation VARCHAR(50) ,
    apartment_id INT,
    FOREIGN KEY (apartment_id) REFERENCES apartments(apartment_id)
);
DROP TABLE RESIDENTS;
INSERT INTO apartments
  VALUES
    (1,'101',1,'A'),
    (2,'102',1,'A'),
    (3,'201',2,'A'),
    (4,'202',2,'A'),
    (5,'301',3,'A'),
    (6,'302',3,'A'),
    (7,'401',4,'A'),
    (8,'402',4,'A'),
    (9,'501',5,'B'),
    (10,'502',5,'B');
    
    
 INSERT INTO residents (resident_id, first_name, last_name, occupation, apartment_id) VALUES
(1, 'Jethalal', 'Gada', 'Electronics Shop Owner', 1),
(2, 'Daya', 'Gada', 'Housewife', 1),
(3, 'Taarak', 'Mehta', 'Writer', 2),
(4, 'Anjali', 'Mehta', 'Teacher', 2),
(5, 'Popatlal', 'Pandey', 'Reporter', 3),
(6, 'Bhide', 'Aatmaram', 'School Teacher', 4),
(7, 'Madhavi', 'Bhide', 'Housewife', 4),
(8, 'Dr', 'Hathi', 'Doctor', 5),
(9, 'Komal', 'Hathi', 'Housewife', 5);

SELECT * FROM residents;
SELECT * FROM apartments;

--Note : We have left some apartment without residents--



--Note : See all apartments and their residents (if any)
SELECT a.apartment_id,a.floor_number,a.wing_name,r.first_name,r.last_name
FROM residents r 
RIGHT JOIN apartments a ON r.apartment_id = a.apartment_id;



-----ques--count people on 1 floor
SELECT a.wing_name,a.floor_number,
count(a.apartment_id) as total_people_on_floor
FROM residents r 
RIGHT JOIN apartments a ON r.apartment_id = a.apartment_id
GROUP BY a.floor_number,a.wing_name
ORDER BY a.floor_number;



--ques---finding unoccupied Apartments

SELECT a.apartment_id,a.apartment_number
FROM residents r  
RIGHT JOIN apartments A ON a.apartment_id = r.apartment_id
WHERE  r.resident_id is NULL
ORDER BY a.apartment_id;

--ques---Count the number of residents per apartment

SELECT a.apartment_number,
COUNT(r.resident_id) AS total_member
FROM residents r
RIGHT JOIN apartments a ON a.apartment_id = r.apartment_id
GROUP BY a.apartment_number
ORDER BY a.apartment_number;

/* table 3 maintenance*/

CREATE TABLE maintenance_requests (
    request_id INT PRIMARY KEY,
    apartment_id INT,
    request_date DATE NOT NULL,
    description TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending' CHECK (status IN ('Pending', 'In Progress', 'Completed')),
    FOREIGN KEY (apartment_id) REFERENCES apartments(apartment_id)
);

/*you can create using enum


  -- Step 1: Pela ENUM type banavo
  CREATE TYPE request_status AS ENUM ('Pending', 'In Progress', 'Completed');

  -- Step 2: Table ma te type vapro
  CREATE TABLE maintenance_requests (
    request_id INT PRIMARY KEY,
    apartment_id INT,
    request_date DATE NOT NULL,
    description TEXT NOT NULL,
    status request_status DEFAULT 'Pending',
    FOREIGN KEY (apartment_id) REFERENCES apartments(apartment_id)
   );

  */

INSERT INTO maintenance_requests (request_id, apartment_id, request_date, description, status) VALUES
(1, 1, '2023-01-15', 'Leaky faucet in kitchen', 'Completed'),
(2, 1, '2023-02-20', 'Broken window handle', 'Completed'),
(3, 2, '2023-03-10', 'Electricity fluctuation', 'In Progress'),
(4, 4, '2023-03-15', 'Ceiling fan not working', 'Pending'),
(5, 5, '2023-04-01', 'Bathroom door lock broken', 'Completed'),
(6, 8, '2023-04-10', 'Water seepage in wall', 'In Progress');

SELECT * FROM maintenance_requests;
-- Finding Unoccupied Apartments
-- Count the number of residents per apartment
-- List all apartments with their residents and maintenance request status.
-- Write a query to find the floor with the most unoccupied apartments.
-- Write a query to list all apartments along with the total number of maintenance requests.