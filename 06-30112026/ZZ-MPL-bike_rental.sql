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

