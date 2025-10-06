-- 1. Listado completo uniendo cualitativos y cuantitativos
SELECT c.id, c.Provincia, c.Zona, c.Título, q.PrecioActual, q.PrecioAnterior
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id;

-- 2. Precio promedio Madrid
SELECT c.Provincia, AVG(q.PrecioActual) AS PrecioMedio
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
GROUP BY c.Provincia;

-- 3. Zonas más caras (TOP 5)
SELECT c.Zona, AVG(q.PrecioActual) AS PrecioMedio
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
GROUP BY c.Zona
ORDER BY PrecioMedio DESC
LIMIT 5;

-- 4. Evolución del precio (diferencia entre actual y anterior)
SELECT c.id, c.Provincia, c.Zona,
       q.PrecioAnterior, q.PrecioActual,
       (q.PrecioActual - q.PrecioAnterior) AS Variación
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id;

-- 5. Viviendas con ascensor y su precio medio
SELECT c.Ascensor, AVG(q.PrecioActual) AS PrecioMedio
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
GROUP BY c.Ascensor;

-- 6. Precio promedio por número de habitaciones
SELECT c.Habitaciones, AVG(q.PrecioActual) AS PrecioMedio
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
GROUP BY c.Habitaciones
ORDER BY c.Habitaciones;

-- 7. Precio promedio por tipo de vivienda
SELECT c.`Tipo de vivienda`, AVG(q.PrecioActual) AS PrecioMedio
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
GROUP BY c.`Tipo de vivienda`;

-- 8. Top 10 viviendas más caras
SELECT c.id, c.Título, c.Provincia, q.PrecioActual
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
ORDER BY q.PrecioActual DESC
LIMIT 10;

-- 9. Top 10 viviendas más baratas
SELECT c.id, c.Título, c.Provincia, q.PrecioActual
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
ORDER BY q.PrecioActual ASC
LIMIT 10;

-- 10. Zonas con mayor número de viviendas listadas
SELECT c.Zona, COUNT(*) AS TotalViviendas
FROM d_cualitativos c
GROUP BY c.Zona
ORDER BY TotalViviendas DESC;

-- 11. Zonas con precio promedio más alto
SELECT Provincia, Zona, PrecioMedio
FROM (
    SELECT c.Provincia, c.Zona, AVG(q.PrecioActual) AS PrecioMedio
    FROM d_cualitativos c
    JOIN d_cuantitativos q ON c.id = q.id
    GROUP BY c.Provincia, c.Zona
) t
ORDER BY PrecioMedio DESC
LIMIT 10;

-- 12. Metros cuadrados promedio por zona
SELECT c.Zona, AVG(c.Metros) AS MetrosMedios
FROM d_cualitativos c
GROUP BY c.Zona;

-- 13. Relación precio/metro cuadrado por provincia
SELECT c.Zona, AVG(q.PrecioActual / c.Metros) AS PrecioPorMetro
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
WHERE c.Metros > 0
GROUP BY c.Zona
ORDER BY PrecioPorMetro DESC;

-- 14. Viviendas con mayor incremento de precio
SELECT c.id, c.Título, c.Provincia, q.PrecioAnterior, q.PrecioActual,
       (q.PrecioActual - q.PrecioAnterior) AS Incremento
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
ORDER BY Incremento DESC
LIMIT 10;

-- 15. Viviendas con mayor reducción de precio
SELECT c.id, c.Título, c.Provincia, q.PrecioAnterior, q.PrecioActual,
       (q.PrecioAnterior - q.PrecioActual) AS Reducción
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
WHERE q.PrecioAnterior > q.PrecioActual
ORDER BY Reducción DESC
LIMIT 10;

-- 16. Precio medio de alquiler vs venta
SELECT AVG(q.PrecioActual) AS PrecioVentaMedio,
       AVG(q.PrecioAlquiler) AS PrecioAlquilerMedio
FROM d_cuantitativos q;

-- 17. Zonas con más viviendas en alquiler (PrecioAlquiler > 0)
SELECT c.Zona, COUNT(*) AS TotalEnAlquiler
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
WHERE q.PrecioAlquiler > 0
GROUP BY c.Zona
ORDER BY TotalEnAlquiler DESC;

-- 18. Viviendas por rango de precio
SELECT q.TramosPrecios, COUNT(*) AS TotalViviendas
FROM d_cuantitativos q
GROUP BY q.TramosPrecios
ORDER BY TotalViviendas DESC;

-- 19. Viviendas por encima del precio medio de su zona
SELECT c.id, c.Título, c.Zona, q.PrecioActual
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
WHERE q.PrecioActual > (
    SELECT AVG(q2.PrecioActual)
    FROM d_cualitativos c2
    JOIN d_cuantitativos q2 ON c2.id = q2.id
    WHERE c2.Zona = c.Zona
);

-- 20. Precio medio según número de habitaciones
SELECT c.Habitaciones,
       COUNT(*) AS TotalViviendas,
       AVG(q.PrecioActual) AS PrecioMedio,
       MIN(q.PrecioActual) AS PrecioMinimo,
       MAX(q.PrecioActual) AS PrecioMaximo
FROM d_cualitativos c
JOIN d_cuantitativos q ON c.id = q.id
GROUP BY c.Habitaciones
ORDER BY c.Habitaciones;





