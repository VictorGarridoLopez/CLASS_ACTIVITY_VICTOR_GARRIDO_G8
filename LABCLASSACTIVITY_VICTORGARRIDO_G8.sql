USE employee_reward;
-- 1 Obtenga todos los empleados.
SELECT * 
FROM employee;

-- 2 Mostrar el nombre y apellido de todos los empleados.
SELECT first_name,last_name 
FROM employee;

-- 3 Muestra todos los valores de la columna “Nombre” usando el alias “Nombre del empleado”

SELECT First_name AS Nombre_del_empleado
FROM employee;

-- 4 Obtener todos los “Apellido” en minúsculas.
SELECT LOWER(last_name) 
FROM employee;

-- 5 Obtener todos los “Apellido” en mayúsculas.
SELECT UPPER(last_name) 
FROM employee;

-- 6 Obtenga un “DEPARTAMENTO” único.
SELECT DISTINCT Department 
FROM employee;

-- 7 Obtenga los primeros 4 caracteres de la columna “FIRST_NAME”.
SELECT substring(First_name, 1, 4) FROM employee;
-- 8 Obtenga la posición de la letra “h” en “John”.
SELECT First_name,
	instr(First_name, "h") AS position_h
	FROM employee
	WHERE First_name = "John";
    
-- 9 Obtenga todos los valores de la columna “FIRST_NAME” después de eliminar el espacio en blanco a la derecha.

SELECT LTRIM(First_name) 
FROM employee;
-- 10 Obtenga todos los valores de la columna “FIRST_NAME” después de eliminar el espacio en blanco de la izquierda.

SELECT RTRIM(First_name) 
FROM employee;

-- 11 ¿Cuántos clientes tienen la letra “a” en su nombre y su apellido no?

SELECT COUNT(First_name) 
FROM employee WHERE First_name LIKE "%a%" AND Last_name NOT LIKE "%a&";

-- 12 Empleados cuya fecha de recompensa es anterior a abril de 2019. Se devuelve una tabla con el nombre y el departamento.
SELECT e.First_name, e.Department
FROM employee e
JOIN reward r ON e.Employee_id = r.Employee_ref_id
WHERE r.date_reward < "2019-04-01";
-- 13 Devuelve en orden descendente el salario promedio por departamento, sin decimales.
SELECT Department, FLOOR(AVG(Salary)) AS salario_promedio FROM employee
GROUP BY Department
ORDER BY salario_promedio DESC;