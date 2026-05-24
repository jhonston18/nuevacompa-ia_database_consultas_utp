


SELECT 
    db_name(database_id) AS DatabaseName,
    name AS LogicalName,
    physical_name AS FilePath
FROM sys.master_files;


use master; 
go  

restore database practica from disk = 'C:\practica\practica_bd.bak' with   
move 'practica' to 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER_DEV2025\MSSQL\DATA\practica.mdf',  
move 'practica_log' to 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER_DEV2025\MSSQL\DATA\practica_log.ldf' 
go 


-- ver todos los datos clientes
SELECT * FROM Customer;

-- ver todos los datos partida ajedres
SELECT * FROM ChessGames;

-- Para ver todos los datos pelicula
SELECT * FROM Movie;

