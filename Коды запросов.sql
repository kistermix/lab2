-- Подготовка: таблица групп с признаком бюджета
DROP TABLE IF EXISTS lab_schedule;


-- 1. Выбрать номера лабораторий, в которых проводятся занятия по информатике и информационным технологиям в бюджетных группах.
SELECT DISTINCT s.lab_number
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
WHERE d.name IN ('Databases', 'Programming')
  AND s.group_number NOT LIKE '%D';


-- 2. Выбрать все дисциплины, оканчивающиеся на сочетания «логия» и «техника» и их
-- описания.
SELECT  discipline_code, name, description
FROM disciplines2
WHERE name ILIKE '%ics' OR name ILIKE '%ing';


-- 3. Создать таблицу, содержащую данные 1 запроса с указанием дней недели и пар, на которых в лаборатории проводятся занятия.
DROP TABLE IF EXISTS lab_schedule19;

CREATE TABLE lab_schedule19 AS
SELECT s.lab_number, s.weekday, s.lesson_number, s.group_number,
       d.discipline_code, d.name
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
WHERE d.name IN ('Databases', 'Programming')
  AND s.group_number NOT LIKE '%D';

SELECT * FROM lab_schedule19;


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
11:35
DROP TABLE IF EXISTS lab_schedule19;

UPDATE schedule2 SET group_number = 'IS_22D' WHERE group_number = 'IS_22';
UPDATE schedule2 SET group_number = 'IS_24D' WHERE group_number = 'IS_24';

SELECT * FROM schedule2 ORDER BY group_number;
11:43
-- 1. Выбрать номера лабораторий, в которых проводятся занятия по информатике и информационным технологиям в бюджетных группах.
SELECT DISTINCT s.lab_number
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
WHERE d.name IN ('Databases', 'Programming', 'Web_Development')
  AND s.group_number NOT LIKE '%D';

-- 2. Выбрать все дисциплины, оканчивающиеся на сочетания «логия» и «техника» и их описания.
SELECT name, description
FROM disciplines2
WHERE name LIKE '%ics' OR name LIKE '%ing';

-- 3. Создать таблицу, содержащую данные 1 запроса с указанием дней недели и пар, на которых в лаборатории проводятся занятия.
CREATE TABLE lab_schedule19 AS
SELECT s.lab_number, s.weekday, s.lesson_number, s.group_number,
       d.discipline_code, d.name
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
WHERE d.name IN ('Databases', 'Programming', 'Web_Development')
  AND s.group_number NOT LIKE '%D';

SELECT * FROM lab_schedule19;

-- 4. Добавить в созданную таблицу расписание для дисциплин 3 курса.
INSERT INTO lab_schedule19
SELECT s.lab_number, s.weekday, s.lesson_number, s.group_number,
       d.discipline_code, d.name
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
WHERE d.discipline_code LIKE '%3__'
  AND NOT EXISTS (
      SELECT 1 FROM lab_schedule19 l
      WHERE l.group_number = s.group_number
        AND l.weekday = s.weekday
        AND l.lesson_number = s.lesson_number);

SELECT * FROM lab_schedule19;

-- 5. Изменить расписание, таким образом, чтобы все 2 пары проводились на 5 паре.
UPDATE lab_schedule19
SET lesson_number = 5
WHERE lesson_number = 2;

SELECT * FROM lab_schedule19;

-- 6. Из созданной таблицы удалить все записи для дисциплин «математика», «информатика» и «физика».
DELETE FROM lab_schedule19
WHERE name IN ('Discrete_Mathematics', 'Programming', 'Physics');

SELECT * FROM lab_schedule19;

-- 7. Посчитать, сколько раз в неделю проводится занятия по каждой дисциплине.
SELECT d.name, COUNT(s.group_number) AS lessons_per_week
FROM disciplines2 d
LEFT JOIN schedule2 s ON s.discipline_code = d.discipline_code
GROUP BY d.name
ORDER BY lessons_per_week DESC;

UPDATE schedule2 SET group_number = 'IS_22D' WHERE group_number = 'IS_22';
UPDATE schedule2 SET group_number = 'IS_24D' WHERE group_number = 'IS_24';

SELECT * FROM schedule2 ORDER BY group_number;

