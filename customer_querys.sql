


USE practica;
GO

-- Para ver todos los datos de los clientes
SELECT * FROM Customer;


--1 primera consulta
SELECT * 
FROM Customer
WHERE country = 'china';


--2 segunda consulta
SELECT firstName, lastName, city, phone1, phone2, credit
FROM Customer
WHERE credit > 1500
ORDER BY credit ASC;


--3 tercera consulta
SELECT customerId, firstName, lastName, company, phone1, phone2 
FROM Customer 
WHERE phone1 LIKE '([0-9][0-9][0-9])[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]'
  AND phone2 LIKE '([0-9][0-9][0-9])[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]';


--4 cuarta consulta
SELECT TOP 1 WITH TIES * 
FROM Customer 
WHERE country = 'United States of America' 
ORDER BY credit ASC;

--5 consulta
SELECT lastName, firstName 
FROM Customer 
WHERE country IN ('Argentina', 'Bolivia') 
  AND credit <= 14000 
ORDER BY lastName, firstName;


--6 consulta
SELECT customerId, firstName, lastName, company, phone1, phone2, subscriptionDate
FROM Customer 
WHERE YEAR(subscriptionDate) = 2020 
  AND DATEPART(QUARTER, subscriptionDate) IN (3, 4)
ORDER BY subscriptionDate DESC;


--7 consulta
SELECT * 
FROM Customer 
WHERE subscriptionDate >= DATEADD(YEAR, -3, GETDATE());


--8 consulta
SELECT TOP 1 WITH TIES * 
FROM Customer 
ORDER BY LEN(company) DESC;


--9 consulta
SELECT * 
FROM Customer 
WHERE customerId LIKE '05%' OR customerId LIKE '%05';


--10 consulta
SELECT * 
FROM Customer 
WHERE LEN(firstName) = LEN(lastName);



--11 consulta
SELECT customerId, firstName, lastName, company, city, country, phone1, phone2, email, credit,
    CASE 
        WHEN credit BETWEEN 5000 AND 8000 THEN 'Alpha'
        WHEN credit BETWEEN 8001 AND 10000 THEN 'Beta'
        WHEN credit BETWEEN 10001 AND 12000 THEN 'Advanced'
        WHEN credit BETWEEN 12001 AND 14000 THEN 'Gold'
        WHEN credit BETWEEN 14001 AND 16000 THEN 'Luxury'
        ELSE 'Fuera de rango' 
    END AS Clasificacion
FROM Customer;



--12 consulta
SELECT * 
FROM Customer 
WHERE (country = 'Panama' AND credit BETWEEN 10000 AND 12000)
   OR (country = 'France' AND credit >= 15000);



--13 consulta
SELECT * 
FROM Customer 
WHERE country LIKE '[AEIOU]%';




--14 consulta
SELECT * 
FROM Customer 
WHERE LEFT(city, 1) = LEFT(country, 1)
ORDER BY country, city;


--15 consulta
SELECT COUNT(DISTINCT country) AS CantidadPaises 
FROM Customer;

--16 consulta
SELECT * 
FROM Customer 
WHERE (email LIKE '%.com' OR email LIKE '%.net' OR email LIKE '%.info') 
  AND credit >= 12000;


--17 consulta
SELECT lastName, firstName, 
    CASE 
        WHEN LEN(ISNULL(phone1, '')) >= LEN(ISNULL(phone2, '')) THEN phone1 
        ELSE phone2 
    END AS TelefonoMasLargo
FROM Customer;

--18 consulta
SELECT * 
FROM Customer 
WHERE (
        (YEAR(subscriptionDate) = 2020 AND MONTH(subscriptionDate) IN (1, 3, 6, 8)) OR 
        (YEAR(subscriptionDate) = 2021 AND MONTH(subscriptionDate) IN (1, 2, 7, 12))
      )
  AND credit > 15000;


--19 consulta
SELECT UPPER(customerId) AS customerId, UPPER(lastName) AS lastName, UPPER(firstName) AS firstName 
FROM Customer 
WHERE country = 'Switzerland' 
  AND city NOT LIKE '%East%';


--20 consulta
SELECT DISTINCT SUBSTRING(email, CHARINDEX('@', email) + 1, LEN(email)) AS Dominio
FROM Customer
WHERE email IS NOT NULL;











