


USE NuevaCompañia

SELECT *
FROM Empleado



--1 Mostrar cuántos empleados hay por departamento.

SELECT numero_Dep, COUNT(*) AS emp_por_dep
FROM Empleado
GROUP BY numero_Dep


-- 2 Mostrar el salario promedio por departamento.
SELECT numero_Dep, AVG(salario_Emp) as salary_by_Dep
FROM Empleado
GROUP BY numero_Dep

-- 3 Mostrar el salario máximo por departamento.
SELECT numero_Dep, MAX(salario_Emp) AS salary_by_apart
FROM Empleado
GROUP BY numero_Dep 


-- 4 Mostrar el salario mínimo por departamento.
SELECT numero_Dep, MIN(salario_Emp) as salary_min
FROM Empleado
GROUP BY numero_Dep

--5 Mostrar departamentos que tengan más de 100 empleados.
SELECT numero_Dep, nombre_Dep, NumeroEmp_Dep
FROM Departamento
WHERE NumeroEmp_Dep > 100
--usando GROP BY. ESTO ES MEJOR
SELECT numero_Dep, COUNT(*) as num_Emp
FROM Empleado
GROUP BY numero_Dep
HAVING COUNT(*) > 100


--6 Mostrar departamentos cuyo salario promedio sea mayor a 3500.
SELECT numero_Dep, salario_Emp
FROM Empleado
WHERE salario_Emp > 3500
ORDER BY salario_Emp ASC

SELECT numero_Dep, AVG(salario_Emp)
FROM Empleado
GROUP BY numero_Dep
HAVING AVG(salario_Emp) > 3500


-- 7 Mostrar cuántos empleados tienen el mismo apellido paterno

SELECT apellidoPat_Emp, COUNT(*) as num_Emp
FROM Empleado 
GROUP BY apellidoPat_Emp



-- 8 Mostrar únicamente los apellidos repetidos.
SELECT COUNT(*) as num_apell, apellidoPat_Emp
FROM Empleado
GROUP BY apellidoPat_Emp
HAVING (COUNT(*) > 1)
-- lo que pasa es de la tabla Empleado quiero que agrupes por el apellido paterno, donde de la agrupacion
--quiero que tomes cada uno de estos grupos y de estos grupos quiero que me cuentes cada fila igual, 
-- y quiero que de esta fila me cuentes solo los valores que se repiten mas de 1 vez. al final quiero que me muestres la cuenta
-- de las filas que se repiten y que lo almacenes en una columna llamada num_apell

-- 9 Mostrar el total de salarios pagados por departamento.
SELECT numero_Dep, SUM(salario_Emp) as total_salary
FROM Empleado
GROUP BY numero_Dep
ORDER BY SUM(salario_Emp) DESC

SELECT numero_Dep, COUNT(*) as emp_totales
FROM Empleado
GROUP BY numero_Dep


--10 Mostrar departamentos donde el salario máximo sea mayor a 6000.


SELECT numero_Dep, MAX(salario_Emp) as salary_mayor_6000
FROM Empleado
GROUP BY numero_Dep
HAVING MAX(salario_Emp) > 6000

SELECT salario_Emp
FROM Empleado
ORDER BY salario_Emp DESC























