<h1 style="text-align: center;"> 🚗Proyecto Terraform: Despliegue de una Plataforma de Alquiler y Flota de Vehículos con Terraform</h1><br><br> 

Proyecto de infraestructura en Azure utilizando el Terraform para la plataforma de Alquiler y Flota de Vehículos blindados y que lleva análisis de datos en tiempo real.



---
## ☁️Diagrama de arquitectura
![Diagrama de arquitectura de la solución](/images/Arquitectura.png "Diagrama de arquitectura de la solución")    

---

## 🧾 Justificación detallada de servicios
### Requisito 1: Base de datos transaccional
**Servicio elegido:** Azure SQL Database  
Se eligió este servicio porque es este servicio relacional administrado que Microsoft recomienda para cargas transaccionales críticas. Su arquitectura PaaS ofrece alta disponibilidad integrada, soporte ACID, recuperación ante desastres y escalabilidad sin interrupciones. Al no requerir administración de servidores, elimina tareas como parches, respaldos manuales o configuraciones complejas, permitiendo concentrarse únicamente en el modelo de datos. Además, su motor es compatible con SQL Server estándar, lo que asegura rendimiento estable para lecturas y escrituras de baja latencia, ideal para cualquier escenario de bases de datos OLTP. Su precio flexible y su capacidad de auto-escalado lo convierten en una solución confiable y eficiente para aplicaciones de negocio modernas. Además, permite integrarse fácilmente con otros servicios de Azure como Synapse y Data Lake para análisis avanzado de datos. 

En resumen:
- ⭐Cumplimiento ACID y baja latencia en lecturas/escrituras
- ⭐Total compatibilidad con SQL Server clásico
- ⭐Alta disponibilidad integrada (SLA 99.99%)
- ⭐Backups, parches y recuperación administrados por Azure


### Requisito 2: Almacenamiento analítico
Se seleccionó **Azure Data Lake Storage Gen2** como solución de almacenamiento analítico porque es la plataforma optimizada de Microsoft para datos masivos, históricos y semi-estructurados. Combina la escalabilidad de Azure Blob Storage con un sistema de archivos jerárquico (HNS) que mejora significativamente el rendimiento en escenarios de análisis y procesamiento de datos.    
Este servicio permite guardar datos en formatos como Parquet, CSV, JSON y Avro, sin restricciones de esquema rígido, y con costos de almacenamiento bajos. Su diseño está pensado para escenarios de Big Data, ofreciendo integraciones nativas con Azure Synapse Analytics, Spark, Databricks y otros motores de análisis distribuido, lo que facilita pipelines de ingestión, transformación y análisis avanzado de datos. Además, soporta ACLs modernas, lo que permite definir permisos detallados sobre carpetas y archivos, garantizando seguridad granular en entornos multiusuario.  

No se eligió Data Lake Gen1 porque Gen2 es su evolución: proporciona mayor rendimiento en operaciones de directorio, compatibilidad nativa con frameworks de procesamiento distribuido y sigue recibiendo mejoras y soporte activo, mientras que Gen1 dejó de recibir actualizaciones importantes.  
En este proyecto, se creó un Storage Account con HNS habilitado y un filesystem de Data Lake Gen2, lo que permitirá almacenar y organizar los datos de manera eficiente para posteriores procesos de análisis y modelado de información.

En resumen:
- ⭐ Sistema de archivos jerárquico (HNS) para alto rendimiento
- ⭐ Permite formatos como Parquet, CSV, JSON, Avro
- ⭐ Integración nativa con Synapse, Spark y motores distribuidos
- ⭐ Costos bajos y sin restricciones de esquema



### Requisito 3: Orquestación de datos y Requisito 4: Plataforma de análisis:
En mi caso, use un solo servicio que funciona como orquetacion de datos(ETL) y como plataforma de análisis, el servicio elegido fue el **Azure sypnapse**, esta elección se justifica porque Synapse ya integra nativamente ambos componentes: Pipelines para ETL y engines SQL/Spark para análisis. Usar dos servicios separados (como Data Factory + Databricks) incrementaría el costo y la complejidad sin aportar beneficios significativos para el alcance del proyecto.

 **¿Qué servicio de orquestación para el Requisito 3 y por qué es adecuado para batch ETL?**
COmo lo dije anteriormente se escogio el servicio Synapse como  orquestación de datos , porque usa el mismo motor de Data Factory, tiene triggers, control de fallos y permite mover datos del OLTP al Data Lake de forma programada y confiable.


**¿Qué plataforma para el Requisito 4 y por qué es necesaria para telemetría compleja?**
Azure Synapse Analytics, porque soporta Spark, SQL serverless, notebooks y ejecución distribuida ideal para procesar telemetría JSON, históricos y cálculos pesados sin afectar el OLTP.  

