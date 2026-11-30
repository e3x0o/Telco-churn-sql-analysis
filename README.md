# Análisis de churn de clientes de telecomunicaciones con SQL y Python (Telco)

Proyecto de análisis de datos sobre una empresa de telecomunicaciones: se carga el dataset público Telco Customer Churn en PostgreSQL, se responden seis preguntas de negocio con SQL y se visualizan los resultados con Python.

**Autor:** Milovan Caniullan · [GitHub e3x0o](https://github.com/e3x0o)

## Problema

Una empresa de telecomunicaciones pierde clientes todos los meses. *Churn* es el porcentaje de clientes que cancelan el servicio. El objetivo es entender cuántos se van, cuánto ingreso representan y qué tienen en común, para que la empresa pueda actuar antes de perderlos.

## Datos

* **Fuente:** [Telco Customer Churn](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) (Kaggle), un dataset de ejemplo de IBM.
* **Contenido:** 7.043 clientes en un solo archivo CSV, con 21 columnas: servicios contratados, tipo de contrato, método de pago, antigüedad, cargos y si el cliente se fue.
* **El CSV no se incluye en este repositorio.** Se descarga desde Kaggle y se guarda en una carpeta `data/` (ver "Cómo reproducirlo").
* **Licencia de los datos:** revisa los términos vigentes en la página de Kaggle antes de reutilizarlos. Los datos pertenecen a sus autores originales.

## Preguntas y hallazgos

Todas las consultas están en la carpeta `sql`, cada una con su propósito, resultados y conclusión comentados. De los 7.043 clientes se fueron 1.869, es decir un **26,5%**.

### 1. Churn general e ingreso en riesgo (`sql/07_ingresos_en_riesgo.sql`)

![Churn general e ingreso](img/01_churn_general.png)

Los clientes que se fueron pagaban más que los que se quedaron (74,44 contra 61,27 al mes en promedio). Por eso el churn equivale al **30,5% del ingreso mensual**, más que su peso en cantidad de clientes (26,5%).

### 2. Tipo de contrato (`sql/03_churn_por_contrato.sql`)

![Churn por contrato](img/02_churn_por_contrato.png)

Con contrato mensual se va el 42,7% de los clientes, contra 11,3% con contrato de 1 año y 2,8% con contrato de 2 años. El contrato mensual concentra cerca de 9 de cada 10 de todas las bajas.

### 3. Antigüedad (`sql/04_churn_por_antiguedad.sql`)

![Churn por antigüedad](img/03_churn_por_antiguedad.png)

En el primer año se va el 47,4% de los clientes, y el porcentaje baja hasta 9,5% en quienes llevan más de 4 años. Los clientes de menos de 12 meses son el 31% de la base pero explican cerca del 55% de las bajas.

### 4. Soporte técnico (`sql/05_churn_por_internet_y_soporte.sql`)

![Churn por soporte técnico](img/04_churn_por_soporte.png)

Entre clientes con internet, tener soporte técnico se asocia con menos de la mitad de churn: en fibra óptica baja de 49,4% a 22,6%, y en DSL de 27,8% a 9,7%. El grupo más frágil es fibra óptica sin soporte, con 2.230 clientes.

### 5. Método de pago (`sql/06_churn_por_metodo_pago.sql`)

![Churn por método de pago](img/05_churn_por_metodo_pago.png)

Con cheque electrónico se va el 45,3% de los clientes, contra 15,2% a 19,1% en los demás métodos. Es una asociación: es posible que muchos de estos clientes también tengan contrato mensual.

### 6. Perfil de mayor riesgo (`sql/08_perfil_de_riesgo.sql`)

![Perfil de riesgo](img/06_perfil_de_riesgo.png)

Los clientes con contrato mensual, cheque electrónico y 12 meses o menos de antigüedad son el 13,5% de la base (954 clientes) y tienen un churn de **63,1%**, contra 20,8% del resto. Explican cerca de un tercio de todas las bajas.

## Conclusiones

* El contrato mensual y el primer año de vida del cliente son las señales más fuertes de baja.
* El soporte técnico y el pago automático se asocian con menos bajas.
* Los datos sugieren acciones concretas: incentivar el paso a contratos anuales, reforzar el acompañamiento en el primer año, ofrecer soporte técnico a clientes de fibra óptica que no lo tienen y promover el pago automático.

## Calidad de los datos

Antes de analizar se revisó la tabla (`sql/02_calidad_datos.sql`):

* Sin ids de cliente repetidos ni cargos mensuales nulos o en cero.
* La columna `churn` solo trae dos valores: `Yes` y `No`.
* 11 clientes tienen `total_charges` en blanco, y todos tienen antigüedad 0 (recién registrados, aún sin pagos). Por eso esa columna se carga como texto y no se usa en los análisis.

## Estructura del repositorio

```
.
├── sql/
│   ├── 01_schema.sql                      creación de la tabla
│   ├── 02_calidad_datos.sql               revisión de calidad
│   ├── 03_churn_por_contrato.sql
│   ├── 04_churn_por_antiguedad.sql
│   ├── 05_churn_por_internet_y_soporte.sql
│   ├── 06_churn_por_metodo_pago.sql
│   ├── 07_ingresos_en_riesgo.sql
│   └── 08_perfil_de_riesgo.sql
├── notebooks/
│   └── analisis_telco.ipynb               gráficos y hallazgos
├── img/                                   gráficos generados por el notebook
├── requirements.txt
└── README.md
```

## Cómo reproducirlo

1. **Requisitos:** PostgreSQL (probado con la versión 19) y Python 3.
2. **Datos:** descarga el dataset desde Kaggle y guarda el archivo `WA_Fn-UseC_-Telco-Customer-Churn.csv` en una carpeta `data/` dentro del proyecto.
3. **Base de datos:** crea una base llamada `telco`.
4. **Tabla:** ejecuta `sql/01_schema.sql` sobre esa base.
5. **Carga de datos:** desde pgAdmin (clic derecho en la tabla `clientes`, Import/Export Data, formato csv, con encabezado) o con `psql`, ejecutando desde la raíz del proyecto:

```
\copy clientes FROM 'data/WA_Fn-UseC_-Telco-Customer-Churn.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
```

6. **Verificación:** `SELECT COUNT(*) FROM clientes;` debe dar 7.043.
7. **Análisis:** ejecuta las consultas `02` a `08` o abre el notebook.
8. **Notebook:** instala las dependencias con `pip install -r requirements.txt`, abre `notebooks/analisis_telco.ipynb` (por ejemplo en VS Code) y ejecuta las celdas de arriba hacia abajo. La contraseña de PostgreSQL se pide al ejecutar la celda de conexión y no se guarda en el archivo.

## Herramientas

PostgreSQL, SQL (agregaciones, `FILTER`, `CASE`, CTE, funciones de ventana), Python (pandas, SQLAlchemy, matplotlib) y Jupyter en VS Code.

## Limitaciones

* Los hallazgos son asociaciones, no relaciones de causa comprobadas. El contrato, la antigüedad y el método de pago están relacionados entre sí.
* El dataset es una muestra de ejemplo y una sola foto en el tiempo: no incluye fechas, así que no permite medir tendencias ni cuándo se fue cada cliente.
* No se construyó un modelo predictivo, solo un análisis descriptivo con SQL.

## Autor

Milovan Caniullan · [github.com/e3x0o](https://github.com/e3x0o)
