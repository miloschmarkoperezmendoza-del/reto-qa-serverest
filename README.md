# Reto de Automatización QA BackEnd - ServeRest

Proyecto de automatización API desarrollado para la API de Usuarios de ServeRest utilizando Karate DSL, Maven y Java.

---

# Objetivo

Automatizar los principales criterios de aceptación de la API de usuarios:

1. Obtener lista de usuarios.
2. Registrar un nuevo usuario.
3. Buscar usuario por ID.
4. Actualizar información de usuario.
5. Eliminar usuario del sistema.

---

# Tecnologías utilizadas

- Java 17
- Maven
- Karate DSL
- JUnit5
- IntelliJ IDEA

---

# Instalación del proyecto

## 1. Clonar el repositorio

```bash
git clone URL_DEL_REPOSITORIO
cd reto-qa-serverest
```

---

## 2. Instalar dependencias Maven

```bash
mvn clean install
```

---

# Ejecución de pruebas

## Ejecutar todos los escenarios

```bash
mvn test
```

---

# Reportes HTML

Karate genera automáticamente reportes HTML en:

```text
target/karate-reports/
```

Abrir reporte principal:

```text
target/karate-reports/karate-summary.html
```

---

# Estructura del proyecto

```text
src
 └── test
      └── java
           ├── users
           │    ├── usuarios.feature
           │    └── UsuariosRunner.java
           │
           ├── helpers
           │     └── dataGenerator.js
           ├── schemas
           │      └── UserSchema.json
           └── karate-config.js
```

---

# Endpoints automatizados

| Método | Endpoint | Descripción |
|---|---|---|
| GET | /usuarios | Obtener lista de usuarios |
| POST | /usuarios | Registrar nuevo usuario |
| GET | /usuarios/{_id} | Buscar usuario por ID |
| PUT | /usuarios/{_id} | Actualizar usuario |
| DELETE | /usuarios/{_id} | Eliminar usuario |

---

# Casos automatizados

| ID | Caso de prueba |
|---|---|
| CP001 | Obtener lista de usuarios |
| CP002 | Registrar usuario válido |
| CP003 | Buscar usuario por ID |
| CP004 | Actualizar usuario existente |
| CP005 | Eliminar usuario |

---

# Estrategia de automatización

La estrategia utilizada fue automatizar los principales flujos CRUD de la API de Usuarios de ServeRest.

Los escenarios fueron implementados utilizando Karate DSL para simplificar:

- Requests HTTP.
- Validaciones.
- Assertions.
- Manejo de JSON.
- Ejecución de escenarios.

Cada escenario representa directamente un criterio de aceptación solicitado en el reto técnico.

---

# Patrón y organización utilizada

El proyecto fue organizado separando:

- Features.
- Runner.
- Helpers.
- Schemas JSON.
- Configuración global.

También se implementó generación dinámica de datos de prueba para evitar conflictos con emails duplicados.

---

# Validaciones implementadas

- Validación de status code.
- Validación de mensajes de respuesta.
- Validación de estructuras JSON.
- Validación de IDs generados.
- Validación de actualización de información.
- Validación de eliminación de usuarios.

---

# API utilizada

```text
https://serverest.dev
```

Documentación Swagger:

```text
https://serverest.dev/?lang=es
```

---

# Autor

Proyecto desarrollado por:

## Milosch Marko Perez Mendoza

Como solución para el reto técnico de automatización QA BackEnd.