En resumen:
- ⭐Misma tecnología de Data Factory
- ⭐ Pipelines batch programados
- ⭐ Spark distribuido para telemetría JSON y datos pesados
- ⭐ SQL serverless para consultas rápidas sin infraestructura
- ⭐ Trabajos analíticos sin afectar la base OLTP
- ⭐ Triggers, control de fallos y monitoreo


### Requisito 5: Gestión de secretos:
En este requistio se escogio el servicio de **Azure Key Vault** porque es el servicio estándar de seguridad de Azure para proteger credenciales, llaves, certificados y cadenas de conexión. Permite almacenar secretos de forma cifrada, controlar el acceso mediante Azure AD e integrar auditorías automáticas. Su capacidad de rotación y versionamiento reduce el riesgo de exposición de datos sensibles. Key Vault evita incluir contraseñas o tokens en código, archivos o contenedores, lo que protege la infraestructura y mejora la postura de seguridad general del sistema.
En resumen:
- ⭐ Credenciales, llaves y certificados cifrados
- ⭐ Control de acceso mediante Azure AD y RBAC
- ⭐ Auditoría y versionamiento automático

---

## 📸 Evidencias de despliegue
### Captura 1 
![captura 1](/images/captura1.png "Captura 1 ")  
Creación del grupo de recurso que se denomina rg-AlquilerFlotaSegura-dev.

### Captura 2 
![captura 2](/images/captura2.png "Captura 2")  
Aquí solo  cambio el nombre de grupo de recurso, paso de “rg-AlquilerFlotaSegura-dev”  a llamarse      “rg-alquilerflotasegura-dev” lo cambie a minúscula todo.

### Captura 3 
![captura 3](/images/captura3.png "Captura 3")  
Aquí solo se cambio la location del grupo de recursos, por problemas de políticas con la creación de otros servicios, se opto por cambia la locación antes de crear nuevos servicios.


### Captura 4 
![captura 4](/images/captura4.png "Captura 4")  
En esta captura se crea el servicio de key vault, que nos sirve para almacena y gestionar secretos, que es un requisito de arquitectura del proyecto.


### Captura 5 
![captura 5](/images/captura5.png "Captura 5")  
En esta captura se tuvo que cambiar la ubicación a central us y se creo de nuevo el grupo de recurso y el servicio key vault.  Pero se cambio de nuevo a la ubicación anterior por problema de la suscripción y se creo de nuevo mis servicios que tenia.


### Captura 6 
![captura 6](/images/captura6.png "Captura 6")  
La captura muestra que se creó correctamente el App Service Plan para el backoffice, con el nombre, región, SKU, sistema operativo y etiquetas configuradas según mis variables. Y se creo en una ubicación diferente al mi grupo de recurso.


### Captura 7 
![captura 7](/images/captura7.png "Captura 7")  
La captura muestra que se modifico el service plan del backoficce, ya que se tuvo que modificar el skull del servicio a un servicio “B1” para poder agregar 2 webapps en ese service plan.

### Captura 8 
![captura 8](/images/captura8.png "Captura 8")  
Aquí se muestra una captura con error, pero es una salida exitosa, ya que en esta se creo la webapps que sirve como UI del backoffice, se creo exitosamente, pero se muestra un error por culpa del key vautl, ya que terraform lo quería crear de nuevo en la otra ubicación(location) que tengo para mis webapps pero ya existe.


### Captura 9 
![captura 9](/images/captura9.png "Captura 9")  
Aquí se muestra la creación del webapp que sirve como API del backoffice, se creo exitosamente, se configuro de manera sencilla y se colocar en mi plan app service de backoffice.

### Captura 10 
![captura 10](/images/captura10.png "Captura 10")  
En esta captura se muestra que se la salida exitosa para creación de mi el App Service Plan para el frontoffice o appflota, con el nombre, región, SKU, sistema operativo y etiquetas configuradas según mis variables. Y se creo en una ubicación diferente al mi grupo de recurso por problemas de disponibilidad, igual al app service plan del backoffice.

### Captura 11 
![captura 11](/images/captura11.png "Captura 11")  
En esta se crea  o levantar el servicio de webapp(app service) que sirve como UI del frontoffice o app flota de mi proyecto.

### Captura 12 
![captura 12](/images/captura12.png "Captura 12")  
Aquí se muestra la creación del webapp que sirve como API del app flota(Frontoffice), Se configuro la webapps para web Linux en Azure, tambien configurada para ejecutarse de manera continua y desplegada con un contenedor Docker de Nginx, usando la infraestructura y plan de servicio del frontoffice. Además, se establecieron configuraciones de puerto y etiquetas para facilitar la administración y organización dentro del entorno.

