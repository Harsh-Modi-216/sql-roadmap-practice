--CREATE AUTHER TABLE ----
CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birth_year INT 
);

----- CREATE BOOKS TABLE---
CREATE TABLE books(
    books_id INT PRIMARY KEY,
    title VARCHAR(100),
    author_id INT,
    publication_year INT,
    price DECIMAL(10,2)  
);

-- INSERT DATA INTO AUTHOR TABLE--
INSERT INTO authors  (author_id ,first_name ,last_name ,birth_year)
 VALUES
        (1,'jane','Austen',1775),
        (2, 'George', 'Orwell', 1903),
        (3, 'Ernest', 'Hemingway', 1899),
        (4, 'Agatha', 'Christie', 1890),
        (5, 'J.K.', 'Rowling', 1965);

-- Insert data into books table
INSERT INTO books (book_id, title, author_id, publication_year, price)
    VALUES
    (101, 'Pride and Prejudice', 1, 1813, 12.99),
    (102, '1984', 2, 1949, 14.50),
    (103, 'Animal Farm', 2, 1945, 11.75),
    (104, 'The Old Man and the Sea', 3, 1952, 10.99),
    (105, 'Murder on the Orient Express', 4, 1934, 13.25),
    (106, 'Death on the Nile', 4, 1937, 12.50),
    (107, 'Emma', 1, 1815, 11.99),
    (108, 'For Whom the Bell Tolls', 3, 1940, 15.75);

    ALTER TABLE books RENAME COLUMN books_id TO book_id;

 SELECT * FROM authors;
 SELECT * FROM books;   

 ---RETRIEVE BOOKS WITH THEIR AUTHOR'S INFORMATION
 /*
   
   SELECT COLUMN
   FROM TABLE1
   JOIN_TYPE TABLE 2
   ON table1.column = table2.column;

 */
SELECT *
   FROM authors
   JOIN books 
    on authors.author_id = books.author_id;

--now as asking 
SELECT books.title,authors.first_name,authors.last_name
 FROM authors
 JOIN books 
 on authors.author_id = books.author_id;   

--now use alias--/* join = inner join*/
SELECT a.title,b.first_name,b.last_name
 FROM books AS a 
 JOIN authors  AS b
 on b.author_id = a.author_id;

 
/* join = inner join*/--ADD-birth_year column---use where 

SELECT a.title,b.first_name,b.last_name,b.birth_year
 FROM books AS a 
 INNER JOIN authors  AS b
 on b.author_id = a.author_id 
 WHERE a.publication_year>1940 order by b.birth_year;


-- how many wooks each author has written

SELECT a.first_name,a.last_name ,COUNT(*) as book_count 
 FROM authors as a join books as b
 on a.author_id = b.author_id
 GROUP BY a.author_id;


 CREATE TABLE CATEGORIES (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) );

 INSERT INTO CATEGORIES(category_id,category_name)
      VALUES 
      (1,'Fiction'),
      (2,'Classic'),
      (3,'Romance'),
      (4,'Political'),
      (5,'Mystery'),
      (6,'Adventure');

SELECT * FROM CATEGORIES;

CREATE TABLE book_categories (
    book_id INT,
    category_id INT,
    PRIMARY KEY (book_id, category_id)
);

INSERT INTO book_categories (book_id, category_id)
 VALUES
    (101, 1), (101, 2), (101, 3), -- Pride and Prejudice: Fiction, Classic, Romance
    (102, 1), (102, 2), (102, 4), -- 1984: Fiction, Classic, Political
    (103, 1), (103, 2), (103, 4), -- Animal Farm: Fiction, Classic, Political
    (104, 1), (104, 2), (104, 6), -- The Old Man and the Sea: Fiction, Classic, Adventure
    (105, 1), (105, 5), -- Murder on the Orient Express: Fiction, Mystery
    (106, 1), (106, 5), -- Death on the Nile: Fiction, Mystery
    (107, 1), (107, 2), (107, 3), -- Emma: Fiction, Classic, Romance
    (108, 1), (108, 2), (108, 6); -- For Whom the Bell Tolls: Fiction, Classic, Adventure

    SELECT * FROM book_categories;


 ---GET BOOKS WITH THEIR AUTHOR AND CATEGORIES--
SELECT b.title,a.first_name,a.last_name,c.category_name
FROM books as b
join authors as a on a.author_id = b.author_id
join book_categories bc on bc.book_id =b.book_id
join CATEGORIES c on c.category_id = bc.category_id;     

/*----- here title is generate multiple time so we use group
 by but it gives error so we use group concat and in ()what we put they combine it 
 and also we can put space / or | to seprate it*/

 SELECT
  b.title,
  a.first_name,
  a.last_name,
 STRING_AGG( c.category_name,' | ') AS category
FROM books as b
join authors as a on a.author_id = b.author_id
join book_categories bc on bc.book_id =b.book_id
join CATEGORIES c on c.category_id = bc.category_id
GROUP BY b.book_id,b.title, a.first_name, a.last_name; 

---- return BOOKS published before 1950 by authors born before 1900

---------------------two solution ---------------------
---------using AND-------
SELECT a.first_name,a.last_name,a.birth_year,b.title,b.publication_year
FROM authors a 
INNER JOIN books  b ON  a.author_id = b.author_id
                        AND b.publication_year < 1950
                        AND a.birth_year < 1900;--------hear filtering happen while joining--------


--------using WHERE---------
SELECT a.first_name,a.last_name,a.birth_year,b.title,b.publication_year
FROM authors a 
INNER JOIN books  b ON  a.author_id = b.author_id
        WHERE  b.publication_year < 1950
          AND  a.birth_year < 1900;--------hear filtering happen after joining--------
                           

                                                                       
------FIND  AUTHORS WHO HAVE WROTE MORE THAN ONE BOOK-----

SELECT a.author_id,a.first_name,a.last_name,
COUNT(b.book_id) as total_books
FROM BOOKS b 
INNER JOIN authors a ON a.author_id = b.author_id
GROUP BY a.author_id,a.first_name,a.last_name
HAVING COUNT(b.book_id) > 1;







