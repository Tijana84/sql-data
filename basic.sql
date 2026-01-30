-- TABLE: Users
-- DESCRIPTION: Basic SQL operations for the Users table

-- 1️⃣ Create table
-- reates a table called Users with 5 columns
CREATE TABLE Users (
    user_id INTEGER PRIMARY KEY, -- unique ID for each user
    name TEXT, -- user's name
    age INTEGER, -- user's age
    city TEXT, -- user's city
    email TEXT -- user's email
);

-- 2️⃣ Insert data
-- Adds multiple rows of users to the table
INSERT INTO
    Users
VALUES (
        1,
        'Ana',
        25,
        'Beograd',
        'ana@gmail.com'
    ),
    (
        2,
        'Marko',
        30,
        'Novi Sad',
        'marko@yahoo.com'
    ),
    (
        3,
        'Jelena',
        22,
        'Niš',
        'jelena@hotmail.com'
    ),
    (
        4,
        'Petar',
        28,
        'Subotica',
        'petar@gmail.com'
    ),
    (
        5,
        'Maja',
        35,
        'Beograd',
        'maja@outlook.com'
    ),
    (
        6,
        'Nikola',
        27,
        'Novi Sad',
        'nikola@gmail.com'
    ),
    (
        7,
        'Lana',
        24,
        'Niš',
        'lana@yahoo.com'
    ),
    (
        8,
        'Ivan',
        31,
        'Beograd',
        'ivan@gmail.com'
    ),
    (
        9,
        'Sara',
        29,
        'Novi Sad',
        'sara@hotmail.com'
    ),
    (
        10,
        'Milan',
        26,
        'Niš',
        'milan@gmail.com'
    );

-- BASIC QUERIES

-- 3️⃣ Select all users
-- Shows all columns and rows in the Users table
SELECT * FROM Users;

-- 4️⃣ Select only names and cities
-- Shows only the name and city of each user
SELECT name, city FROM Users;

-- 5️⃣ Filter users by city
-- Shows only users from Beograd
SELECT * FROM Users WHERE city = 'Beograd';

-- 6️⃣ Filter users by age
-- Shows users older than 28
SELECT * FROM Users WHERE age > 28;

-- 7️⃣ Order users by age ascending
-- Sorts users from youngest to oldest
SELECT * FROM Users ORDER BY age ASC;

-- 8️⃣ Order users by name alphabetically
-- Sorts users by name in alphabetical order
SELECT * FROM Users ORDER BY name ASC;

-- 9️⃣ Limit number of results
-- Shows only the first 5 users
SELECT * FROM Users LIMIT 5;

-- 1️⃣0️⃣ Count users per city
-- Shows number of users in each city
SELECT city, COUNT(*) AS number_of_users FROM Users GROUP BY city;

-- 1️⃣1️⃣ Average age of users
-- Calculates the average age of all users
SELECT AVG(age) AS average_age FROM Users;

-- 1️⃣2️⃣ Find the youngest user
-- Shows the user with the lowest age
SELECT * FROM Users ORDER BY age ASC LIMIT 1;