

--consultas de la tabla chesse games
USE practica
GO

select * from ChessGames

--1 consulta
SELECT * 
FROM ChessGames 
WHERE timeIncrement LIKE '%+0';

--2 consulta
SELECT * 
FROM ChessGames 
WHERE whiteId = 'maiden07' OR blackId = 'maiden07';


--3 consulta
SELECT * 
FROM ChessGames 
WHERE (whiteId = 'maiden07' AND winner = 'White') 
   OR (blackId = 'maiden07' AND winner = 'Black');


--4 consulta
SELECT whiteId AS Jugador, whiteRating AS Puntuacion,
    CASE 
        WHEN whiteRating BETWEEN 1500 AND 2000 THEN 'Principiante'
        WHEN whiteRating BETWEEN 2001 AND 2500 THEN 'Intermedio'
        ELSE 'Avanzado'
    END AS Categoria
FROM ChessGames
WHERE whiteRating BETWEEN 1500 AND 3000
UNION
SELECT blackId, blackRating,
    CASE 
        WHEN blackRating BETWEEN 1500 AND 2000 THEN 'Principiante'
        WHEN blackRating BETWEEN 2001 AND 2500 THEN 'Intermedio'
        ELSE 'Avanzado'
    END
FROM ChessGames
WHERE blackRating BETWEEN 1500 AND 3000;


--5 consulta
SELECT * 
FROM ChessGames 
WHERE winner = 'White' 
  AND whiteRating <= blackRating;

--6 consulta
SELECT TOP 10 * 
FROM ChessGames 
WHERE victory_status = 'Mate' 
ORDER BY turns ASC;



--7 consulta
SELECT TOP 1 WITH TIES * 
FROM ChessGames 
ORDER BY turns DESC;


--8 consulta
SELECT * 
FROM ChessGames 
WHERE whiteRating = blackRating;


--9 consulta
SELECT DISTINCT whiteId AS GanadorBlanco
FROM ChessGames 
WHERE winner = 'White' 
  AND opening IN ('Sicilian Defense', 'Queen''s Gambit');


--10 consulta
SELECT * 
FROM ChessGames 
WHERE moves LIKE '%Bb5 a6%';


--11 consulta
SELECT COUNT(DISTINCT UserId) AS TotalUsuarios 
FROM (
    SELECT whiteId AS UserId FROM ChessGames
    UNION
    SELECT blackId FROM ChessGames
) AS Usuarios;


--12 consulta
SELECT * 
FROM ChessGames 
WHERE winner = 'Draw' 
  AND timeIncrement NOT LIKE '%+0';


--13 consulta
SELECT * 
FROM ChessGames 
WHERE (whiteId = 'chesswithmom' AND blackId = 'schoonied') 
   OR (whiteId = 'schoonied' AND blackId = 'chesswithmom');


--14 consulta}
SELECT DISTINCT UserId 
FROM (
    SELECT whiteId AS UserId FROM ChessGames
    UNION
    SELECT blackId FROM ChessGames
) AS Usuarios
WHERE UserId LIKE '%[4-12]%';



--15 consulta
SELECT * 
FROM ChessGames 
WHERE turns % 2 <> 0 
  AND victory_status <> 'Out of time';


--16 consulta
SELECT gameId, turns, victory_status,
    CASE WHEN winner = 'White' THEN whiteId 
         WHEN winner = 'Black' THEN blackId END AS GanadorId,
    CASE WHEN winner = 'White' THEN whiteRating 
         WHEN winner = 'Black' THEN blackRating END AS GanadorRating,
    moves
FROM ChessGames
WHERE openingResponse IS NOT NULL 
  AND openingVariation IS NULL;


--17 consulta
SELECT * 
FROM ChessGames 
WHERE moves NOT LIKE '%O-O%';


--18 consulta
SELECT * 
FROM ChessGames 
WHERE moves LIKE '%O-O%O-O%';


--19 consulta
SELECT * 
FROM ChessGames 
WHERE ABS(whiteRating - blackRating) > 100;


--20 consulta
SELECT moves, COUNT(*) AS CantidadVecesRepetida
FROM ChessGames 
GROUP BY moves 
HAVING COUNT(*) > 1
ORDER BY CantidadVecesRepetida DESC;



