-- Autor: Milovan Caniullan (https://github.com/e3x0o)
-- =====================================================================
-- ARCHIVO 05: churn según internet y soporte técnico
-- =====================================================================
--
-- PARA QUÉ SIRVE
-- Responde: tener soporte técnico reduce las bajas?
-- Solo se consideran clientes con internet (internet_service <> 'No'), porque sin
-- internet el soporte técnico no aplica.

SELECT
    internet_service AS internet,
    tech_support AS soporte_tecnico,
    COUNT(*) AS clientes,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS se_fueron,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / COUNT(*), 1) AS tasa_churn_pct
FROM clientes
WHERE internet_service <> 'No'
GROUP BY internet_service, tech_support
ORDER BY tasa_churn_pct DESC;

-- RESULTADOS
--   Fiber optic, sin soporte: 2230 clientes | 1101 se fueron | 49.4%
--   DSL, sin soporte:         1243 clientes |  345 se fueron | 27.8%
--   Fiber optic, con soporte:  866 clientes |  196 se fueron | 22.6%
--   DSL, con soporte:         1178 clientes |  114 se fueron |  9.7%
--
-- CONCLUSIÓN
-- Con soporte técnico el churn baja a menos de la mitad, en ambos tipos de internet.
-- El grupo más frágil es fibra óptica sin soporte: 2230 clientes y casi la mitad se va.
-- Es una asociación, no prueba que el soporte sea la causa.
