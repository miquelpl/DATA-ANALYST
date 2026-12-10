SELECT sql FROM sqlite_master WHERE sql IS NOT NULL;

--------------------------------------------------------------
# Aufgabe 3
Schaue dir die ersten vier Zeilen der Tabelle trips an. 
• Welche Analysen können mit den vorhandenen Daten (aus der Tabelle trips) durchgeführt werden? Nenne mindestens drei mögliche Analysen. 
duration Durchnitt
start_ end_ station_id sind gleich
zip_code group count
• Welche Analysen können nicht durchgeführt werden? Nenne mindestens eine Analyse, für die notwendige Informationen fehlen. 
Information vom Kunden: id, alter wer nutz am meistens.

SELECT *
FROM trips
LIMIT 4

SELECT id, COUNT(1)
FROM trips
GROUP BY id
HAVING COUNT(1)>1

SELECT AVG(duration) AS duration_avg, MEDIAN(duration) AS duration_median 
FROM trips

SELECT start_station_name, COUNT(1) ocurrences
FROM trips
WHERE start_station_id = end_station_id 
GROUP BY start_station_name 

SELECT bike_id, COUNT(1) ocurrences
FROM trips
GROUP BY bike_id 
ORDER BY 2 DESC

SELECT zip_code, COUNT(1) ocurrences
FROM trips
GROUP BY zip_code 
ORDER BY 2 DESC


--------------------------------------------------------------
### Aufgabe 4
Was war die längste Fahrt? 
• Formuliere eine SQL Abfrage, um die längste Fahrt zu bestimmen. 
• Gebe die Fahrtdauer in einer sinnvollen Zeiteinheit an. 

SELECT MAX(duration)
FROM trips

SELECT
    ((max_duration / 86400)) || 'T ' ||
    (((max_duration % 86400) / 3600)) || 'h ' ||
    (((max_duration % 3600) / 60)) || 'm ' ||
    ((max_duration % 60)) || 's' AS duration_text
FROM (
    SELECT MAX(CAST(duration AS INTEGER)) AS max_duration
    FROM trips
) t;



--------------------------------------------------------------
### Aufgabe 5
Wie oft hat jede Kundengruppe die Fahrräder ausgeliehen?
• Verwende eine SQL Abfrage zur Gruppierung der Daten.
• Interpretiere kurz das Ergebnis. 

SELECT *
FROM trips
LIMIT 4

SELECT DISTINCT subscription_type 
FROM trips

SELECT DISTINCT subscription_type, COUNT(1) 
FROM trips
GROUP BY subscription_type 



--------------------------------------------------------------
### Aufgabe 6
Charakterisiere die einzelnen Kundengruppen anhand ihrer Fahrtdauer. 
Ermittle für jede Kundengruppe: 
• die kürzeste Fahrt 

SELECT * 
FROM trips
WHERE duration=(SELECT MIN(duration) FROM trips) 

SELECT DISTINCT subscription_type, MIN(duration) 
FROM trips
GROUP BY subscription_type 



• die durchschnittliche Fahrt 

SELECT COUNT(1) trips_count, AVG(duration) duration_avg 
FROM trips
 

• die längste Fahrt 

SELECT *, MAX(duration) 
FROM trips


• Verwende eine SQL Abfrage. 
• Interpretiere kurz das Ergebnis. 

--------------------------------------------------------------
### Aufgabe 7
Schaue dir die ersten vier Zeilen der Tabelle trips an. 
Welche Fahrräder wurden am häufigsten genutzt? 
Bestimme die Top 8 Fahrräder nach Anzahl der Ausleihen. 
• Verwende eine SQL-Abfrage. 
• Interpretiere kurz das Ergebnis. 


SELECT bike_id, COUNT(1) ocurrences
FROM trips
GROUP BY bike_id 
ORDER BY 2 DESC
LIMIT 8

SELECT bike_id, SUM(duration) 
FROM trips
GROUP BY bike_id 
ORDER BY 2 DESC
LIMIT 8

SELECT bike_id, SUM(duration)/COUNT(1) faktor 
FROM trips
GROUP BY bike_id 
ORDER BY 2 DESC

SELECT *
FROM trips
WHERE bike_id=535


--------------------------------------------------------------

SELECT date, zip_code, COUNT(1) ocurrences
FROM weather
GROUP BY date, zip_code
HAVING COUNT(1)>1
ORDER BY 3 DESC

SELECT zip_code, COUNT(1) ocurrences
FROM weather
GROUP BY zip_code
ORDER BY 2 DESC
LIMIT 10

