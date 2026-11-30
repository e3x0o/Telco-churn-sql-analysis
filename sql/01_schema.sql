-- Autor: Milovan Caniullan (https://github.com/e3x0o)
-- =====================================================================
-- ARCHIVO 01: creación de la tabla
-- =====================================================================
--
-- PARA QUÉ SIRVE
-- Crea la tabla "clientes" en la base de datos "telco". Cada fila es un cliente de una
-- empresa de telecomunicaciones, con los servicios que contrató, su contrato, sus cargos
-- y si se fue (churn) o no.
--
-- NOTA DE DISEÑO
-- total_charges se declara como TEXT porque el archivo original trae 11 clientes recién
-- registrados (tenure = 0) con ese campo en blanco. Si fuera NUMERIC, la carga fallaría.
-- Se convierte a número más adelante, cuando se necesita.

CREATE TABLE clientes (
    customer_id        TEXT PRIMARY KEY,
    gender             TEXT,
    senior_citizen     INT,
    partner            TEXT,
    dependents         TEXT,
    tenure             INT,
    phone_service      TEXT,
    multiple_lines     TEXT,
    internet_service   TEXT,
    online_security    TEXT,
    online_backup      TEXT,
    device_protection  TEXT,
    tech_support       TEXT,
    streaming_tv       TEXT,
    streaming_movies   TEXT,
    contract           TEXT,
    paperless_billing  TEXT,
    payment_method     TEXT,
    monthly_charges    NUMERIC(8,2),
    total_charges      TEXT,
    churn              TEXT
);

-- Carga del CSV (opción por línea de comandos, equivalente a Import/Export de pgAdmin):
-- \copy clientes FROM 'data/telco.csv' WITH (FORMAT csv, HEADER true)
