-- Autor: Milovan Caniullan (https://github.com/e3x0o)
-- =====================================================================
-- ARCHIVO 03: churn según el tipo de contrato
-- =====================================================================
--
-- PARA QUÉ SIRVE
-- Responde: los clientes con contrato mensual se van más que los de contrato largo?
-- Churn = porcentaje de clientes con churn = 'Yes'. El promedio general es 26,5%
-- (1869 de 7043 clientes).

SELECT
    contract AS contrato,
    COUNT(*) AS clientes,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS se_fueron,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 1) AS tasa_churn_pct
FROM clientes
GROUP BY contract
ORDER BY tasa_churn_pct DESC;

-- RESULTADOS
--   Month-to-month: 3875 clientes | 1655 se fueron | 42.7%
--   One year:       1473 clientes |  166 se fueron | 11.3%
--   Two year:       1695 clientes |   48 se fueron |  2.8%
--
-- CONCLUSIÓN
-- El contrato mensual tiene un churn unas 15 veces mayor que el de 2 años y concentra
-- cerca de 9 de cada 10 de todas las bajas (1655 de 1869). El tipo de contrato es la señal
-- más fuerte para anticipar que un cliente se va.
