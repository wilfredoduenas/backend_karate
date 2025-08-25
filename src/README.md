# Proyecto de Pruebas Automatizadas de Creación de Usuarios

Este proyecto implementa pruebas automatizadas para validar la funcionalidad de creación de usuarios en una API REST. Utiliza Java y Maven como base tecnológica, y define los escenarios de prueba en archivos Gherkin.

## Características principales

- **Lenguaje:** Java
- **Gestor de dependencias:** Maven
- **Formato de pruebas:** Gherkin (BDD)
- **API bajo prueba:** [https://serverest.dev/](https://serverest.dev/)

## Funcionalidad

El proyecto verifica que la API permita crear nuevos usuarios correctamente. Para ello, se envía una solicitud POST con los datos del usuario y se valida que la respuesta tenga un estado 201 (creado).

### Escenario principal

- Enviar una solicitud POST a la ruta `/usuarios` con los datos de un nuevo usuario.
- Validar que la respuesta tenga el código de estado HTTP 201.
- Imprimir la respuesta para su revisión.

## Estructura del proyecto

- `src/test/resources/users/PostUser.feature`: Archivo Gherkin que define el escenario de prueba para la creación de usuarios.
- `pom.xml`: Archivo de configuración de Maven con las dependencias necesarias.
- Código fuente y clases de soporte para la ejecución de pruebas.

## Ejecución

Para ejecutar las pruebas, utiliza el siguiente comando en la terminal: