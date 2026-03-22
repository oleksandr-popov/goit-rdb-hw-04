#1 Створіть базу даних для керування бібліотекою книг згідно зі структурою, наведеною нижче
DROP SCHEMA IF EXISTS LibraryManagement;
CREATE SCHEMA LibraryManagement;
USE LibraryManagement;

DROP TABLE IF EXISTS authors;
CREATE TABLE authors (
    author_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(255)
);

DROP TABLE IF EXISTS genres;
CREATE TABLE genres (
    genre_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(255)
);

DROP TABLE IF EXISTS books;
CREATE TABLE books (
    book_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    publication_year YEAR,
    author_id INT NOT NULL,
    FOREIGN KEY (author_id)
        REFERENCES authors (author_id),
    genre_id INT NOT NULL,
    FOREIGN KEY (genre_id)
        REFERENCES genres (genre_id)
);

DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(255),
    email VARCHAR(45)
);

DROP TABLE IF EXISTS borrowed_books;
CREATE TABLE borrowed_books (
    borrow_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    FOREIGN KEY (book_id)
        REFERENCES books (book_id),
    user_id INT NOT NULL,
    FOREIGN KEY (user_id)
        REFERENCES users (user_id),
    borrow_date DATE,
    return_date DATE
);

#2  Заповніть таблиці простими видуманими тестовими даними
-- Додаємо авторів
INSERT INTO authors (author_name) VALUES 
('Сергій Жадан'),
('Ліна Костенко'),
('Іван Франко'),
('Оксана Забужко'),
('Микола Гоголь');

-- Додаємо жанри
INSERT INTO genres (genre_name) VALUES 
('Роман'),
('Поезія'),
('Драма'),
('Детектив'),
('Фантастика');
    
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES 
('Ворошиловград', 2010, 1, 1), -- Жадан, Роман
('Маруся Чурай', 1979, 2, 2),  -- Костенко, Поезія
('Захар Беркут', 1983, 3, 1),   -- Франко, Роман
('Музей покинутих секретів', 2009, 4, 1), -- Забужко, Роман
('Вечори на хуторі біля Диканьки', 1931, 5, 5); -- Гоголь, Фантастика (містика)
    
-- Додаємо користувачів
INSERT INTO users (user_name, email) VALUES 
('Олександр Коваленко', 'olex@gmail.com'),
('Марія Петренко', 'mariya.petr2005@ukr.net'),
('Олексій Ткаченко', 'oleksii.tkachenko@outlook.com'),
('Сергій Романенко', 'sergiiromanenko99@hotline.com'),
('Яна Фоменко', 'yana.f@test.ua'),
('Оксана Коваленко', 'oksana.kov@example.com');

-- Додаємо записи про оренду книг
INSERT INTO borrowed_books (borrow_id, book_id, user_id, borrow_date, return_date) VALUES 
(1, 1, 1, '2024-03-01', '2024-03-09'), -- Олександр взяв "Ворошиловград"
(2, 5, 3, '2024-03-05', '2024-03-12'), -- Яна взяла "Захар Беркут"
(3, 3, 5, '2024-03-08', '2024-03-13'), -- Олексій взяв "Вечори на хуторі біля Диканьки"
(4, 4, 4, '2024-03-10', '2024-03-15'), -- Сергій взяв "Музей покинутих секретів"
(5, 2, 2, '2024-03-10', NULL);         -- Марія взяла "Марусю Чурай" і ще не повернула

# 3 Перейдіть до бази даних, з якою працювали у темі 3. 
# Напишіть запит за допомогою операторів FROM та INNER JOIN, 
# що об’єднує всі таблиці даних, які ми завантажили з файлів: 
# order_details, orders, customers, products, categories, 
# employees, shippers, suppliers. 
USE neoversity_rdb_hw_03;

