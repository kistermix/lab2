CREATE TABLE disciplines2 (
    discipline_code INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    standard_year INTEGER
);
CREATE TABLE schedule2 (
    group_number VARCHAR(20),
    lab_number VARCHAR(20),
    discipline_code INTEGER REFERENCES disciplines2 (discipline_code) ON DELETE CASCADE,
    weekday VARCHAR(20) ,
    lesson_number INTEGER,
	PRIMARY KEY (group_number, weekday, lesson_number)
);

ALTER TABLE schedule2
    DROP CONSTRAINT schedule2_discipline_code_fkey;

ALTER TABLE schedule2
    ADD CONSTRAINT schedule2_discipline_code_fkey
    FOREIGN KEY (discipline_code)
    REFERENCES disciplines2 (discipline_code)
    ON DELETE CASCADE;

DELETE FROM disciplines2 WHERE discipline_code = 'DB101';
SELECT * FROM schedule2;




-- Подготовка: таблица групп с признаком бюджета
DROP TABLE IF EXISTS lab_schedule;



-- 1. Выбрать номера лабораторий, в которых проводятся занятия по информатике и
-- информационным технологиям в бюджетных группах.
SELECT DISTINCT s.lab_number
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
WHERE s.group_number NOT LIKE '%D'
  AND d.name IN (
      'Programming',
      'Algorithms',
      'Web_Development',
      'Information_Security'
  );


-- 2. Выбрать все дисциплины, оканчивающиеся на сочетания «логия» и «техника» и их
-- описания.
SELECT  discipline_code, name, description
FROM disciplines2
WHERE name ILIKE '%ics' OR name ILIKE '%ing';


-- 3. Создать таблицу, содержащую данные 1 запроса с указанием дней недели и пар, на
-- которых в лаборатории проводятся занятия.
SELECT DISTINCT s.group_number, s.lab_number, d.name AS discipline,
       s.weekday, s.lesson_number
INTO lab_schedule
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
JOIN groups2 g ON g.group_number = s.group_number
WHERE g.is_budget = true
  AND d.name IN ('Programming', 'Algorithms', 'Web_Development', 'Information_Security');