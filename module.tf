/*

La estructura del proyecto se organizó siguiendo un enfoque modular y lógico, donde cada archivo .tf cumple una 
función específica dentro del ciclo de despliegue de la infraestructura. Este diseño modular facilita la lectura, 
el mantenimiento, la reutilización y la escalabilidad del código, permitiendo que cada bloque evolucione de manera 
independiente sin afectar al resto de la solución.

El objetivo es separar los recursos según su rol dentro de la arquitectura: seguridad, aplicaciones, base de datos 
y análisis. Esta separación no solo es una buena práctica recomendada en IaC, sino que además refleja los distintos 
dominios funcionales de la plataforma cloud.

A continuación se explica la lógica de cada módulo/archivo utilizado:

────────────────────────────────────────────────────────────────────────────
📌 **main.tf**
────────────────────────────────────────────────────────────────────────────
Este es el archivo raíz del proyecto.  
Define el proveedor de Azure, la suscripción y el Resource Group principal.
Este archivo es la base de todos los demás módulos, ya que el Resource Group 
es el punto común donde se despliegan los recursos.

────────────────────────────────────────────────────────────────────────────
📌 **security.tf**
────────────────────────────────────────────────────────────────────────────
En este fichero agrupo todos los recursos relacionados con la seguridad de la 
plataforma.  
Aquí se define el Key Vault, su política de acceso y las configuraciones 
necesarias para gestionar secretos y credenciales.

La razón para tener este archivo separado es que los componentes de seguridad 
son transversales a toda la arquitectura, pero deben administrarse como un 
módulo independiente para evitar dependencias circulares y facilitar su 
mantenimiento.

────────────────────────────────────────────────────────────────────────────
📌 **webapps.tf**
────────────────────────────────────────────────────────────────────────────
Este módulo contiene toda la infraestructura relacionada con la capa de 
aplicaciones: los App Service Plan y los Web Apps (UI/API).  
La lógica de separarlo en un archivo propio es que estos recursos pertenecen 
al dominio de la plataforma de aplicaciones, tienen su propio ciclo de vida y 
pueden escalar de manera independiente sin afectar la base de datos o el área 
analítica.

────────────────────────────────────────────────────────────────────────────
📌 **db.tf**
────────────────────────────────────────────────────────────────────────────
Aquí se definen los recursos encargados de la persistencia transaccional: el 
servidor SQL y la base de datos OLTP.  
Se mantiene aislado porque la capa de datos es crítica, requiere parámetros 
sensibles y puede tener ciclos de actualización distintos al resto de la 
plataforma. Además, evita que los cambios en webapps o analytics afecten la 
configuración de la base de datos.

────────────────────────────────────────────────────────────────────────────
📌 **analytics.tf**
────────────────────────────────────────────────────────────────────────────
Este archivo incluye la parte analítica: Data Lake Storage Gen2 y el Synapse 
Workspace.  
Agrupé estos recursos porque juntos componen el entorno OLAP de la solución.  
El Data Lake actúa como almacenamiento analítico centralizado, mientras que 
Synapse proporciona capacidades de ETL, SQL serverless, Spark y análisis.

Separar analytics.tf permite administrar el entorno de análisis como un 
componente independiente del OLTP o la capa de aplicaciones.

────────────────────────────────────────────────────────────────────────────
📌 **variables.tf**
────────────────────────────────────────────────────────────────────────────
En este archivo defino todas las variables del proyecto.  
La razón de tenerlo separado es estandarizar la parametrización y permitir 
que el código sea reutilizable en diferentes entornos (dev, qa, prod) sin 
modificar los recursos directamente.

────────────────────────────────────────────────────────────────────────────
📌 **terraform.tfvars**
────────────────────────────────────────────────────────────────────────────
Contiene los valores reales para las variables.  
Este archivo NO se subio ya que contiene secretos, ya que puede exponer 
credenciales sensibles.  
Permite cambiar el comportamiento del despliegue sin modificar el código 
principal de Terraform.

────────────────────────────────────────────────────────────────────────────

📌 **Resumen**
Esta estructura modular refleja la arquitectura real del proyecto y permite:

✔ Mantenimiento más simple  
✔ Reutilización del código  
✔ Control del ciclo de vida por dominios  
✔ Mejor comprensión y escalabilidad  
✔ Evitar dependencias implícitas entre componentes  

En conclusión, la organización por módulos facilita una infraestructura más 
ordenada, sólida y coherente con las mejores prácticas de IaC en Azure.

*/