### Captura 13 
![captura 13](/images/captura13.png "Captura 13")  
Se desplegó con éxito un servidor SQL en Azure, configurado para el proyecto y entorno correspondiente, con credenciales de administrador seguras y etiquetas que permiten identificarlo y organizarlo dentro de la suscripción.

### Captura 14 
![captura 14](/images/captura14.png "Captura 14")  
En esta captura se  creo una base de datos SQL en Azure asociada al servidor definido previamente. Se le asigna un nombre dinámico según el proyecto, un nivel de rendimiento básico (S0) mas baratos y etiquetas para organizar el recurso.


### Captura 15 
![captura 15](/images/captura15.png "Captura 15")  
La captura muestra la ejecución exitosa de terraform apply, donde se valida la configuración y crea la cuenta de almacenamiento(Storage account) sin generar errores. Esto confirma que el recurso se aprovisionó correctamente en Azure. Y servirá mas adelante para crear mi datalake(Almacenamiento analítico)


### Captura 16 
![captura 16](/images/captura16.png "Captura 16")  
En esta captura se hacer una configuración quee define un File System de Data Lake Gen2 mediante el recurso azurerm_storage_data_lake_gen2_filesystem. Aquí se crea un contenedor dentro de la cuenta de almacenamiento, utilizando un nombre dinámico basado en el proyecto y el entorno, y se vincula directamente al Storage Account previamente aprovisionado.


### Captura 17
![captura 17](/images/captura17.png "Captura 17")  
La captura muestra la creación de un Azure Synapse Workspace, que el entorno de análisis de datos totalmente gestionado. Este workspace se conecta al Data Lake Gen2 previamente creado, lo que permite acceder y procesar datos directamente desde el almacenamiento analítico. Además, se configuraron credenciales de administrador SQL y se habilitó una red virtual administrada para garantizar seguridad y control del tráfico interno. Esta configuración prepara el workspace para ejecutar consultas, pipelines y análisis de datos de manera escalable y segura.

###  Verificación en Azure Portal
![ Verificación en Azure Portal](/images/ServiciosAzure.png "Verificación en Azure Portale")  
Confirmación visual desde la GUI de Azure:  

- 📦 Los recursos configurados en Terraform están presentes
- ✅ Todos los servicios se desplegaron exitosamente
- 🏢 La arquitectura completa está operativa en Azure

##  Comprobación de Cambios con todos los servicios al mismo tiempo
![captura 18](/images/captura18.png "Captura 18")  
En esta captura se realiza la comprobación de los cambios mediante terraform plan. Se muestran todos los cambios finales a implementar todos los servicios al mismo de la arquitectura desplegada en Azure, para comprobar que el codigo se puede reutiliza.

##  Confirmación de Éxito
![captura 19](/images/captura19.png "Captura 19")  
Confirmación desde los servidores de Azure de que los cambios se completaron exitosamente, se mira un error pero se levanto casi todos los servicios, solo hubo problema con el key vault, ya que para probar esto, q se forzo a borrar todos los servicios desde el portal azure, pero el azure guarda por un tiempo el key vault, y no puede usar ese nombre del key vault que teniamos y tuvo que cambiarse mas adelante:
- ✅ Estado: Completado(Solo falto un servicio)
- ⏱️ Tiempo total: 8 minutos 20 segundos (Se tardo mucho por Synapse)

##  Creación del ultimo servicio Key vault
![captura 20](/images/captura20.png "Captura 19") 
Aqui se volvio aplica el terraform apply, pero se cambio el nombre del key vault y se creo el ultimo recurso que falta de mi arquitectura y se comprobo que mi codigo esta parametrizado para su reutilización.


---
## 💭 Reflexiones finales

### 🧩 Desafío mayor con dependencias implícitas en Terraform
Al momento se crear y configurar servicios en terraform, hay momentos que algunos servicios tuvieron una pequeña dificultad al crearlo o levatarlo en azure mediante terraform, pues hubo servicios que se tenia que crear un servicio antes para ya que ocupa datos o id del servicio para se crearlo, eso se denomina depedencias implícitas, en mi caso tuve lo siguiente desafio sobre:

**Problema identificado #1:**

En el Terraform se creó Key Vault antes que SQL Database(OLTP), pero intentó almacenar el secreto de sql-connection-string simultáneamente, causando el siguiente error:  

        ```
        Error: secret cannot be created before vault is ready
            "No se puede crear el secreto antes de que el Key Vault esté listo."  
        ```  

  **Solución implementada:**
