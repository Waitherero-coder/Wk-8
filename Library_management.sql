-- library_management.sql
-- Complete Library Management Database System
-- Author: Elizabeth Waithereru

-- Create Database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- Drop tables if they exist (for reruns)
DROP TABLE IF EXISTS Borrowings;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Authors;
DROP TABLE IF EXISTS BookAuthors;

-- Table: Members
-- Stores library member information
CREATE TABLE Members (
    memberID INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phoneNumber VARCHAR(20),
    joinDate DATE DEFAULT CURRENT_DATE
);

-- Table: Books
-- Stores book details
CREATE TABLE Books (
    bookID INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    publishYear YEAR,
    copiesAvailable INT DEFAULT 1
);

-- Table: Authors
-- Stores author information
CREATE TABLE Authors (
    authorID INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL
);

-- Table: BookAuthors
-- Many-to-Many relationship between Books and Authors
CREATE TABLE BookAuthors (
    bookID INT NOT NULL,
    authorID INT NOT NULL,
    PRIMARY KEY (bookID, authorID),
    FOREIGN KEY (bookID) REFERENCES Books(bookID) ON DELETE CASCADE,
    FOREIGN KEY (authorID) REFERENCES Authors(authorID) ON DELETE CASCADE
);

-- Table: Borrowings
-- Tracks which member borrowed which book and when
CREATE TABLE Borrowings (
    borrowID INT AUTO_INCREMENT PRIMARY KEY,
    memberID INT NOT NULL,
    bookID INT NOT NULL,
    borrowDate DATE DEFAULT CURRENT_DATE,
    returnDate DATE,
    FOREIGN KEY (memberID) REFERENCES Members(memberID) ON DELETE CASCADE,
    FOREIGN KEY (bookID) REFERENCES Books(bookID) ON DELETE CASCADE
);

-- Sample Data Insertion

-- Members
INSERT INTO Members (firstName, lastName, email, phoneNumber)
VALUES 
('John', 'Doe', 'john.doe@example.com', '0712345678'),
('Jane', 'Smith', 'jane.smith@example.com', '0723456789'),
('Emily', 'Clark', 'emily.clark@example.com', '0734567890');

-- Authors
INSERT INTO Authors (firstName, lastName)
VALUES 
('George', 'Orwell'),
('J.K.', 'Rowling'),
('Harper', 'Lee');

-- Books
INSERT INTO Books (title, isbn, publishYear, copiesAvailable)
VALUES 
('1984', '9780451524935', 1949, 3),
('Harry Potter and the Philosopher\'s Stone', '9780747532699', 1997, 5),
('To Kill a Mockingbird', '9780061120084', 1960, 2);

-- BookAuthors
INSERT INTO BookAuthors (bookID, authorID)
VALUES
(1, 1),
(2, 2),
(3, 3);

-- Borrowings
INSERT INTO Borrowings (memberID, bookID, borrowDate)
VALUES
(1, 1, '2025-11-01'),
(2, 2, '2025-11-05'),
(3, 3, '2025-11-10');
