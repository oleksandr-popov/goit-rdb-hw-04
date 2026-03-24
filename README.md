# Домашнє завдання

## Теми 4. Завантаження даних та основи SQL. DQL команди 

Автор: Олександр Попов
Поток: Master of Science: Artificial Intelligence and Machine Learning
Курс: Relational Databases: Concepts and Techniques
Дата: 22/03/2026

## Опис домашнього завдання

1. Створіть базу даних для керування бібліотекою книг згідно зі структурою, наведеною нижче. Використовуйте DDL-команди для створення необхідних таблиць та їх зв'язків.

### Структура БД

#### a) Назва схеми — “LibraryManagement”

#### b) Таблиця "authors"

    | Column  | Type |
    | ------  | ---- |
    | author_id | (INT, автоматично зростаючий PRIMARY KEY) |
    | author_name | (VARCHAR) |

#### c) Таблиця "genres"

    | Column  | Type |
    | ------  | ---- |
    | genre_id | (INT, автоматично зростаючий PRIMARY KEY)|
    | genre_name | (VARCHAR) |

        
#### d) Таблиця "books"

    | Column  | Type |
    | ------  | ---- |
    | book_id | (INT, автоматично зростаючий PRIMARY KEY) |
    | title | (VARCHAR) |
    | publication_year | (YEAR) |
    | author_id | (INT, FOREIGN KEY зв'язок з "Authors") |
    | genre_id | (INT, FOREIGN KEY зв'язок з "Genres") |

#### e) Таблиця "users"

    | Column  | Type |
    | ------  | ---- |
    user_id (INT, автоматично зростаючий PRIMARY KEY)
    username (VARCHAR)
    email (VARCHAR)

#### f) Таблиця "borrowed_books"

    | Column  | Type |
    | ------  | ---- |
    | borrow_id | (INT, автоматично зростаючий PRIMARY KEY) |
    | book_id   | (INT, FOREIGN KEY зв'язок з "Books") |
    | user_id   | (INT, FOREIGN KEY зв'язок з "Users") |
    | borrow_date | (DATE) |
    | return_date | (DATE) |

![Screen-Homework-Point1](assets/p1.png)

2. Заповніть таблиці простими видуманими тестовими даними. Достатньо одного-двох рядків у кожну таблицю.
![Screen-Homework-Point2](assets/p2.png)

3. Перейдіть до бази даних, з якою працювали у темі 3. Напишіть запит за допомогою операторів FROM та INNER JOIN, що об’єднує всі таблиці даних, які ми завантажили з файлів: order_details, orders, customers, products, categories, employees, shippers, suppliers. Для цього ви маєте знайти спільні ключі.

    Перевірте правильність виконання запиту.

![Screen-Homework-Point3-00](assets/p3-00.png)

![Screen-Homework-Point3-01](assets/p3-01.png)

4. Виконайте запити, перелічені нижче.

    4.1 Визначте, скільки рядків ви отримали (за допомогою оператора COUNT).
    ![Screen-Homework-Point4-01](assets/p4-01.png)

    4.2 Змініть декілька операторів INNER на LEFT чи RIGHT. Визначте, що відбувається з кількістю рядків. Чому? Напишіть відповідь у текстовому файлі.

    ![Screen-Homework-Point4-02](assets/p4-02.png)

    У результаті заміни INNER JOIN на LEFT, RIGHT JOIN
    що могло змінитися в результаті:
    1) LEFT JOIN між products та categories : 
    Тепер у результат потрапляють усі категорії, навіть ті, для яких немає жодного товару в таблиці products. 
    У таких рядках поля товарів будуть заповнені значеннями NULL.
    2) RIGHT JOIN між order_details та orders: 
    Тепер у результат потрапляють абсолютно всі замовлення з таблиці orders, 
    навіть якщо для них немає жодного запису в order_details (наприклад, порожні або тестові замовлення).

    Результати:
    Використання лише INNER JOIN: 518 рядків
    Використання INNER, LEFT, RIGHT JOIN: 518 рядків


    У результати ми бачимо, що кількість повернутих рядків (даних) не змінилася.
    Це пов'язано з тим, що ми маємо ситуація, колі усі наші зв'язки пов'язані між собою (висока цілісность даних)
    тому в нашій базі усі дані підібрані так, щоб кожен запис мав логічне продовження в іншій таблиці.

    4.3 На основі запита з пункта 3 виконайте наступне: оберіть тільки ті рядки, де employee_id > 3 та ≤ 10.

    ![Screen-Homework-Point4-03](assets/p4-03.png)

    4.4 Згрупуйте за іменем категорії, порахуйте кількість рядків у групі, середню кількість товару (кількість товару знаходиться в order_details.quantity)

    ![Screen-Homework-Point4-04](assets/p4-04.png)

    4.5 Відфільтруйте рядки, де середня кількість товару більша за 21.

    ![Screen-Homework-Point4-05](assets/p4-05.png)

    4.6 Відсортуйте рядки за спаданням кількості рядків.    
    ![Screen-Homework-Point4-06](assets/p4-06.png)

    4.7 Виведіть на екран (оберіть) чотири рядки з пропущеним першим рядком.
    ![Screen-Homework-Point4-07](assets/p4-07.png)