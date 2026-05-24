

USE NuevaCompañia


--1 Mostrar empleados cuyo salario sea mayor a 3000 y pertenezcan al departamento 5.

SELECT e.nombre_Emp, e.salario_Emp, e.numero_Dep
FROM Empleado as e
WHERE e.salario_Emp > 3000 AND e.numero_Dep = 5



--2 Mostrar empleados cuyo salario sea menor a 2500 o pertenezcan al departamento 2.

SELECT e.nombre_Emp, e.salario_Emp, e.numero_Dep
FROM Empleado as e
WHERE (e.salario_Emp < 2500) OR (e.numero_Dep = 2)


--3 Mostrar empleados cuyo apellido comience con la letra "R".

SELECT e.apellidoPat_Emp, e.nombre_Emp 
FROM Empleado as e
WHERE e.apellidoPat_Emp LIKE 'R%'

--4 Mostrar empleados cuyo nombre termine con "o".

SELECT e.nombre_Emp
FROM Empleado as e
WHERE e.nombre_Emp LIKE '%o'

--5 Mostrar empleados cuyo nombre contenga "an".
SELECT nombre_Emp
FROM Empleado
WHERE nombre_Emp LIKE '%an%'

--6 Mostrar empleados cuyo salario NO esté entre 2000 y 4000.

SELECT nombre_Emp, salario_Emp
FROM Empleado
WHERE NOT (salario_Emp BETWEEN 2000 AND 4000)

--7 Mostrar cuántos empleados existen en la tabla
SELECT COUNT(*) as lenEmpleados
FROM Empleado


--8 Mostrar el salario más alto de todos los empleados.
SELECT MAX(salario_Emp) as salario_maximo
FROM Empleado

--9 Mostrar el salario más bajo
SELECT MIN(salario_Emp) as salario_min
FROM Empleado

--10 Mostrar el salario promedio de los empleados.
SELECT AVG(salario_Emp) as salario_promedio
FROM Empleado


















