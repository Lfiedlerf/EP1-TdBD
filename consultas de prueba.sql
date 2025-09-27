SET SERVEROUTPUT ON SIZE UNLIMITED

-- consulta de prueba 1
BEGIN
  consulta_camiones_web;
END;
/

--consulta de prueba 2
BEGIN
  probar_mes_especifico(4, 2024);
END;
/

-- consulta de prueba 2.1
BEGIN
  forzar_ejecucion_informe; -- sin parámetros
END;
/

-- consulta de prueba 3
-- tarifas actuales
CREATE TABLE camion_backup AS
SELECT nro_patente, valor_arriendo_dia AS valor_arriendo_dia_before
FROM camion;

-- ejecutar
BEGIN
  generar_informe_anual(2024); -- año de prueba
END;
/

-- revisión de cambios
SELECT c.nro_patente,
       b.valor_arriendo_dia_before,
       c.valor_arriendo_dia AS valor_arriendo_dia_after,
       (c.valor_arriendo_dia - b.valor_arriendo_dia_before) AS delta
FROM camion c
JOIN camion_backup b ON c.nro_patente = b.nro_patente
ORDER BY ABS(c.valor_arriendo_dia - b.valor_arriendo_dia_before) DESC;


-- volver al estado previo (sólo en caso de ser necesario)
UPDATE camion c
SET valor_arriendo_dia = (
  SELECT b.valor_arriendo_dia_before
  FROM camion_backup b
  WHERE b.nro_patente = c.nro_patente
);
COMMIT;

-- limpieza del respaldo (utilizar luego de confirmar)
DROP TABLE camion_backup PURGE;

