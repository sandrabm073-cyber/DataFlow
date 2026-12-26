\## DataFlow

\*\*Sales Data Analysis | Análisis de datos de ventas \*\*





\---

\# English



\## Project Overview

DataFlow is a personal Project focused on sales data management and analysis using Python, SQL and PostgreSQL.

The main objective is to develop a relational database, connect it to Python and extract useful information throuh data analysis





\## Technologies

* Python
* PostgreSQL
* SQL
* Psycopg2
* Python-dotenv
* Git and GitHub





\## Features

* Relational database design
* Primary and foreign key relationships
* Sales data storage and retrieval
* SQL queries for data analysis
* Python connection to PostgreSQL
* Product information retrieval
* Secure credential management usign environment variables





\## Database Structure

| Table | Description |

|---|---|

| customers | Customer information |

| products | Product catalogue |

| orders | Customer orders |

| order\_items | Individual order details |





\## Project Structure



'''text

DataFlow/

├── database/

├── database.py

├── main.py

├── requirements.txt

├── .gitignore

├── LICENSE

├── README.md

'''



\## Installation



\### 1. Clone the repository



'''bash

git clone https://github.com/sandrabm073-cyber/DataFlow.git

cd DataFlow

'''





\### 2. Create  a virtual environment



''' bash

python -m venv .venv

'''





\### 3. Install dependencies



''' bash

.venv\\Scripts\\python.exe -m pip install -r requirements.txt

'''





\### 4. Configure the database

Create a '.env' file in the project root:

'''env

DB\_HOST=localhost

DB\_NAME=DataFlow

DB\_USER=postgres

DB\_PASSWORD=your\_password

DB\_PORT=5432

'''



Use your own PostgreSQL credentials.



The '.env' file is excluded from version control.





\### 5. Run the application



''' bash

.venv\\Scripts\\python.exe main.py



'''





\## Future Improvements

* Advanced sales analysis
* Data visualization
* Sales reports
* Key performance indicators (KPIs)
* Automated data processing





\## Project Status



Currently in development





\-----



\# Español



\## Descripción del proyecto



DataFlow es un proyecto personal centrado en la gestión y el análisis de datos de ventas mediante Python, SQL y PostgreSQL



El objetivo principal es desarrollar una base de datos relacional, conectarla con Python y extraer información útil mediante el análisis de datos





\## Tecnologias



* Python
* PostgreSQL
* SQL
* Psycopg2
* Python-dotenv
* Git y GitHub





\## Funcionalidades



* Diseño de bases de datos relacionales
* Relaciones mediante claves primarias y foráneas
* Almacenamiento y consulta de datos de ventas
* Consultas SQL para el análisis de datos
* Conexión entre Python y PostgreSQL
* Consultas de información de productos
* Gestion segura de credenciales mediante variables de entorno





\## Estructura de la base de datos



| Tabla | Descripción |

|---|---|

| customers | Información de clientes |

| products | Catalogo de productos |

| orders | Pedidos de clientes |

| order\_items | Detalles de cada pedido |





\## Instalación



\### 1. Clonar el repositorio



'''bash

git clone https://github.com/sandrabm073-cyber/DataFlow.git

cd DataFlow

'''





\### 2. Crear un entorno virtual



''' bash

python -m venv .venv

'''





\### 3. Instalar las dependencias de 'requirements.txt'



''' bash

.venv\\Scripts\\python.exe -m pip install -r requirements.txt

'''





\### 4. Configurar las credenciales de PostgreSQL en un archivo '.env'



Contenido del archivo:



'''env

DB\_HOST=localhost

DB\_NAME=DataFlow

DB\_USER=postgres

DB\_PASSWORD=your\_password

DB\_PORT=5432

'''



Usa tus propias credenciales de PostgreSQL



El archivo '.env' esta excluido de la version control.





\### 5. Ejecuta la aplicación 



''' bash

.venv\\Scripts\\python.exe main.py



'''





\## Proximas mejoras

* Análisis avanzado de ventas
* Visualización de datos
* Generación de informes
* Indicadores clave de rendimiento (KPIs)
* Procesamiento automatizado de datos





\## Estado del proyecto



Actualmente en desarrollo



\---





\## Author | Autora



Student of Multiplatform Application Development (DAM), with a special interest in databases, programming and data analysis



Estudiante de Desarrollo de Aplicaciones Multiplataforma (DAM), con especial interés en bases de datos, programación y análisis de datos

