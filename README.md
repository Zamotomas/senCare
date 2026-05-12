
# seniorcare - sistema de gestion para el cuidado del adulto mayor

este proyecto es una plataforma web integral diseñada para centralizar y monitorear el cuidado de personas mayores. la aplicacion permite gestionar historiales medicos, controlar la administracion de medicamentos, registrar signos vitales y coordinar servicios de asistencia en tiempo real.

![portada del proyecto](img/index.png)

## caracteristicas principales

* **monitoreo de salud:** registro cronologico de presion arterial y pulso.
* **gestion de medicamentos:** control de dosis y frecuencias para cada paciente.
* **solicitud de servicios:** sistema de pedidos para alimentacion, limpieza y asistencia medica.
* **perfiles de usuario:** almacenamiento seguro de historiales clinicos y contactos de emergencia.

## tecnologias utilizadas

* **lenguaje:** java 17+
* **persistencia (orm):** jakarta persistence api (jpa) e hibernate.
* **servidor de base de datos:** mysql.
* **arquitectura:** modelo-vista-controlador (mvc) con servlets y jsp.
* **diseño de interfaz:** bootstrap 5 y material icons.

## vistas del sistema

### registro de pacientes
![registro de pacientes](img/registros.png)
la plataforma cuenta con un modulo especializado para dar de alta nuevos usuarios, asegurando que cada perfil contenga la informacion necesaria para casos de emergencia.

### gestion y formularios
![formulario de datos](img/formulario.png)
los formularios estan optimizados para una carga de datos rapida y sin errores, permitiendo a los cuidadores ingresar signos vitales con validacion inmediata.

## instalacion y configuracion

1. clonar el repositorio:
   ```bash
   git clone [https://github.com/Zamotomas/senCare.git](https://github.com/Zamotomas/senCare.git)

   