-- Autor: Milovan Caniullan (https://github.com/e3x0o)
-- =====================================================================
-- ARCHIVO 02: revisión de calidad de los datos
-- =====================================================================
--
-- PARA QUÉ SIRVE
-- Revisa que la tabla esté sana antes de analizarla: cantidad de filas, ids repetidos,
-- valores en blanco y valores fuera de rango.

SELECT 'filas' AS revision, COUNT(*)::text AS valor FROM clientes
UNION ALL SELECT 'ids_duplicados', (COUNT(*) - COUNT(DISTINCT customer_id))::text FROM clientes
UNION ALL SELECT 'total_en_blanco', COUNT(*)::text FROM clientes WHERE TRIM(total_charges) = '' OR total_charges IS NULL
UNION ALL SELECT 'en_blanco_con_antiguedad_0', COUNT(*)::text FROM clientes WHERE TRIM(total_charges) = '' AND tenure = 0
UNION ALL SELECT 'valores_churn_distintos', COUNT(DISTINCT churn)::text FROM clientes
UNION ALL SELECT 'cargo_mensual_nulo_o_cero', COUNT(*)::text FROM clientes WHERE monthly_charges IS NULL OR monthly_charges <= 0;

-- RESULTADOS
--   filas:                       7043
--   ids_duplicados:              0
--   total_en_blanco:             11
--   en_blanco_con_antiguedad_0:  11
--   valores_churn_distintos:     2 (Yes y No)
--   cargo_mensual_nulo_o_cero:   0
--
-- CONCLUSIÓN
-- Los datos están sanos. Lo único a tratar son 11 clientes con total_charges en blanco, y
-- todos tienen antigüedad 0 (clientes recién registrados que aún no pagan nada). No es un
-- error de carga sino un caso real, por eso la columna se guarda como texto.
