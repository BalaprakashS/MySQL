CREATE DATABASE ElectionDB;

USE ElectionDB;

CREATE TABLE Polling_Booths (booth_id INT PRIMARY KEY AUTO_INCREMENT, booth_name VARCHAR(100) NOT NULL, location VARCHAR(150), capacity INT);

CREATE TABLE Voters (voter_id INT PRIMARY KEY AUTO_INCREMENT, voter_name VARCHAR(100) NOT NULL, dob DATE, gender VARCHAR(10), address VARCHAR(200), booth_id INT, FOREIGN KEY (booth_id) REFERENCES Polling_Booths(booth_id));

CREATE TABLE Candidates (candidate_id INT PRIMARY KEY AUTO_INCREMENT, candidate_name VARCHAR(100) NOT NULL, party_name VARCHAR(100), constituency VARCHAR(100));

CREATE TABLE Votes (vote_id INT PRIMARY KEY AUTO_INCREMENT, voter_id INT UNIQUE, candidate_id INT, booth_id INT, vote_date DATE, FOREIGN KEY (voter_id) REFERENCES Voters(voter_id), FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id), FOREIGN KEY (booth_id) REFERENCES Polling_Booths(booth_id));


INSERT INTO Polling_Booths (booth_name, location, capacity) VALUES ('Booth 1','Chennai',500),('Booth 2','Madurai',450),('Booth 3','Coimbatore',600);

INSERT INTO Voters (voter_name,dob,gender,address,booth_id) VALUES ('Arun','2000-05-10','Male','Chennai',1),('Bala','1999-08-15','Male','Madurai',2),('Kaviya','2001-02-20','Female','Coimbatore',3);

INSERT INTO Candidates (candidate_name,party_name,constituency) VALUES ('Ravi','Party A','Chennai'),('Kumar','Party B','Chennai'),('Priya','Party C','Madurai');

INSERT INTO Votes (voter_id,candidate_id,booth_id,vote_date) VALUES (1,1,1,'2026-08-10'),(2,2,2,'2026-08-10'),(3,1,3,'2026-08-10');
SELECT * FROM Voters;

SELECT * FROM Candidates WHERE party_name = 'Party A';

SELECT c.candidate_name, COUNT(v.vote_id) AS total_votes FROM Candidates c LEFT JOIN Votes v ON c.candidate_id = v.candidate_id GROUP BY c.candidate_id,c.candidate_name;

SELECT c.candidate_name, COUNT(v.vote_id) AS total_votes FROM Candidates c LEFT JOIN Votes v ON c.candidate_id = v.candidate_id GROUP BY c.candidate_id,c.candidate_name ORDER BY total_votes DESC LIMIT 1;

