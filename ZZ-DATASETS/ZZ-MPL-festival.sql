------------------------------------------------
SELECT (SUM(Freunde_im_Zelt)+COUNT(1)) total_people
FROM festival

SELECT SUM(Freunde_im_Zelt)
FROM festival

SELECT age, COUNT(1) age_count
FROM festival
GROUP BY age
ORDER BY (age="") DESC, age 

SELECT *
FROM festival
WHERE age>=18
ORDER BY (age="") DESC, age

SELECT *
FROM festival
WHERE age<18
ORDER BY age

SELECT (SUM(age<18)) kindern, (SUM(age>=18)-SUM(age="")) AS erwachsen, SUM(age="") age_null, COUNT(1) total
FROM festival;

SELECT anreise, COUNT(1) anreise_count
FROM festival
GROUP BY anreise

SELECT *
FROM festival
WHERE anreise=""

SELECT festival_area, COUNT(1) age_count
FROM festival
GROUP BY festival_area
ORDER BY (festival_area="") DESC, age 

SELECT camping_zone, COUNT(1) camping_zone_count
FROM festival
GROUP BY camping_zone

SELECT camping_zone, gender, COUNT(1) camping_zone_count
FROM festival
GROUP BY camping_zone, gender

SELECT anreise, COUNT(1)
FROM festival
WHERE age=""
GROUP BY anreise

SELECT gender, COUNT(1)
FROM festival
WHERE age=""
GROUP BY gender

SELECT gender, anreise, COUNT(1)
FROM festival
WHERE age=""
GROUP BY gender, anreise

------------------------------------------------
SELECT camping_zone, Freunde_im_Zelt, COUNT(1)
FROM festival
GROUP BY camping_zone, Freunde_im_Zelt

SELECT gender,
       COUNT(1) AS gender_count,
       ROUND(COUNT(1) * 100.0 / SUM(COUNT(1)) OVER (), 1) AS pct
FROM festival
--WHERE age=""
GROUP BY gender;


------------------------------------------------
SELECT anreise, ROUND(AVG(age)) age_avg
FROM festival
WHERE age<>"" AND anreise<>""
GROUP BY anreise

SELECT anreise, ROUND(AVG(fare)) fare_avg
FROM festival
WHERE anreise<>""
GROUP BY anreise



------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
------------------------------------------------
