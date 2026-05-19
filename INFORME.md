# Informe de Estrategia de Automatización

## Proyecto

Reto de Automatización QA BackEnd - ServeRest

## Autor

Milosch Marko Perez Mendoza

---

# Objetivo

El objetivo del proyecto fue automatizar los principales flujos CRUD de la API de Usuarios de ServeRest utilizando Karate DSL.

La automatización cubre operaciones de:

- Consulta de usuarios.
- Registro de usuarios.
- Búsqueda de usuario por ID.
- Actualización de información.
- Eliminación de usuarios.

---

# Estrategia de automatización

La estrategia utilizada fue implementar pruebas E2E sobre la API REST de ServeRest validando tanto respuestas HTTP como estructuras JSON.

Para ello se utilizó Karate DSL debido a que simplifica:

- Requests HTTP.
- Validaciones.
- Assertions.
- Manejo de JSON.
- Automatización de APIs REST.

Cada escenario implementado corresponde directamente a un criterio de aceptación solicitado en el reto técnico.

---

# Casos automatizados

| ID | Caso de prueba |
|---|---|
| CP001 | Obtener lista de usuarios |
| CP002 | Registrar nuevo usuario |
| CP003 | Buscar usuario por ID |
| CP004 | Actualizar usuario existente |
| CP005 | Eliminar usuario del sistema |

---

# Validaciones implementadas

Durante la automatización se implementaron validaciones de:

- Status code HTTP.
- Mensajes de respuesta.
- Estructura JSON.
- IDs generados.
- Persistencia de datos.
- Actualización correcta de información.
- Eliminación correcta de usuarios.

También se validaron respuestas posteriores para confirmar que las operaciones CRUD fueron ejecutadas correctamente.

---

# Manejo de datos de prueba

Se implementó generación dinámica de emails utilizando timestamps para evitar conflictos por registros duplicados.

Ejemplo:

```javascript
'milosch' + java.lang.System.currentTimeMillis() + '@test.com'
```

Esto garantiza independencia entre ejecuciones y evita errores por reutilización de datos.

---

# Organización del proyecto

El proyecto fue organizado separando responsabilidades:

## users

Contiene los feature files y runners principales.

## helpers

Contiene utilidades y generación de datos de prueba.

## schemas

Contiene esquemas JSON reutilizables para validaciones estructurales.

## karate-config.js

Centraliza configuraciones globales como la URL base del servicio.

---

# Herramientas y tecnologías utilizadas

- Java 17
- Maven
- Karate DSL
- JUnit5
- IntelliJ IDEA

---

# Patrón y enfoque utilizado

Se aplicó un enfoque modular y reutilizable mediante:

- Separación de escenarios.
- Configuración centralizada.
- Reutilización de datos dinámicos.
- Validaciones reutilizables.
- Organización desacoplada por capas.

La estructura implementada permite escalabilidad y fácil mantenimiento del framework.

---

# Reportes

Karate genera automáticamente reportes HTML al finalizar la ejecución.

Los reportes permiten visualizar:

- Escenarios ejecutados.
- Casos exitosos y fallidos.
- Tiempo de ejecución.
- Detalle de requests y responses.

Ruta del reporte:

```text
target/karate-reports/karate-summary.html
```

---

# API utilizada

```text
https://serverest.dev
```

Swagger utilizado como referencia:

```text
https://serverest.dev/?lang=es
```

---

# Conclusión

La solución implementada cumple con los criterios solicitados en el reto técnico, automatizando correctamente las operaciones CRUD de la API de Usuarios de ServeRest.

El uso de Karate DSL permitió construir una solución clara, mantenible y orientada a automatización API profesional.