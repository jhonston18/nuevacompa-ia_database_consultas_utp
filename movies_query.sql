
USE practica
go

select * from Movie



--1 consulta
SELECT movieId, title, [classification],
    CASE [classification]
        WHEN 'G' THEN 'Apta para todos'
        WHEN 'NC17' THEN 'Mayores de 17 años'
        WHEN 'R' THEN 'Menores deben estar acompañados de adultos'
        WHEN 'NR' THEN 'Clasificación no establecida'
        WHEN 'PG-13' THEN 'Mayores de 13 años'
        WHEN 'PG' THEN 'Se sugiere guía paterna'
    END AS DescripcionClasificacion
FROM Movie 
WHERE genre LIKE '%Drama%' OR genre LIKE '%Comedy%';



--2 consulta
SELECT * 
FROM Movie 
WHERE directors LIKE '%George Lucas%' 
  AND [cast] LIKE '%Harrison Ford%';


--3consulta
SELECT TOP 100 WITH TIES * 
FROM Movie 
ORDER BY audienceCount DESC;



--4 consulta
SELECT * 
FROM Movie 
WHERE rating >= 60 
  AND [classification] IN ('R', 'NR');


--5 consulta
SELECT TOP 25 WITH TIES * 
FROM Movie 
WHERE audienceCount >= 10000 
ORDER BY rating DESC;



--6 consulta
SELECT * 
FROM Movie 
WHERE genre LIKE '%Drama%' 
  AND genre NOT LIKE '%Science Fiction%';




--7 consulta
SELECT * 
FROM Movie 
WHERE [cast] LIKE '%Jackie Chan%' 
ORDER BY audienceCount DESC, rating DESC;




--8 consulta
SELECT title, inTheatersDate, onStreamingDate,
       DATEDIFF(DAY, inTheatersDate, onStreamingDate) AS DiasTranscurridos
FROM Movie
WHERE inTheatersDate IS NOT NULL AND onStreamingDate IS NOT NULL;



--9 consulta
SELECT * 
FROM Movie 
WHERE studio = 'Warner Bros. Pictures' 
  AND rating BETWEEN 60 AND 70;



--10 consulta
SELECT * 
FROM Movie 
WHERE (genre LIKE '%Drama%' OR genre LIKE '%Romance%' OR genre LIKE '%Comedy%')
  AND [classification] = 'G';




--11 consulta
SELECT * 
FROM Movie 
WHERE inTheatersDate IS NULL 
  AND onStreamingDate IS NOT NULL;


--12 consulta
SELECT title, [classification], 
       [minutes] / 60 AS Horas, 
       [minutes] % 60 AS Minutos
FROM Movie 
WHERE inTheatersDate >= '2015-07-01';



--13 consulta
SELECT TOP 10 * 
FROM Movie 
WHERE genre LIKE '%Documentary%' 
ORDER BY audienceCount DESC, rating DESC;




--14 consulta
SELECT * 
FROM Movie 
WHERE directors IS NULL 
  AND writers IS NULL;




--15 consulta
SELECT title, genre, [minutes], rating, audienceCount,
       LEN([cast]) - LEN(REPLACE([cast], ',', '')) + 1 AS NumeroActores
FROM Movie 
WHERE studio = 'MGM' 
  AND [cast] IS NOT NULL;


--16 consulta
SELECT COUNT(DISTINCT studio) AS CantidadEstudios 
FROM Movie;



--17 consulta
SELECT * 
FROM Movie 
WHERE genre = 'Comedy' 
  AND [cast] LIKE '%Adam Sandler%';



--18 consulta
SELECT title, inTheatersDate,
       DATEDIFF(YEAR, inTheatersDate, GETDATE()) AS AniosTranscurridos
FROM Movie
WHERE inTheatersDate IS NOT NULL;



--19 consulta
SELECT title, directors, rating, audienceCount 
FROM Movie 
WHERE directors = writers 
  AND directors NOT LIKE '%,%'
ORDER BY directors ASC, audienceCount DESC, rating DESC;




--20 consulta
SELECT TOP 1 * 
FROM Movie 
WHERE title LIKE '%Alien%' 
  AND directors LIKE '%Ridley Scott%'
ORDER BY inTheatersDate ASC;