La unica solución para resolver este problema es asegúrate de que el secreto depende del Key Vault, es decir aplicar una dependencia manual o explícita, se debe agrega `depends_on = [azurerm_key_vault.kv]` en todos los secretos para forzar la secuencia de crear el key vault, la base de datos(SQL Database) y asi almacenan el secreto


Otro problema que encontre tambien fue con depedencia implícita, en mi caso yo creer servicio por servicio y al final borre el grupo de recurso para crear todos los servicios al mismo tiempo, pero me sucedio un problema de depedencia, el cual es el siguiente:  

**Problema identificado #2:**
Terraform intentó crear el Data Lake Gen2 antes de que la Storage Account estuviera completamente disponible, causando el siguiente error:  

```
    Error: locating Storage Account "saalquilerflotaseguradev"
    "No se puede localizar la Storage Account al momento de crear el Data Lake."
``` 

Solución implementada:
Se aplicó una dependencia explícita usando depends_on en el recurso del Data Lake, forzando que la Storage Account se cree primero:  


```
   depends_on = [
    azurerm_storage_account.saccount
    ]

``` 

### 🧩 Otros desafíos mayores
**Problema identificado:**  
Al trabajar con Terraform para crear la Storage Account y el Data Lake Gen2, se presentaron errores porque algunos recursos dependían de otros que aún no existían o estaban en un estado inconsistente. En mi caso, se borraron manualmente los recursos desde el portal de Azure y Terraform aún tenía referencias en su estado (terraform.tfstate). Esto causó que al intentar crear el Data Lake Gen2 se mostrara el siguiente error:  

```
   Error: locating Storage Account "saalquilerflotaseguradev"
``` 

Es decir, Terraform no podía encontrar la Storage Account que debía existir para asociarla al Data Lake.
**Solución implementada:**
Para resolver este problema fue necesario limpiar el estado de Terraform eliminando los recursos borrados manualmente y forzar la creación en el orden correcto. Se aplicó lo siguiente:

**1️⃣ Sincronizar el estado**

Como se borro los recursos manualmente, primero limpia el estado de Terraform de los recursos que ya no existen. Por ejemplo:
```
    terraform state list
``` 


**2️⃣ Busca los recursos que borraste (Storage Account, Data Lake, Key Vault, etc.) y luego los eliminas del estado** 

```
    terraform state rm azurerm_storage_account.saccount
    terraform state rm azurerm_storage_data_lake_gen2_filesystem.nombredeldatala
``` 

**3️⃣ Aplicar de nuevo**
Una vez limpio el estado:

```
    terraform plan
    terraform apply
``` 

Esto debería crear la Storage Account primero y luego el Data Lake sin errores.

### Por qué separar OLTP de OLAP en alquiler de vehículos. ¿Qué pasa si consultas pesadas corren sobre la BD de reservas?
En el  proyecto se confirma la importancia de mantener OLTP separado de OLAP. En un sistema de alquiler de vehículos, las operaciones de reservas y cambios de estado requieren baja latencia. Si se ejecutaran consultas analíticas pesadas (agregaciones, históricos, telemetría), estas podrían generar bloqueos, ralentizaciones y degradación del servicio. En muchas empresas como Microsoft recomienda explícitamente separar cargas analíticas y transaccionales para garantizar estabilidad operativa. Por lo que es necesario mantener separado lo operativo de lo analítico permite ejecutar cálculos pesados, cargas históricas y análisis sin riesgo de afectar la experiencia del usuario o la operación del negocio.
 **Beneficios de separar** 
 - Las consultas analíticas no afectan el sistema de reservas
 - La app mantiene latencias consistentes

### Importancia de usar un servicio de orquestación en lugar de un script manual programado
Esta se toma en cuenta en requisito 3 de mi insfraestructura,debemos entender que un script programado no ofrece control sobre reintentos, monitoreo, fallas, dependencia entre tareas ni trazabilidad. En cambio,usar un servicio de orquetación de datos como el Synapse proporciona todas estas capacidades y se integra directamente con SQL y el Data Lake, lo que garantiza que los datos se carguen de forma confiable. Esta diferencia es fundamental en arquitecturas orientadas a datos donde la calidad y consistencia son tan importantes como la operación diaria.

En pocas palabras usar un servicio de orquestación en lugar de scripts manuales es crucial para la eficiencia, confiabilidad y escalabilidad, ya que automatiza flujos de trabajo complejos, proporciona una vista centralizada del sistema, maneja errores automáticamente y libera al personal para tareas estratégicas. Los scripts manuales son propensos a errores humanos y lentos para manejar dependencias y fallos, especialmente a gran escala. 

---