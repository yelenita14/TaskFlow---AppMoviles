# Presentación escrita de TaskFlow
## 1. Proyecto
- Repositorio: https://github.com/yelenita14/TaskFlow---AppMoviles.git
- APK: Se adjunta el archivo instalable app-release.apk como parte de la entrega final
- Problema que resuelve: TaskFlow permite organizar actividades académicas, registrar tareas pendientes y consultar su estado de cumplimiento. Facilita la planificación de actividades y ayuda a mantener un mejor control de las entregas.
- Usuario objetivo: Estudiantes que necesitan organizar sus actividades académicas y planificar sus entregas semanales.
- Historial: El repositorio de GitHub contiene el historial de desarrollo del proyecto correspondiente a las sesiones del curso. Se verificará que existan al menos 16 commits remotos.

## 2. Resultado de la aplicación
### 2.1. Listado de tareas
![Listado remoto de tareas](capturas/01-lista.png)
Esta pantalla muestra el listado de tareas obtenidas desde la API JSONPlaceholder, permitiendo visualizar y organizar las actividades registradas.
### 2.2. Detalle de una tarea
![Detalle de una tarea](capturas/02-detalle.png)
Esta pantalla permite consultar la información de una tarea seleccionada, incluyendo sus datos y estado de cumplimiento.
### 2.3. Formulario y validación
![Formulario y validación](capturas/03-formulario.png)
El formulario permite registrar o modificar tareas mediante campos de entrada y validaciones para evitar información incompleta o incorrecta.
### 2.4. Manejo de errores y recuperación
![Error recuperable y Reintentar](capturas/04-error.png)
La aplicación presenta un mensaje cuando ocurre un problema de conexión o carga de información y permite intentar nuevamente la operación mediante la opción Reintentar.

## 3. Cómo funciona
- Arquitectura: View → ViewModel → Repository → TaskApiService → API.
- API y endpoint utilizado: JSONPlaceholder (https://jsonplaceholder.typicode.com). Se utilizan los métodos GET, POST, PATCH y DELETE sobre el recurso /todos.
- Flujo comprobado: Consulta del listado de tareas, visualización del detalle y operaciones de gestión de tareas.
- Pruebas: flutter analyze: No issues found!; flutter test: All tests passed!
- Limitación conocida: JSONPlaceholder es una API de pruebas. Las operaciones de escritura (POST, PATCH y DELETE) son simuladas y no guardan los cambios permanentemente en el servidor.