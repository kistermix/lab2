DROP TABLE IF EXISTS lab_schedule;

-- 1. Выбрать номера лабораторий, в которых проводятся занятия по информатике и информационным технологиям в бюджетных группах.
SELECT DISTINCT s.lab_number
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
WHERE d.name IN ('Databases', 'Programming')
  AND s.group_number NOT LIKE '%D';

-- 2. Выбрать все дисциплины, оканчивающиеся на сочетания «логия» и «техника» и их описания.
SELECT discipline_code, name, description
FROM disciplines2
WHERE name ILIKE '%ics' OR name ILIKE '%ing';

-- 3. Создать таблицу, содержащую данные 1 запроса с указанием дней недели и пар, на которых в лаборатории проводятся занятия.
SELECT s.lab_number, s.group_number, s.discipline_code,
       s.weekday, s.lesson_number
INTO lab_schedule
FROM schedule2 s
JOIN disciplines2 d ON d.discipline_code = s.discipline_code
WHERE d.name IN ('Databases', 'Programming')
  AND s.group_number NOT LIKE '%D';

SELECT * FROM lab_schedule;

-- 4. Добавить в созданную таблицу расписание для дисциплин 3 курса.
INSERT INTO lab_schedule (lab_number, group_number, discipline_code,
                          weekday, lesson_number)
SELECT lab_number, group_number, discipline_code, weekday, lesson_number
FROM schedule2
WHERE discipline_code ~ '^[A-Z]+3';

SELECT * FROM lab_schedule;

-- 5. Изменить расписание, таким образом, чтобы все 2 пары проводились на 5 паре.
UPDATE lab_schedule
SET lesson_number = 5
WHERE lesson_number = 2;

SELECT * FROM lab_schedule;

-- 6. Из созданной таблицы удалить все записи для дисциплин «математика», «информатика» и «физика».
DELETE FROM lab_schedule
WHERE discipline_code IN (
    SELECT discipline_code
    FROM disciplines2
    WHERE name ILIKE '%Mathematics%'
       OR name IN ('Programming', 'Informatics', 'Physics')
);

SELECT * FROM lab_schedule;

-- 7. Посчитать, сколько раз в неделю проводится занятия по каждой дисциплине.
SELECT d.name, COUNT(s.discipline_code) AS lessons_per_week
FROM disciplines2 d
LEFT JOIN schedule2 s ON s.discipline_code = d.discipline_code
GROUP BY d.discipline_code, d.name
ORDER BY lessons_per_week DESC, d.name;
