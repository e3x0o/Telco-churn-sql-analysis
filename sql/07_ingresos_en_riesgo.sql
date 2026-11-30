-- Autor: Milovan Caniullan (https://github.com/e3x0o)
-- =====================================================================
-- ARCHIVO 07: ingreso mensual asociado al churn
-- =====================================================================
--
-- PARA QUÉ SIRVE
-- Responde: cuánto dinero representa el churn, más allá de contar clientes?
-- SUM(SUM(...)) OVER () es una función de ventana: suma los totales de los dos grupos
-- (Yes y No) para obtener el total general y calcular el porcentaje de cada uno.
-- El ingreso es el cargo mensual (monthly_charges).

SELECT
    churn,
    COUNT(*) AS clientes,
    ROUND(SUM(monthly_charges), 2) AS ingreso_mensual,
    ROUND(AVG(monthly_charges), 2) AS cargo_promedio,
    ROUND(100.0 * SUM(monthly_charges) / SUM(SUM(monthly_charges)) OVER (), 1) AS pct_del_ingreso
FROM clientes
GROUP BY churn;

-- RESULTADOS
--   No:  5174 clientes | 316985.75 | cargo promedio 61.27 | 69.5% del ingreso
--   Yes: 1869 clientes | 139130.85 | cargo promedio 74.44 | 30.5% del ingreso
--
-- CONCLUSIÓN
-- Los clientes que se fueron pagaban más que los que se quedaron (74.44 contra 61.27 al
-- mes). Por eso perder el 26.5% de los clientes equivale a perder el 30.5% del ingreso
-- mensual: el churn pesa más en dinero que en cantidad de clientes.
