-- Autor: Milovan Caniullan (https://github.com/e3x0o)
-- =====================================================================
-- ARCHIVO 08: perfil de cliente de mayor riesgo
-- =====================================================================
--
-- PARA QUÉ SIRVE
-- Responde: si se juntan los tres factores encontrados, cuánto sube el churn?
-- Perfil de riesgo = contrato mensual + cheque electrónico + 12 meses o menos de
-- antigüedad. El CTE (WITH) etiqueta a cada cliente y luego se calcula el churn por etiqueta.

WITH segmentos AS (
    SELECT
        CASE
            WHEN contract = 'Month-to-month'
             AND payment_method = 'Electronic check'
             AND tenure <= 12
            THEN 'Perfil de riesgo'
            ELSE 'Resto de clientes'
        END AS segmento,
        churn
    FROM clientes
)
SELECT
    segmento,
    COUNT(*) AS clientes,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS se_fueron,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 1) AS tasa_churn_pct
FROM segmentos
GROUP BY segmento
ORDER BY tasa_churn_pct DESC;

-- RESULTADOS
--   Perfil de riesgo:   954 clientes |  602 se fueron | 63.1%
--   Resto de clientes: 6089 clientes | 1267 se fueron | 20.8%
--
-- CONCLUSIÓN
-- El perfil de riesgo es el 13.5% de la base pero explica cerca de un tercio de las bajas
-- (602 de 1869), con un churn tres veces mayor que el resto. Es el grupo donde más rinde
-- concentrar acciones de retención.
