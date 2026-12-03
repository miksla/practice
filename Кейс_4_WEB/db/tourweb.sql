CREATE DATABASE TourWeb;
GO
USE TourWeb;
GO

CREATE TABLE tours (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    country NVARCHAR(50) NOT NULL,
    days INT NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE requests (
    id INT IDENTITY(1,1) PRIMARY KEY,
    tour_id INT NOT NULL REFERENCES tours(id),
    name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(20) NOT NULL,
    created DATETIME NOT NULL DEFAULT GETDATE()
);

INSERT INTO tours (name, country, days, price) VALUES
(N'Золотое кольцо', N'Россия', 5, 32000),
(N'Байкал', N'Россия', 7, 78000),
(N'Отдых в Анталье', N'Турция', 10, 65000),
(N'Дубай', N'ОАЭ', 7, 95000);
GO

-- пользователь для web-приложения
CREATE LOGIN tourweb WITH PASSWORD = 'Tour_2026!';
CREATE USER tourweb FOR LOGIN tourweb;
ALTER ROLE db_datareader ADD MEMBER tourweb;
ALTER ROLE db_datawriter ADD MEMBER tourweb;
GO
