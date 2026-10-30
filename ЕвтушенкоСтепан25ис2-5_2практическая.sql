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


-- 4. Добавить в созданную таблицу расписание для дисциплин 3 курса.
INSERT INTO lab_schedule
SELECT s.group_number, s.lab_number, d.name,
       s.weekday, s.lesson_number
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
WHERE s.group_number = 'IS_23';


-- 5. Изменить расписание, таким образом, чтобы все 2 пары проводились на 5 паре.
UPDATE lab_schedule
SET lesson_number = 5
WHERE lesson_number = 2;


-- 6. Из созданной таблицы удалить все записи для дисциплин «математика»,
-- «информатика» и «физика».
DELETE FROM lab_schedule
WHERE discipline IN ('Discrete_Mathematics', 'Programming');


-- 7. Посчитать, сколько раз в неделю проводится занятия по каждой дисциплине
SELECT discipline, COUNT(*) AS lessons_per_week
FROM lab_schedule
GROUP BY discipline;

-- 1. Что сейчас в таблице
SELECT * FROM lab_schedule;

UPDATE schedule2
SET group_number = group_number || 'D'
WHERE group_number IN ('IS_23', 'IS_24');