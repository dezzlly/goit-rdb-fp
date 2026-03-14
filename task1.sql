--Створити схему pandemic--
CREATE SCHEMA pandemic;

--Обрати схему за замовчуванням--
USE pandemic;

--Нормалізація--
--Ідея така:
--винести унікальні країни/території в окрему таблицю
--у цій таблиці зберігати:
--id
--Entity
--Code
--основну таблицю залишити тільки з показниками
--замість Entity і Code зберігати entity_id

--Подивитися структуру імпортованої таблиці--
SELECT * 
FROM infectious_cases
LIMIT 10;

--Створити таблицю для нормалізованих значень Entity і Code--
CREATE TABLE entities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    entity VARCHAR(255) NOT NULL,
    code VARCHAR(50)
);

--Заповнити таблицю entities унікальними значеннями--
INSERT INTO entities (entity, code)
SELECT DISTINCT Entity, Code
FROM infectious_cases;

--Додати в основну таблицю поле entity_id--
ALTER TABLE infectious_cases
ADD COLUMN entity_id INT;

--Заповнити entity_id через зв’язок з новою таблицею--
UPDATE infectious_cases ic
JOIN entities e
    ON ic.Entity = e.entity
   AND (ic.Code = e.code OR (ic.Code IS NULL AND e.code IS NULL))
SET ic.entity_id = e.id;

--Перевірити, чи все заповнилося--
SELECT *
FROM infectious_cases
WHERE entity_id IS NULL;

--Додати зовнішній ключ--
ALTER TABLE infectious_cases
ADD CONSTRAINT fk_infectious_cases_entity
FOREIGN KEY (entity_id) REFERENCES entities(id);

--Видалити дубльовані поля Entity і Code з основної таблиці--
ALTER TABLE infectious_cases
DROP COLUMN Entity,
DROP COLUMN Code;