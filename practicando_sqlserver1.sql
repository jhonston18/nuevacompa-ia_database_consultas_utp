
USE NuevaCompañia



--1 Mostrar todos los empleados

SELECT *
FROM Empleado


--2 Mostrar únicamente: nombres, apellidos, salario de todos los empleados.

SELECT nombre_Emp, apellidoMat_Emp, apellidoPat_Emp, salario_Emp
FROM Empleado

--3 Mostrar los empleados cuyo salario sea mayor a 4000.
SELECT e.salario_Emp
FROM Empleado as e
WHERE e.salario_Emp > 4000


--4 Mostrar los empleados que pertenezcan al departamento 5.

SELECT e.nombre_Emp, e.numero_Dep
FROM Empleado as e
WHERE e.numero_Dep = 5


--5 Mostrar los empleados cuyo apellido sea "Ramirez".

SELECT e.nombre_Emp, e.apellidoPat_Emp
FROM Empleado as e
WHERE e.apellidoPat_Emp = 'Ramirez'


--6 Mostrar empleados con salario entre 3000 y 5000.

SELECT e.nombre_Emp, e.salario_Emp
FROM Empleado as e
WHERE e.salario_Emp BETWEEN 3000 AND 5000
ORDER BY e.salario_Emp DESC

--7 Mostrar empleados ordenados por salario de mayor a menor.

SELECT e.nombre_Emp, e.salario_Emp
FROM Empleado as e
ORDER BY e.salario_Emp DESC

--8 Mostrar únicamente los primeros 10 empleados.

SELECT TOP 10 nombre_Emp -- se coloca el rango que se desea y ademas la columna a mostrar con los 10 tops
FROM Empleado

--solo son 8 problemas











