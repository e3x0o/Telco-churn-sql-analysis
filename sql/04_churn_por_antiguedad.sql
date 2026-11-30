-- Autor: Milovan Caniullan (https://github.com/e3x0o)
-- =====================================================================
-- ARCHIVO 04: churn según la antigüedad del cliente
-- =====================================================================
--
-- PARA QUÉ SIRVE
-- Responde: se van más los clientes nuevos o los antiguos?
-- tenure son los meses que lleva el cliente. CASE WHEN arma los tramos y el número al
-- inicio del nombre ordena los grupos de menor a mayor antigüedad.

SELECT
    CASE
        WHEN tenure <= 12 THEN '1. 0 a 12 meses'
        WHEN tenure <= 24 THEN '2. 13 a 24 meses'
        WHEN tenure <= 48 THEN '3. 25 a 48 meses'
        ELSE '4. más de 48 meses'
    END AS antiguedad,
    COUNT(*) AS clientes,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS se_fueron,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 1) AS tasa_churn_pct
FROM clientes
GROUP BY 1
ORDER BY 1;

-- RESULTADOS
--   0 a 12 meses:       2186 clientes | 1037 se fueron | 47.4%
--   13 a 24 meses:      1024 clientes |  294 se fueron | 28.7%
--   25 a 48 meses:      1594 clientes |  325 se fueron | 20.4%
--   más de 48 meses:    2239 clientes |  213 se fueron |  9.5%
--
-- CONCLUSIÓN
-- El churn baja a medida que el cliente lleva más tiempo. Los clientes de menos de 12
-- meses son el 31% de la base pero explican cerca del 55% de las bajas (1037 de 1869).
-- El primer año es el período crítico para retenerlos.
