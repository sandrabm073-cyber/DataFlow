\# DataFlow

\*\*Sales Data Analysis | Análisis de datos de ventas\*\*



\---



\# English



\## Project Overview



DataFlow is a personal project focused on sales data management and analysis using Python, SQL and PostgreSQL.



The main objective is to develop a relational database, connect it to Python and extract useful business insights through data analysis and visualization.



\## Technologies



\- Python

\- PostgreSQL

\- SQL

\- Psycopg2

\- Python-dotenv

\- Matplotlib

\- Git and GitHub



\## Features



\- Relational database design

\- Primary and foreign key relationships

\- Sales data storage and retrieval

\- SQL queries for data analysis

\- Python connection to PostgreSQL

\- Product information retrieval

\- Sales statistics and analysis

\- Data visualization using Matplotlib

\- Secure credential management using environment variables



\## Data Analysis



The project includes a Python module for analysing sales data.



\### Available analytics



\- Total revenue

\- Total number of customers

\- Orders by status

\- Best-selling product

\- Highest-spending customer

\- Average order value

\- Units sold by category

\- Sales visualization by category



\## Database Structure



| Table | Description |

|---|---|

| customers | Customer information |

| products | Product catalogue |

| orders | Customer orders |

| order\_items | Individual order details |



\## Project Structure



```text

DataFlow/

├── database/

│   ├── schema.sql

│   ├── data.sql

│   └── queries.sql

├── database.py

├── main.py

├── analysis.py

├── requirements.txt

├── .gitignore

├── LICENSE

└── README.md

```



\## Installation



\### 1. Clone the repository



```bash

git clone https://github.com/sandrabm073-cyber/DataFlow.git

cd DataFlow

```



\### 2. Create a virtual environment



```bash

python -m venv .venv

```



\### 3. Install dependencies



```bash

.venv\\Scripts\\python.exe -m pip install -r requirements.txt

```



\### 4. Configure the database



Create a `.env` file in the project root:



```env

DB\_HOST=localhost

DB\_NAME=DataFlow

DB\_USER=postgres

DB\_PASSWORD=your\_password

DB\_PORT=5432

```



Use your own PostgreSQL credentials.



The `.env` file is excluded from version control.



\### 5. Run the application



```bash

.venv\\Scripts\\python.exe main.py

```



\### 6. Run the sales analysis



```bash

.venv\\Scripts\\python.exe analysis.py

```



\## Future Improvements



\- Interactive command-line menu

\- Integration of analytics into the main application

\- Advanced sales analysis

\- Automated sales reports

\- Key performance indicators (KPIs)

\- Automated data processing

\- Graphical user interface



\## Project Status



Currently in development.



\---



\# Español



\## Descripción del proyecto



DataFlow es un proyecto personal centrado en la gestión y el análisis de datos de ventas mediante Python, SQL y PostgreSQL.



El objetivo principal es desarrollar una base de datos relacional, conectarla con Python y extraer información empresarial útil mediante el análisis y la visualización de datos.



\## Tecnologías



\- Python

\- PostgreSQL

\- SQL

\- Psycopg2

\- Python-dotenv

\- Matplotlib

\- Git y GitHub



\## Funcionalidades



\- Diseño de bases de datos relacionales

\- Relaciones mediante claves primarias y foráneas

\- Almacenamiento y consulta de datos de ventas

\- Consultas SQL para el análisis de datos

\- Conexión entre Python y PostgreSQL

\- Consulta de información de productos

\- Estadísticas y análisis de ventas

\- Visualización de datos mediante Matplotlib

\- Gestión segura de credenciales mediante variables de entorno



\## Análisis de datos



El proyecto incluye un módulo de Python para analizar los datos de ventas.



\### Estadísticas disponibles



\- Ingresos totales

\- Número total de clientes

\- Pedidos por estado

\- Producto más vendido

\- Cliente que más dinero ha gastado

\- Precio medio de los pedidos

\- Unidades vendidas por categoría

\- Visualización de ventas por categoría



\## Estructura de la base de datos



| Tabla | Descripción |

|---|---|

| customers | Información de clientes |

| products | Catálogo de productos |

| orders | Pedidos de clientes |

| order\_items | Detalles de cada pedido |



\## Estructura del proyecto



```text

DataFlow/

├── database/

│   ├── schema.sql

│   ├── data.sql

│   └── queries.sql

├── database.py

├── main.py

├── analysis.py

├── requirements.txt

├── .gitignore

├── LICENSE

└── README.md

```



\## Instalación



\### 1. Clonar el repositorio



```bash

git clone https://github.com/sandrabm073-cyber/DataFlow.git

cd DataFlow

```



\### 2. Crear un entorno virtual



```bash

python -m venv .venv

```



\### 3. Instalar las dependencias



```bash

.venv\\Scripts\\python.exe -m pip install -r requirements.txt

```



\### 4. Configurar la base de datos



Crear un archivo `.env` en la raíz del proyecto:



```env

DB\_HOST=localhost

DB\_NAME=DataFlow

DB\_USER=postgres

DB\_PASSWORD=your\_password

DB\_PORT=5432

```



Utiliza tus propias credenciales de PostgreSQL.



El archivo `.env` está excluido del control de versiones.



\### 5. Ejecutar la aplicación



```bash

.venv\\Scripts\\python.exe main.py

```



\### 6. Ejecutar el análisis de ventas



```bash

.venv\\Scripts\\python.exe analysis.py

```



\## Próximas mejoras



\- Menú interactivo en la terminal

\- Integración de los análisis en la aplicación principal

\- Análisis avanzado de ventas

\- Generación automática de informes

\- Indicadores clave de rendimiento (KPIs)

\- Procesamiento automatizado de datos

\- Interfaz gráfica de usuario



\## Estado del proyecto



Actualmente en desarrollo.



\---



\## Author | Autora



Student of Multiplatform Application Development (DAM), with a special interest in databases, programming and data analysis



Estudiante de Desarrollo de Aplicaciones Multiplataforma (DAM), con especial interés en bases de datos, programación y análisis de datos

