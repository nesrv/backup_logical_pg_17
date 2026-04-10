-- Создаём тестовую таблицу
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Вставляем немного начальных данных
INSERT INTO users (name, email) VALUES
('Alice', 'alice@example.com'),
('Bob', 'bob@example.com');

-- Создаём ПУБЛИКАЦИЮ для таблицы users
-- ВАЖНО: Указываем FOR ALL TABLES или конкретные таблицы
CREATE PUBLICATION users_pub FOR TABLE users;

-- Сообщаем в логах, что всё готово
DO $$
BEGIN
    RAISE LOG '[Publisher] Table "users" and publication "users_pub" are ready.';
END $$;