-- Autor: Milovan Caniullan (https://github.com/e3x0o)
-- =====================================================================
-- ARCHIVO 06: churn según el método de pago
-- =====================================================================
--
-- PARA QUÉ SIRVE
-- Responde: hay métodos de pago asociados a más bajas?

SELECT
    payment_method AS metodo_pago,
    COUNT(*) AS clientes,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS se_fueron,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 1) AS tasa_churn_pct
FROM clientes
GROUP BY payment_method
ORDER BY tasa_churn_pct DESC;

-- RESULTADOS
--   Electronic check:           2365 clientes | 1071 se fueron | 45.3%
--   Mailed check:               1612 clientes |  308 se fueron | 19.1%
--   Bank transfer (automatic):  1544 clientes |  258 se fueron | 16.7%
--   Credit card (automatic):    1522 clientes |  232 se fueron | 15.2%
--
-- CONCLUSIÓN
-- Quienes pagan con cheque electrónico se van casi 3 veces más que quienes tienen pago
-- automático y aportan cerca del 57% de las bajas. Cuidado: es posible que muchos de ellos
-- también tengan contrato mensual, y que el factor de fondo sea el contrato.
