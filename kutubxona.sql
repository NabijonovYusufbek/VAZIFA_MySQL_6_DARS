CREATE DATABASE kutubxona;

USE kutubxona;

CREATE TABLE books (
  id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(100),
  author VARCHAR(50),
  year INT,
  category VARCHAR(30)
);

SELECT * FROM books;

INSERT INTO books(title,author,year,category) VALUES
("O'tkan kunlar", "Abdulla Qodiriy", 1926, "Klassika"),
("Mehrobdan chayon", "Abdulla Qodiriy", 1929, "Klassika"),
("Clean Code", "Robert C. Martin", 2008, "Dasturlash"),
("Clean Architecture", "Robert C. Martin", 2017, "Dasturlash"),
("1984", "George Orwell", 1949, "Klassika");

UPDATE books
SET year = 1952
WHERE id = 5;

DELETE FROM books
WHERE id = 5;

SELECT category,COUNT(*) AS soni
FROM books
GROUP BY category;

CREATE TABLE authors(id INT PRIMARY KEY AUTO_INCREMENT,name VARCHAR(60));

INSERT INTO authors(name) VALUES
("Abdulla Qodiriy"),
( "Robert C. Martin");

SELECT books.title, authors.name
FROM books
INNER JOIN authors
ON books.author = authors.name

