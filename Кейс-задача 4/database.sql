-- Кейс-задача № 4
-- База данных для WEB-приложения «Каталог туров»
-- СУБД: MS SQL Server

CREATE DATABASE TourCatalog;
GO

USE TourCatalog;
GO

-- Справочник: страны
CREATE TABLE Countries (
    CountryId   INT IDENTITY(1,1) PRIMARY KEY,
    CountryName NVARCHAR(100) NOT NULL UNIQUE
);

-- Справочник: категории туров
CREATE TABLE TourCategories (
    CategoryId   INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100) NOT NULL UNIQUE
);

-- Справочник: туры
CREATE TABLE Tours (
    TourId      INT IDENTITY(1,1) PRIMARY KEY,
    TourName    NVARCHAR(150) NOT NULL,
    CountryId   INT NOT NULL,
    CategoryId  INT NOT NULL,
    Duration    INT NOT NULL,
    Price       DECIMAL(10, 2) NOT NULL,
    Description NVARCHAR(500) NULL,
    CONSTRAINT FK_Tours_Countries
        FOREIGN KEY (CountryId) REFERENCES Countries(CountryId),
    CONSTRAINT FK_Tours_Categories
        FOREIGN KEY (CategoryId) REFERENCES TourCategories(CategoryId)
);

-- Таблица переменной информации: заявки на туры
CREATE TABLE TourRequests (
    RequestId   INT IDENTITY(1,1) PRIMARY KEY,
    TourId      INT NOT NULL,
    ClientName  NVARCHAR(150) NOT NULL,
    ClientEmail NVARCHAR(100) NOT NULL,
    ClientPhone NVARCHAR(20) NOT NULL,
    RequestDate DATETIME NOT NULL DEFAULT GETDATE(),
    Persons     INT NOT NULL DEFAULT 1,
    Status      NVARCHAR(30) NOT NULL DEFAULT N'новая',
    CONSTRAINT FK_Requests_Tours
        FOREIGN KEY (TourId) REFERENCES Tours(TourId)
);
GO

INSERT INTO Countries (CountryName) VALUES
    (N'Турция'),
    (N'Египет'),
    (N'ОАЭ');

INSERT INTO TourCategories (CategoryName) VALUES
    (N'Пляжный'),
    (N'Экскурсионный'),
    (N'Горнолыжный');

INSERT INTO Tours (TourName, CountryId, CategoryId, Duration, Price, Description) VALUES
    (N'Анталия All Inclusive', 1, 1, 7, 85000.00, N'Отдых на побережье Средиземного моря'),
    (N'Хургада Premium', 2, 1, 10, 95000.00, N'Пляжный отдых с экскурсиями'),
    (N'Дубай City Tour', 3, 2, 5, 120000.00, N'Экскурсионный тур по Дубаю');
GO
