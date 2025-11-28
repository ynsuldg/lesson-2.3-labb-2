CREATE DATABASE my_database;
USE my_database;

CREATE TABLE person (
    person_id INT AUTO_INCREMENT,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    dob DATE,
    income DOUBLE,
    PRIMARY KEY (person_id)
);

INSERT INTO person (first_name, last_name, dob, income)
VALUES ('Adam', 'Andersson', '1991-01-01', 42500);

INSERT INTO person (first_name, last_name, dob, income)
VALUES ('Bertil', 'Bengtsson', '1992-02-02', 41000);

INSERT INTO person (first_name, last_name, dob, income)
VALUES ('Cesar', 'Carlsson', '1993-03-03', 39500);

INSERT INTO person (first_name, last_name, dob, income)
VALUES ('David', 'Danielsson', '1994-04-04', 38000);

INSERT INTO person (first_name, last_name, dob, income)
VALUES ('Erik', 'Einarsson', '1995-05-05', 36500);

SELECT * FROM person;

UPDATE person
SET income = 44000
WHERE person_id = 1;

DELETE FROM person
WHERE person_id = 5;

/*
Du ska nu normalisera tabellen nedan enligt den första normaliserings-principen.
Den ursprungliga tabellen är:
StudentID Name PhoneNumbers
10 Maja 070-1234567, 073-5556677
11 Elias 070-8881122
12 Sara 072-9911223, 072-9911224
13 Omar 076-3344556
Denna tabell bryter mot Första normalformen (1NF) eftersom kolumnen PhoneNumbers
innehåller flera värden.
Det bör finnas två separata tabeller efter normaliseringen.
 */

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    name VARCHAR(20) NOT NULL
);

CREATE TABLE phone_number (
    phone_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    phone VARCHAR(15),
    FOREIGN KEY (student_id) REFERENCES student (student_id)
);

SELECT student.student_id,
       student.name,
       phone_number.phone
FROM student
LEFT JOIN phone_number
ON student.student_id = phone_number.student_id;

INSERT INTO student (student_id, name) VALUES
    (10, 'Maja'),
    (11, 'Elias'),
    (12, 'Sara'),
    (13, 'Omar');

INSERT INTO phone_number (student_id, phone) VALUES
    (10, '070-1234567'),
    (10, '073-5556677'),
    (11, '070-8881122'),
    (12, '072-9911223'),
    (12, '072-9911224'),
    (13, '076-3344556');