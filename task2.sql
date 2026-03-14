--Обрати схему за замовчуванням--
USE pandemic;

--Додати унікальне обмеження--
ALTER TABLE entities
ADD CONSTRAINT unique_entity_code UNIQUE (entity, code);

--Для зберігання статистичних показників--
CREATE TABLE infectious_cases_normalized (
    id INT AUTO_INCREMENT PRIMARY KEY,
    entity_id INT NOT NULL,
    year YEAR NOT NULL,
    Number_yaws TEXT,
    polio_cases TEXT,
    cases_guinea_worm TEXT,
    Number_rabies TEXT,
    Number_malaria TEXT,
    Number_hiv TEXT,
    Number_tuberculosis TEXT,
    Number_smallpox TEXT,
    Number_cholera_cases TEXT,
    CONSTRAINT fk_entity
        FOREIGN KEY (entity_id) REFERENCES entities(id)
);


INSERT INTO infectious_cases_normalized (
    entity_id,
    year,
    Number_yaws,
    polio_cases,
    cases_guinea_worm,
    Number_rabies,
    Number_malaria,
    Number_hiv,
    Number_tuberculosis,
    Number_smallpox,
    Number_cholera_cases
)
SELECT
    entity_id,
    Year,
    Number_yaws,
    polio_cases,
    cases_guinea_worm,
    Number_rabies,
    Number_malaria,
    Number_hiv,
    Number_tuberculosis,
    Number_smallpox,
    Number_cholera_cases
FROM infectious_cases;

SELECT COUNT(*) FROM infectious_cases;

--Таблицю infectious_cases було нормалізовано до 3НФ шляхом винесення атрибутів Entity та Code, що повторюються, в окрему таблицю entities. 
--Для зберігання статистичних показників створено таблицю infectious_cases_normalized, 
--у якій замість текстових значень Entity та Code використовується зовнішній ключ entity_id. 
--Таким чином усунено дублювання даних і забезпечено залежність неключових атрибутів тільки від первинного ключа.