SELECT date, COUNT(1) ocurrences
FROM weather
GROUP BY date
ORDER BY 2 DESC
LIMIT 10

SELECT COUNT(DISTINCT date) dates_count
FROM weather

SELECT COUNT(DISTINCT COALESCE(date, '1900-01-01'))
FROM weather;

SELECT COUNT(DISTINCT zip_code) zip_code_count
FROM weather

SELECT DISTINCT zip_code
FROM weather

SELECT COUNT(DISTINCT zip_code) zip_code_count
FROM trips

SELECT *
FROM trips
WHERE zip_code<>'' AND zip_code NOT GLOB '[0-9][0-9][0-9][0-9][0-9]';

SELECT DISTINCT city
FROM station

SELECT *
FROM station
ORDER BY city

SELECT *
FROM trips
WHERE zip_code=94107

SELECT *
FROM trips
WHERE zip_code<>'' AND zip_code GLOB '[0-9][0-9][0-9][0-9][0-9]' AND subscription_type='Subscriber';

SELECT DISTINCT zip_code, start_station_name 
FROM trips
WHERE subscription_type='Subscriber';

SELECT COUNT(DISTINCT zip_code) 
FROM trips
WHERE subscription_type='Subscriber';

94107
94063
94301
94041
95113


--------------------------------------------------------------
Im nächsten Schritt gilt es herauszufinden, welche PLZ nicht oft vorkommen. 
Welche PLZ betrifft das? 

SELECT zip_code, COUNT(1) zip_code_counts
FROM trips
WHERE subscription_type='Subscriber'
GROUP BY zip_code 
ORDER BY 2 ASC

An welchen Wochentagen nutzt die jeweilige Kundengruppe 
typischerweise die Fahrräder?

SELECT subscription_type sub_type, strftime('%w', start_date ) weekday, COUNT(1) nr_of_sub
FROM trips
GROUP BY subscription_type, strftime('%w', start_date )
ORDER BY 1,2 ASC

An welchen Wochentagen und zu welchen Uhrzeiten nutzt die jeweilige 
Kundengruppe typischerweise die Fahrräder?

SELECT subscription_type sub_type, CAST(strftime('%w', start_date) AS INTEGER) weekday, CAST(strftime('%H', start_date ) AS INTEGER) hour, COUNT(1) nr_of_sub
FROM trips
GROUP BY subscription_type, strftime('%w', start_date), strftime('%H', start_date)
ORDER BY 1,2,3 ASC



--------------------------------------------------------------
SELECT *
FROM station
ORDER BY city

SELECT *
FROM trips
WHERE zip_code=94107 AND subscription_type='Subscriber'

SELECT *
FROM trips
WHERE zip_code<>'' AND zip_code GLOB '[0-9][0-9][0-9][0-9][0-9]' AND subscription_type='Subscriber';

SELECT DISTINCT zip_code, start_station_name 
FROM trips
WHERE subscription_type='Subscriber';

SELECT COUNT(DISTINCT zip_code) 
FROM trips
WHERE subscription_type='Subscriber';

94107
94063
94301
94041
95113

SELECT DISTINCT t.zip_code, t.start_station_name, s.name, s.city
FROM trips t
LEFT JOIN station s ON s.id=t.start_station_id 
WHERE t.subscription_type='Subscriber'
ORDER BY 1 ASC

SELECT DISTINCT t.zip_code, s.city
FROM trips t
LEFT JOIN station s ON s.id=t.start_station_id 
WHERE t.subscription_type='Subscriber'
ORDER BY 2 ASC

SELECT DISTINCT city
FROM station







--------------------------------------------------------------
SELECT strftime('%d.%m.%Y', start_date), COUNT(1) nr_of_sub

SELECT DATE(start_date), COUNT(1) nr_of_sub
FROM trips
GROUP BY DATE(start_date)
ORDER BY 1,2 ASC

SELECT subscription_type sub_type, strftime('%d.%m.%Y', start_date), start_station_id, COUNT(1) nr_of_sub
FROM trips
GROUP BY subscription_type, strftime('%d.%m.%Y', start_date), start_station_id
ORDER BY 1,2,3 ASC

SELECT start_station_id, COUNT(1) nr_of_sub
FROM trips
GROUP BY start_station_id
ORDER BY 2 DESC

SELECT end_station_id, COUNT(1) nr_of_sub
FROM trips
GROUP BY end_station_id
ORDER BY 2 DESC

