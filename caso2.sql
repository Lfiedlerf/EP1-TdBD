-- Procedimiento principal
CREATE OR REPLACE PROCEDURE forzar_ejecucion_informe (
    p_mes  IN NUMBER DEFAULT NULL,
    p_anio IN NUMBER DEFAULT NULL
) IS
    v_mes NUMBER;
    v_anio NUMBER;
    v_total_arriendos NUMBER;
    v_total_empleados NUMBER;
BEGIN
    -- Si no se pasan parámetros, obtener último mes con datos
    IF p_mes IS NULL OR p_anio IS NULL THEN
        SELECT EXTRACT(MONTH FROM fecha_ini_arriendo),
               EXTRACT(YEAR FROM fecha_ini_arriendo)
        INTO v_mes, v_anio
        FROM arriendo_camion
        ORDER BY fecha_ini_arriendo DESC
        FETCH FIRST 1 ROWS ONLY;
    ELSE
        v_mes := p_mes;
        v_anio := p_anio;
    END IF;

    -- Cantidad de arriendos
    SELECT COUNT(*)
    INTO v_total_arriendos
    FROM arriendo_camion
    WHERE EXTRACT(MONTH FROM fecha_ini_arriendo) = v_mes
      AND EXTRACT(YEAR FROM fecha_ini_arriendo) = v_anio;

    -- Cantidad de empleados con arriendos
    SELECT COUNT(DISTINCT e.numrun_emp)
    INTO v_total_empleados
    FROM empleado e
    JOIN camion c ON e.numrun_emp = c.numrun_emp
    JOIN arriendo_camion ac ON c.nro_patente = ac.nro_patente
    WHERE EXTRACT(MONTH FROM ac.fecha_ini_arriendo) = v_mes
      AND EXTRACT(YEAR FROM ac.fecha_ini_arriendo) = v_anio;

    DBMS_OUTPUT.PUT_LINE('=== EJECUCIÓN FORZADA DEL INFORME ===');
    DBMS_OUTPUT.PUT_LINE('Mes/Año: ' || v_mes || '/' || v_anio);
    DBMS_OUTPUT.PUT_LINE('Arriendos: ' || v_total_arriendos);
    DBMS_OUTPUT.PUT_LINE('Empleados con arriendos: ' || v_total_empleados);

    IF v_total_arriendos = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No hay datos en ' || v_mes || '/' || v_anio);
        RETURN;
    END IF;

    -- Llamada a informe de bonificación
    generar_informe_bonificacion(v_mes, v_anio);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en forzar_ejecucion_informe: ' || SQLERRM);
END forzar_ejecucion_informe;
/

-- Procedimiento auxiliar
CREATE OR REPLACE PROCEDURE probar_mes_especifico (
    p_mes  IN NUMBER,
    p_anio IN NUMBER
) IS
    v_total_arriendos NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_total_arriendos
    FROM arriendo_camion
    WHERE EXTRACT(MONTH FROM fecha_ini_arriendo) = p_mes
      AND EXTRACT(YEAR FROM fecha_ini_arriendo) = p_anio;

    DBMS_OUTPUT.PUT_LINE('=== PRUEBA MES ESPECÍFICO ===');
    DBMS_OUTPUT.PUT_LINE('Mes: ' || p_mes || ' - Año: ' || p_anio);
    DBMS_OUTPUT.PUT_LINE('Total arriendos: ' || v_total_arriendos);

    IF v_total_arriendos > 0 THEN
        generar_informe_bonificacion(p_mes, p_anio);
    ELSE
        DBMS_OUTPUT.PUT_LINE('No hay datos disponibles.');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en probar_mes_especifico: ' || SQLERRM);
END probar_mes_especifico;
/

-- Ejemplo de ejecución
BEGIN
    probar_mes_especifico(4, 2024);
END;
/
