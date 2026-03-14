USE pandemic;

DELIMITER $$

CREATE FUNCTION year_diff(input_year INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(
        YEAR,
        MAKEDATE(input_year, 1),
        CURDATE()
    );
END$$

DELIMITER ;

SELECT
    year,
    year_diff(year) AS year_difference
FROM infectious_cases_normalized
LIMIT 10;