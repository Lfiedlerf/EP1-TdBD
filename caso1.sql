CREATE OR REPLACE PROCEDURE consulta_camiones_web IS
    CURSOR c_camiones IS
        SELECT 
            c.nro_patente as nro_patente,
            t.nombre_tipo_camion as tipo_camion,
            m.id_marca as marca,
            c.anio as anio_fabricacion,
            c.valor_arriendo_dia as valor_arriendo_dia,
            c.valor_garantia_dia as valor_garantia_dia,
            (NVL(c.valor_arriendo_dia,0) + NVL(c.valor_garantia_dia,0)) AS valor_total,
            e.pnombre_emp || ' ' || e.snombre_emp || ' ' || 
            e.appaterno_emp || ' ' || e.apmaterno_emp AS nombre_completo,
            e.celular_emp as celular_encargado
        FROM camion c
        JOIN empleado e ON c.numrun_emp = e.numrun_emp
        JOIN tipo_camion t ON c.id_tipo_camion = t.id_tipo_camion
        JOIN marca m ON c.id_marca = m.id_marca
        ORDER BY t.nombre_tipo_camion, c.valor_arriendo_dia DESC, 
                 c.valor_garantia_dia ASC, c.nro_patente ASC;
    
    v_camion c_camiones%ROWTYPE;
BEGIN
    -- Encabezado de la tabla
    DBMS_OUTPUT.PUT_LINE(
        RPAD('PATENTE', 10) || ' ' ||
        RPAD('TIPO CAMION', 20) || ' ' ||
        RPAD('MARCA', 6) || ' ' ||
        RPAD('AÑO', 6) || ' ' ||
        RPAD('ARRIENDO', 10) || ' ' ||
        RPAD('GARANTIA', 10) || ' ' ||
        RPAD('TOTAL', 10) || ' ' ||
        RPAD('NOMBRE COMPLETO', 40) || ' ' ||
        'CELULAR'
    );
    DBMS_OUTPUT.PUT_LINE(
        RPAD('-', 10, '-') || ' ' ||
        RPAD('-', 20, '-') || ' ' ||
        RPAD('-', 6, '-') || ' ' ||
        RPAD('-', 6, '-') || ' ' ||
        RPAD('-', 10, '-') || ' ' ||
        RPAD('-', 10, '-') || ' ' ||
        RPAD('-', 10, '-') || ' ' ||
        RPAD('-', 40, '-') || ' ' ||
        RPAD('-', 12, '-')
    );
    
    OPEN c_camiones;
    LOOP
        FETCH c_camiones INTO v_camion;
        EXIT WHEN c_camiones%NOTFOUND;
        
        -- Imprimir cada fila con formato
        DBMS_OUTPUT.PUT_LINE(
            RPAD(v_camion.nro_patente, 10) || ' ' ||
            RPAD(v_camion.tipo_camion, 20) || ' ' ||
            RPAD(v_camion.marca, 6) || ' ' ||
            RPAD(v_camion.anio_fabricacion, 6) || ' ' ||
            RPAD(NVL(TO_CHAR(v_camion.valor_arriendo_dia), 'N/A'), 10) || ' ' ||
            RPAD(NVL(TO_CHAR(v_camion.valor_garantia_dia), 'N/A'), 10) || ' ' ||
            RPAD(NVL(TO_CHAR(v_camion.valor_total), 'N/A'), 10) || ' ' ||
            RPAD(v_camion.nombre_completo, 40) || ' ' ||
            v_camion.celular_encargado
        );
    END LOOP;
    CLOSE c_camiones;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No se encontraron camiones.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END consulta_camiones_web;
/

BEGIN
    consulta_camiones_web;
END;