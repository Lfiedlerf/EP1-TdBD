# Proyecto Truck Rental – Evaluación Parcial N°1  
**Asignatura:** Taller de Bases de Datos  
**Escuela de Informática y Telecomunicaciones - Instituo Profesional DuocUC**  
**Equipo:** Melquiades Ramos, Luis Fiedler, Cristóbal Godoy  

---

## 📌 Descripción del Proyecto
Este proyecto corresponde a la **Evaluación Parcial N°1** de la asignatura Taller de Bases de Datos.  
Se desarrolla sobre el caso **Truck Rental**, empresa dedicada al arriendo de camiones, con el objetivo de **automatizar procesos críticos en Oracle PL/SQL** y generar información relevante para la toma de decisiones.

---

## 🎯 Objetivos
- Unificar información técnica y de negocio de la flota de camiones.  
- Generar informes mensuales de arriendos y bonificaciones.  
- Automatizar la actualización de tarifas anuales en base a la demanda real.  
- Aplicar conceptos de **cursores, RECORD, VARRAY, excepciones, procedimientos almacenados y control transaccional**.  

---

## 🛠️ Soluciones Implementadas

### Caso 1 – Consulta de Camiones (`consulta_camiones_web`)
- Cursor explícito para recorrer camiones y empleados.  
- Reporte tabular consolidado con **DBMS_OUTPUT**.  
- Incluye datos técnicos (marca, tipo, año, valores) y comerciales (encargado de arriendo).  

### Caso 2 – Informe de Bonificaciones
- Procedimientos: `forzar_ejecucion_informe` y `probar_mes_especifico`.  
- Permiten procesar un mes específico o detectar automáticamente el último mes con datos.  
- Calculan número de arriendos y empleados activos.  
- Integración con procedimiento `generar_informe_bonificacion`.  

### Caso 3 – Informe Anual y Actualización de Tarifas
- Procedimiento: `generar_informe_anual`.  
- Cuenta arriendos por camión en un año.  
- Aplica regla de negocio para ajustar tarifas:  
  - ≥20 arriendos: +15%  
  - 10–19 arriendos: +10%  
  - <10 arriendos: +5%  
- Actualiza automáticamente la tabla **Camion** con `COMMIT`.  
- Incluye rollback posible a través de tabla de respaldo `camion_backup`.  

---

## 🔑 Aspectos Técnicos
- Uso de **cursores explícitos** con y sin parámetros.  
- Implementación de **tipos compuestos (RECORD, VARRAY)**.  
- Control de excepciones: predefinidas y definidas por usuario.  
- Procedimientos almacenados con **control transaccional (COMMIT/ROLLBACK)**.  
- Buenas prácticas: modularidad, trazabilidad e idempotencia.  

---

## 📊 Impacto del Proyecto
- Información integrada para gestión de flota.  
- Bonificaciones y comisiones calculadas automáticamente y con trazabilidad.  
- Ajuste dinámico de tarifas basado en demanda real.  
- Reducción de errores manuales y tiempos administrativos.  

---

## 🚀 Próximos Pasos
- Agrupar lógica en **Packages** (`pkg_tr_reportes`, `pkg_tr_tarifas`).  
- Automatizar ejecución con **DBMS_SCHEDULER**.  
- Implementar **Triggers de auditoría** para control de multas y devoluciones.  
- Extender integración con **BI/Analytics**.  

---