SELECT station_id,
       SUM(CASE WHEN tipo = 'start' THEN 1 ELSE 0 END) AS nr_of_sub_start,
       SUM(CASE WHEN tipo = 'end'   THEN 1 ELSE 0 END) AS nr_of_sub_end
FROM (
    SELECT start_station_id AS station_id, 'start' AS tipo FROM trips
    UNION ALL
    SELECT end_station_id, 'end' FROM trips
)
GROUP BY station_id
ORDER BY nr_of_sub_start DESC;

SELECT DISTINCT t.start_station_name, s.name, s.city
FROM trips t
LEFT JOIN station s ON s.id=t.start_station_id 
ORDER BY 1 ASC

SELECT DISTINCT t.zip_code, s.city
FROM trips t
LEFT JOIN station s ON s.id=t.start_station_id 
ORDER BY 2 ASC

SELECT DISTINCT city
FROM station

SELECT s.city, COUNT(1)
FROM trips t
LEFT JOIN station s ON s.id=t.start_station_id
GROUP BY s.city

SELECT city, COUNT(1)
FROM station
GROUP BY city

SELECT station_id,
       SUM(CASE WHEN tipo = 'start' THEN 1 ELSE 0 END) AS nr_of_sub_start,
       SUM(CASE WHEN tipo = 'end'   THEN 1 ELSE 0 END) AS nr_of_sub_end
FROM (
    SELECT start_station_id AS station_id, 'start' AS tipo FROM trips
    UNION ALL
    SELECT end_station_id, 'end' FROM trips
)
GROUP BY station_id
ORDER BY nr_of_sub_start DESC;



--------------------------------------------------------------
SELECT subscription_type sub_type, strftime('%W', start_date ) kw, COUNT(1) nr_of_sub
FROM trips
GROUP BY subscription_type, strftime('%W', start_date )
ORDER BY 1,2 ASC

SELECT strftime('%dd.%MM.%yyyy', start_date) day, COUNT(1) nr_of_sub
FROM trips
GROUP BY strftime('%dd.%MM.%yyyy', start_date)
ORDER BY 2 DESC

SELECT DATE(start_date) day, COUNT(1) nr_of_sub
FROM trips
GROUP BY DATE(start_date)
ORDER BY 2 DESC

SELECT
    strftime('%Y', start_date) AS year,
    strftime('%W', start_date) AS week, --%U
    COUNT(*) AS nr_of_sub
FROM trips
GROUP BY year, week
ORDER BY year, week;

SELECT
    strftime('%Y', start_date) AS year,
    strftime('%W', start_date) AS week,
    COUNT(DISTINCT bike_id)
FROM trips
GROUP BY year, week
ORDER BY year, week;

SELECT start_station_id , end_station_id, COUNT(1) nr_of_sub
FROM trips
GROUP BY start_station_id , end_station_id
ORDER BY 1, 2 ASC


----ST.FRANCISCO and others----------------------------------------------------------
SELECT start_station_id , end_station_id, COUNT(1) nr_of_sub
FROM trips
GROUP BY start_station_id , end_station_id
ORDER BY 1, 2 ASC

SELECT s.city start_city, e.city end_city,  COUNT(1)
FROM trips t
LEFT JOIN station s ON s.id=t.start_station_id
LEFT JOIN station e ON e.id=t.end_station_id
GROUP BY start_city, end_city
ORDER BY 3 DESC


---09.12.2026-----------------------------------------------------------

SELECT subscription_type, COUNT(1) trips_count, SUM(duration) duration_sum, SUM(duration)/COUNT(1) duration_avg, 
SQRT(AVG(duration * duration) - AVG(duration) * AVG(duration)) AS stddev 
FROM trips
WHERE id<>568474
GROUP BY subscription_type 
ORDER BY 1, 2 ASC

SELECT subscription_type, COUNT(1) trips_count, SUM(duration) duration_sum, SUM(duration)/COUNT(1) duration_avg, 
SQRT(AVG(duration * duration) - AVG(duration) * AVG(duration)) AS stddev 
FROM trips
--WHERE id<>568474
GROUP BY subscription_type 
ORDER BY 1, 2 ASC
SELECT subscription_type, COUNT(1) trips_count, SUM(duration) duration_sum, SUM(duration)/COUNT(1) duration_avg, 
SQRT(AVG(duration * duration) - AVG(duration) * AVG(duration)) AS stddev 
FROM trips
--WHERE id<>568474
GROUP BY subscription_type 
ORDER BY 1, 2 ASC

