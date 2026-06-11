-- Кейс-задача № 3
-- База данных «Туризм»
-- СУБД: MySQL

CREATE DATABASE IF NOT EXISTS tourism_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE tourism_db;

-- Справочник: страны
CREATE TABLE countries (
    country_id   INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(100) NOT NULL UNIQUE
);

-- Справочник: типы услуг
CREATE TABLE service_types (
    service_type_id   INT AUTO_INCREMENT PRIMARY KEY,
    service_type_name VARCHAR(100) NOT NULL UNIQUE
);

-- Справочник: клиенты
CREATE TABLE clients (
    client_id  INT AUTO_INCREMENT PRIMARY KEY,
    full_name  VARCHAR(150) NOT NULL,
    phone      VARCHAR(20),
    email      VARCHAR(100) UNIQUE
);

-- Справочник: туры
CREATE TABLE tours (
    tour_id     INT AUTO_INCREMENT PRIMARY KEY,
    tour_name   VARCHAR(150) NOT NULL,
    country_id  INT NOT NULL,
    duration    INT NOT NULL COMMENT 'Длительность в днях',
    base_price  DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_tours_country
        FOREIGN KEY (country_id) REFERENCES countries(country_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Таблица переменной информации: заказы туров
CREATE TABLE tour_orders (
    order_id        INT AUTO_INCREMENT PRIMARY KEY,
    client_id       INT NOT NULL,
    tour_id         INT NOT NULL,
    service_type_id INT NOT NULL,
    order_date      DATE NOT NULL,
    persons_count   INT NOT NULL DEFAULT 1,
    total_price     DECIMAL(10, 2) NOT NULL,
    status          VARCHAR(30) NOT NULL DEFAULT 'новый',
    CONSTRAINT fk_orders_client
        FOREIGN KEY (client_id) REFERENCES clients(client_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_orders_tour
        FOREIGN KEY (tour_id) REFERENCES tours(tour_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_orders_service_type
        FOREIGN KEY (service_type_id) REFERENCES service_types(service_type_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Тестовые данные
INSERT INTO countries (country_name) VALUES
    ('Турция'),
    ('Египет'),
    ('ОАЭ');

INSERT INTO service_types (service_type_name) VALUES
    ('Проживание'),
    ('Экскурсия'),
    ('Трансфер'),
    ('Страховка');

INSERT INTO clients (full_name, phone, email) VALUES
    ('Иванов Иван Иванович', '+79001234567', 'ivanov@mail.ru'),
    ('Петрова Анна Сергеевна', '+79007654321', 'petrova@mail.ru');

INSERT INTO tours (tour_name, country_id, duration, base_price) VALUES
    ('Анталия All Inclusive', 1, 7, 85000.00),
    ('Хургада Premium', 2, 10, 95000.00),
    ('Дубай City Tour', 3, 5, 120000.00);

INSERT INTO tour_orders (client_id, tour_id, service_type_id, order_date, persons_count, total_price, status) VALUES
    (1, 1, 1, '2026-03-01', 2, 170000.00, 'оплачен'),
    (2, 3, 2, '2026-03-05', 1, 125000.00, 'новый');
