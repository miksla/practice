CREATE DATABASE IF NOT EXISTS tourism;
USE tourism;

-- справочники
CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20)
);

CREATE TABLE tours (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL,
    days INT NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE services (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE managers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);

-- переменная информация
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL,
    client_id INT NOT NULL,
    tour_id INT NOT NULL,
    service_id INT,
    manager_id INT NOT NULL,
    people INT NOT NULL,
    FOREIGN KEY (client_id) REFERENCES clients(id),
    FOREIGN KEY (tour_id) REFERENCES tours(id),
    FOREIGN KEY (service_id) REFERENCES services(id),
    FOREIGN KEY (manager_id) REFERENCES managers(id)
);

INSERT INTO clients (full_name, phone) VALUES
('Кузнецов Андрей', '+79001112233'),
('Орлова Мария', '+79002223344'),
('Белов Сергей', '+79003334455');

INSERT INTO tours (name, country, days, price) VALUES
('Отдых в Анталье', 'Турция', 10, 65000),
('Золотое кольцо', 'Россия', 5, 32000),
('Дубай', 'ОАЭ', 7, 95000);

INSERT INTO services (name, price) VALUES
('Страховка', 1500),
('Трансфер', 2500),
('Экскурсии', 8000);

INSERT INTO managers (full_name) VALUES
('Ковалёва Ирина'),
('Морозов Дмитрий');

INSERT INTO orders (order_date, client_id, tour_id, service_id, manager_id, people) VALUES
('2026-06-15', 1, 1, 2, 1, 2),
('2026-06-16', 2, 2, 3, 2, 1),
('2026-06-18', 3, 3, NULL, 1, 2);