select *, MAX(duration)
FROM trips

SELECT subscription_type sub_type, (strftime('%w', start_date)+6)%7+1 weekday, COUNT(1) nr_of_sub
FROM trips
GROUP BY subscription_type, (strftime('%w', start_date)+6)%7+1
ORDER BY 1,2 ASC

--------------------------------------------------------------
SELECT DISTINCT name
FROM station
WHERE city="San Francisco"
ORDER BY 1 ASC

SELECT DISTINCT zip_code 
FROM weather

SELECT zip_code, COUNT(1) 
FROM weather
GROUP BY zip_code

SELECT * 
FROM weather
WHERE zip_code=94107

94107 --> San Francisco

95113 --> San Jose

SELECT id, start_station_id, start_date, subscription_type, bike_id, zip_code, start_station_name, DATE(start_date) day  
FROM trips
WHERE start_station_id IN(
SELECT id
FROM station
where city="San Francisco")

SELECT DATE(
 substr(date, -4) || '-' ||
 substr('0' || substr(date, 1, instr(date,'/')-1), -2) || '-' ||
 substr('0' || substr(date, instr(date,'/')+1, instr(substr(date, instr(date,'/')+1),'/')-1), -2)) day, * 
FROM weather
WHERE zip_code=94107


WITH sf_trips AS (
    SELECT id, start_station_id, start_date, subscription_type,
           bike_id, zip_code, start_station_name,
           DATE(start_date) AS day
    FROM trips
    WHERE start_station_id IN (
        SELECT id FROM station WHERE city = 'San Francisco'
    )
),
sf_weather AS (
    SELECT DATE(
             substr(date, -4) || '-' ||
             substr('0' || substr(date, 1, instr(date,'/')-1), -2) || '-' ||
             substr('0' || substr(date, instr(date,'/')+1,
                    instr(substr(date, instr(date,'/')+1),'/')-1), -2)
           ) AS day,
           *
    FROM weather
    WHERE zip_code = 94107
)
SELECT t.*, w.*
FROM sf_trips t
JOIN sf_weather w ON t.day = w.day;

--------------------------------------------------------------
SELECT DATE(start_date) day, COUNT(1) count_trips, SUM(duration) sum_duration
FROM trips
WHERE start_station_id IN(
SELECT id
FROM station
WHERE city="San Francisco")
GROUP BY DATE(start_date)

SELECT DATE(start_date) day, SUM(duration)   
FROM trips
WHERE start_station_id IN(
SELECT id
FROM station
WHERE city="San Francisco")
GROUP BY DATE(start_date)

SELECT DATE(
 substr(date, -4) || '-' ||
 substr('0' || substr(date, 1, instr(date,'/')-1), -2) || '-' ||
 substr('0' || substr(date, instr(date,'/')+1, instr(substr(date, instr(date,'/')+1),'/')-1), -2)) day, * 
FROM weather
WHERE zip_code=94107



--------------------------------------------------------------
SELECT DATE(start_date) day, COUNT(1) count_trips, SUM(duration) sum_duration
FROM trips
WHERE start_station_id IN(
SELECT id
FROM station
WHERE city="San Francisco")
GROUP BY DATE(start_date)

SELECT DATE(
 substr(date, -4) || '-' ||
 substr('0' || substr(date, 1, instr(date,'/')-1), -2) || '-' ||
 substr('0' || substr(date, instr(date,'/')+1, instr(substr(date, instr(date,'/')+1),'/')-1), -2)) day, * 
FROM weather
WHERE zip_code=94107


WITH sf_trips AS (
    SELECT DATE(start_date) day, COUNT(1) count_trips, SUM(duration) sum_duration
    FROM trips
    WHERE start_station_id IN (
        SELECT id FROM station WHERE city = 'San Francisco'
    )
	GROUP BY DATE(start_date)
),
sf_weather AS (
    SELECT DATE(
             substr(date, -4) || '-' ||
             substr('0' || substr(date, 1, instr(date,'/')-1), -2) || '-' ||
             substr('0' || substr(date, instr(date,'/')+1,
                    instr(substr(date, instr(date,'/')+1),'/')-1), -2)
           ) AS day,
           *
    FROM weather
    WHERE zip_code = 94107
)
SELECT t.*, w.*, CAST(w.precipitation_inches AS REAL) AS precipitation_num 
FROM sf_trips t
JOIN sf_weather w ON t.day = w.day;


--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------
--------------------------------------------------------------

