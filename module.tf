
/*

La estructura del proyecto se organizó siguiendo un enfoque modular y lógico, en donde cada archivo .tf cumple una función específica
dentro del ciclo de  despliegue de la infraestructura. Esta organización facilita la lectura, el mantenimiento y la reutilización del 
código, además de reflejar los distintos  entornos funcionales de la arquitectura (seguridad, plataforma app(webapps), base de datos
y análisis).

El propósito de esta división es que cada bloque de infraestructura pueda evolucionar o desplegarse de forma independiente, manteniendo 
una relación ordenada entre los  componentes principales de Azure.

En mi caso dividi de la siguiente manera el proyecto:

  - main.tf :

  - security.tf: Creer este fichero para funcione como un modulo para la seguridad de mi plataforma, aqui se crearla todos los servicios 
                 relacionar con la seguridad, ya sea gestionar secretos, autenticación, en en el caso del proyecto se creo 


  -webapps.tf:


  -analytics.tf: 



  -db:tf: 

  -variables.tf: 


  -terraform.tfvars: 

"








*/