SELECT
  c.id AS category_id,
  c.name AS category_name,
  c.description AS category_description,
  p.id AS product_id,
  p.name AS product_name,
  p.supplier_id AS supplier_id,
  p.category_id AS product_category_id,
  p.unit AS product_unit,
  p.price AS product_price,
  s.id AS supplier_id,
  s.name AS supplier_name,
  s.contact AS supplier_contact,
  s.address AS supplier_address,
  s.city AS supplier_city,
  s.postal_code AS supplier_postal_code,
  s.country AS supplier_country,
  s.phone AS supplier_phone,
  sh.id AS shipper_id,
  sh.name AS shipper_name,
  sh.phone AS shipper_phone,
  o.id AS order_id,
  o.customer_id AS order_customer_id,
  o.employee_id AS order_employee_id,
  o.date AS order_date,
  o.shipper_id AS order_shipper_id,
  od.id AS order_detail_id,
  od.order_id AS order_detail_order_id,
  od.product_id AS order_detail_product_id,
  od.quantity AS order_detail_quantity,
  cu.id AS customer_id,
  cu.name AS customer_name,
  cu.contact AS customer_contact,
  cu.address AS customer_address,
  cu.city AS customer_city,
  cu.postal_code AS customer_postal_code,
  cu.country AS customer_country,
  e.employee_id AS employee_id,
  e.last_name AS employee_last_name,
  e.first_name AS employee_first_name,
  e.birthdate AS employee_birthdate,
  e.photo AS employee_photo,
  e.notes AS employee_notes
FROM
  categories c
  INNER JOIN products p ON c.id = p.category_id
  INNER JOIN suppliers s ON p.supplier_id = s.id
  INNER JOIN order_details od ON p.id = od.product_id
  INNER JOIN orders o ON od.order_id = o.id
  INNER JOIN shippers sh ON o.shipper_id = sh.id
  INNER JOIN customers cu ON o.customer_id = cu.id
  INNER JOIN employees e ON o.employee_id = e.employee_id;

# 4 Виконайте запити, перелічені нижче.

# 4.1 Визначте, скільки рядків ви отримали (за допомогою оператора COUNT)
SELECT COUNT(*) AS total_rows
FROM categories c
  INNER JOIN products p ON c.id = p.category_id
  INNER JOIN suppliers s ON p.supplier_id = s.id
  INNER JOIN order_details od ON p.id = od.product_id
  INNER JOIN orders o ON od.order_id = o.id
  INNER JOIN shippers sh ON o.shipper_id = sh.id
  INNER JOIN customers cu ON o.customer_id = cu.id
  INNER JOIN employees e ON o.employee_id = e.employee_id;

# 4.2 Змініть декілька операторів INNER на LEFT чи RIGHT. 
# Визначте, що відбувається з кількістю рядків. Чому? Напишіть відповідь у текстовому файлі.
SELECT
c.id AS category_id,
c.name AS category_name,
c.description AS category_description,
p.id AS product_id,
p.name AS product_name,
p.category_id AS product_category_id,
p.unit AS product_unit,
p.price AS product_price,
o.id AS order_id,
o.customer_id AS order_customer_id,
o.employee_id AS order_employee_id,
o.date AS order_date,
o.shipper_id AS order_shipper_id,
od.id AS order_detail_id,
od.order_id AS order_detail_order_id,
od.product_id AS order_detail_product_id,
od.quantity AS order_detail_quantity
FROM
neoversity_rdb_hw_04.categories c
LEFT JOIN neoversity_rdb_hw_04.products p ON c.id = p.category_id
INNER JOIN neoversity_rdb_hw_04.order_details od ON p.id = od.product_id
RIGHT JOIN neoversity_rdb_hw_04.orders o ON od.order_id = o.id;

# 4.3 На основі запита з пункта 3 виконайте наступне: 
# оберіть тільки ті рядки, де employee_id > 3 та ≤ 10.
SELECT * 
FROM employees e
WHERE e.employee_id > 3 AND e.employee_id <= 10;

# 4.4 Згрупуйте за іменем категорії, порахуйте кількість рядків у групі,
# середню кількість товару (кількість товару знаходиться в order_details.quantity)
SELECT 
    COUNT(od.order_id) AS total_rows,
    AVG(od.quantity) AS avg_quantity
FROM
    order_details od
GROUP BY od.order_id;

# 4.5 Відфільтруйте рядки, де середня кількість товару більша за 21.
SELECT od.order_id, AVG(od.quantity) AS avg_quantity
FROM order_details od
GROUP BY od.order_id
HAVING AVG(od.quantity) > 21;

# 4.6 Відсортуйте рядки за спаданням кількості рядків.
SELECT od.order_id, AVG(od.quantity) AS avg_quantity
FROM order_details od
GROUP BY od.order_id
HAVING AVG(od.quantity) > 21
ORDER BY od.order_id DESC;

# 4.7 Виведіть на екран (оберіть) чотири рядки з пропущеним першим рядком.
SELECT od.order_id, AVG(od.quantity) AS avg_quantity
FROM order_details od
GROUP BY od.order_id
HAVING AVG(od.quantity) > 21
ORDER BY od.order_id DESC
LIMIT 4 OFFSET 1;