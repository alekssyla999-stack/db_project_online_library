CREATE DATABASE DigitalLibrary;
USE DigitalLibrary;

CREATE TABLE Department (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    FacultyName VARCHAR(100) NOT NULL
);


CREATE TABLE User (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(75) NOT NULL,
    LastName VARCHAR(75) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    Role VARCHAR(30) NOT NULL,
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID)
        REFERENCES Department(DepartmentID)
);


CREATE TABLE Category (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL,
    Description TEXT NOT NULL
);


CREATE TABLE Publisher (
    PublisherID INT AUTO_INCREMENT PRIMARY KEY,
    PublisherName VARCHAR(150) NOT NULL,
    PublisherCountry VARCHAR(100) NOT NULL,
    PublisherWebsite VARCHAR(500) NULL
);


CREATE TABLE Book (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(250) NOT NULL,
    ISBN VARCHAR(20) NOT NULL UNIQUE,
    PublicationYear YEAR NOT NULL,
    Language VARCHAR(50) NOT NULL,
    Format VARCHAR(30) NOT NULL,
    FileURL VARCHAR(500) NOT NULL UNIQUE,
    CategoryID INT NOT NULL,
    PublisherID INT NOT NULL,
    FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID),
    FOREIGN KEY (PublisherID)
        REFERENCES Publisher(PublisherID)
);


CREATE TABLE Author (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    AuthorFirstName VARCHAR(75) NOT NULL,
    AuthorLastName VARCHAR(75) NOT NULL,
    Nationality VARCHAR(100) NOT NULL,
    AuthorBirthYear INT NOT NULL,
    AuthorBiography TEXT NOT NULL
);

CREATE TABLE Book_Author (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,
    PRIMARY KEY (BookID, AuthorID),
    FOREIGN KEY (BookID)
        REFERENCES Book(BookID),
    FOREIGN KEY (AuthorID)
        REFERENCES Author(AuthorID)
);


CREATE TABLE DigitalAccess (
    AccessID INT AUTO_INCREMENT PRIMARY KEY,
    AccessDate DATETIME NOT NULL,
    AccessType VARCHAR(50) NOT NULL,
    UserID INT NOT NULL,
    BookID INT NOT NULL,
    FOREIGN KEY (UserID)
        REFERENCES User(UserID),
    FOREIGN KEY (BookID)
        REFERENCES Book(BookID)
);


CREATE TABLE Review (
    ReviewID INT AUTO_INCREMENT PRIMARY KEY,
    ReviewDate DATE NOT NULL,
    Rating TINYINT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comment TEXT NULL,
    UserID INT NOT NULL,
    BookID INT NOT NULL,
    FOREIGN KEY (UserID)
        REFERENCES User(UserID),
    FOREIGN KEY (BookID)
        REFERENCES Book(BookID)
);






