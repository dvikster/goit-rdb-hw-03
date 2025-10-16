-- 1.1 Напишіть SQL команду, за допомогою якої можна вибрати всі стовпчики (За допомогою wildcard “*”) з таблиці products;
SELECT * FROM hw3.products;

-- 1.2 Напишіть SQL команду, за допомогою якої можна вибрати тільки стовпчики name, phone з таблиці shippers,;
SELECT name, phone FROM hw3.shippers;

-- 2. Напишіть SQL команду, за допомогою якої можна знайти середнє, максимальне та мінімальне значення стовпчика price таблички products, та перевірте правильність її виконання в MySQL Workbench*.*
SELECT AVG(price), MIN(price), MAX(price) FROM hw3.products;

-- 3.  Напишіть SQL команду, за допомогою якої можна обрати унікальні значення колонок category_id та price таблиці products. 
-- Оберіть порядок виведення на екран за спаданням значення price та виберіть тільки 10 рядків. 

SELECT DISTINCT category_id, price FROM hw3.products
ORDER BY price DESC
LIMIT 10;

-- 4.0 Напишіть SQL команду, за допомогою якої можна знайти кількість продуктів (рядків), 
-- які знаходиться в цінових межах від 20 до 100
-- вивлдимо візуально всі price в цінових межах від 20 до 100

SELECT price FROM hw3.products
WHERE price>=20 and price<=100;

-- 4.1 Знаходимо кількість продуктів (рядків), які знаходиться в цінових межах від 20 до 100

SELECT COUNT(price) AS total_products
FROM hw3.products
WHERE price BETWEEN 20 AND 100;

-- 5. Напишіть SQL команду, за допомогою якої можна знайти кількість продуктів (рядків) та середню ціну (price) у кожного постачальника (supplier_id)

SELECT supplier_id, COUNT(*), AVG(price) FROM hw3.products
GROUP BY supplier_id;