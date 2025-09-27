-- CASE 3: Informe anual y actualización de tarifas
CREATE OR REPLACE PROCEDURE generar_informe_anual (p_anio IN NUMBER) IS
    CURSOR c_camiones IS
        SELECT c.nro_patente,
               COUNT(ac.nro_patente) AS veces_arrendado
        FROM camion c
        LEFT JOIN arriendo_camion ac 
          ON c.nro_patente = ac.nro_patente
         AND EXTRACT(YEAR FROM ac.fecha_ini_arriendo) = p_anio
        GROUP BY c.nro_patente;

    v_patente camion.nro_patente%TYPE;
    v_veces   NUMBER;
    v_factor  NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== INFORME ANUAL DE ARRIENDOS ' || p_anio || ' ===');
    DBMS_OUTPUT.PUT_LINE(RPAD('PATENTE', 10) || ' ' || RPAD('N° ARRIENDOS', 12));

    FOR rec IN c_camiones LOOP
        v_patente := rec.nro_patente;
        v_veces   := rec.veces_arrendado;

        -- Ejemplo: política de actualización de tarifa
        IF v_veces >= 20 THEN
            v_factor := 1.15;  -- +15% si es muy demandado
        ELSIF v_veces BETWEEN 10 AND 19 THEN
            v_factor := 1.10;  -- +10%
        ELSE
            v_factor := 1.05;  -- +5%
        END IF;

        -- Actualizar valor de arriendo
        UPDATE camion
        SET valor_arriendo_dia = ROUND(valor_arriendo_dia * v_factor)
        WHERE nro_patente = v_patente;

        DBMS_OUTPUT.PUT_LINE(RPAD(v_patente, 10) || ' ' || RPAD(v_veces, 12));
    END LOOP;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Actualización de tarifas completada.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error en generar_informe_anual: ' || SQLERRM);
END generar_informe_anual;
/

-- Ejemplo de ejecución
BEGIN
    generar_informe_anual(2024);
END;
/