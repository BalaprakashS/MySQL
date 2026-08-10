CREATE DATABASE CinemaDB;
USE CinemaDB;

CREATE TABLE Genres(
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    genre_name VARCHAR(50) NOT NULL
);

CREATE TABLE Directors(
    director_id INT PRIMARY KEY AUTO_INCREMENT,
    director_name VARCHAR(100) NOT NULL
);

CREATE TABLE Movies(
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_name VARCHAR(100) NOT NULL,
    release_year YEAR,
    duration INT,
    language VARCHAR(30),
    genre_id INT,
    director_id INT,
    FOREIGN KEY (genre_id) REFERENCES Genres(genre_id),
    FOREIGN KEY (director_id) REFERENCES Directors(director_id)
);

CREATE TABLE Actors(
    actor_id INT PRIMARY KEY AUTO_INCREMENT,
    actor_name VARCHAR(100) NOT NULL,
    movie_id INT,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
);

CREATE TABLE Theaters(
    theater_id INT PRIMARY KEY AUTO_INCREMENT,
    theater_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Screens(
    screen_id INT PRIMARY KEY AUTO_INCREMENT,
    theater_id INT,
    screen_number INT,
    FOREIGN KEY (theater_id) REFERENCES Theaters(theater_id)
);

CREATE TABLE Shows(
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    screen_id INT,
    show_time DATETIME,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);

CREATE TABLE Customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE Bookings(
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    movie_id INT,
    theater_id INT,
    show_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (theater_id) REFERENCES Theaters(theater_id),
    FOREIGN KEY (show_id) REFERENCES Shows(show_id)
);

CREATE TABLE Tickets(
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    seat_number VARCHAR(10),
    ticket_price DECIMAL(8,2),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

INSERT INTO Genres(genre_name) VALUES
('Action'),('Comedy'),('Romance'),('Thriller'),('Horror');

INSERT INTO Directors(director_name) VALUES
('Lokesh Kanagaraj'),
('Nelson Dilipkumar'),
('Pradeep Ranganathan'),
('Ajay Gnanamuthu'),
('R. Ajay');

INSERT INTO Movies(movie_name,release_year,duration,language,genre_id,director_id) VALUES
('Leo',2023,164,'Tamil',1,1),
('Vikram',2022,174,'Tamil',1,1),
('Doctor',2021,151,'Tamil',2,2),
('Love Today',2022,154,'Tamil',3,3),
('Demonte Colony',2015,116,'Tamil',5,4);

INSERT INTO Actors(actor_name,movie_id) VALUES
('Vijay',1),
('Kamal Haasan',2),
('Sivakarthikeyan',3),
('Pradeep Ranganathan',4),
('Arulnithi',5),
('Unused Actor',NULL);

INSERT INTO Theaters(theater_name,location) VALUES
('PVR','Chennai'),
('INOX','Chennai'),
('AGS','Chennai');

INSERT INTO Screens(theater_id,screen_number) VALUES
(1,1),(1,2),(2,1),(3,1);

INSERT INTO Shows(movie_id,screen_id,show_time) VALUES
(1,1,'2026-08-05 10:00:00'),
(2,2,'2026-08-05 13:00:00'),
(3,3,'2026-08-05 16:00:00'),
(4,4,'2026-08-05 19:00:00'),
(5,1,'2026-08-06 11:00:00');

INSERT INTO Customers(customer_name,phone) VALUES
('Arun','9876543210'),
('Bala','9876543211'),
('Divya','9876543212'),
('Kiran','9876543213'),
('Meena','9876543214'),
('NoBooking','9876543215');

INSERT INTO Bookings(customer_id,movie_id,theater_id,show_id) VALUES
(1,1,1,1),
(2,2,1,2),
(3,3,2,3),
(4,4,3,4),
(5,5,1,5);

INSERT INTO Tickets(booking_id,seat_number,ticket_price) VALUES
(1,'A1',250.00),
(2,'B2',220.00),
(3,'C3',180.00),
(4,'D4',200.00),
(5,'E5',150.00);

SELECT
    m.movie_name,
    g.genre_name
FROM Movies m
INNER JOIN Genres g
ON m.genre_id = g.genre_id;

SELECT
    m.movie_name,
    d.director_name
FROM Movies m
INNER JOIN Directors d
ON m.director_id = d.director_id;


