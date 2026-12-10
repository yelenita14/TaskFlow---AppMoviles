# taskflow

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Alcance de TaskFlow

Problema: necesito organizar actividades académicas y saber cuáles faltan.
Usuario objetivo: estudiante que planifica entregas semanales.

### Historias de usuario y criterios de aceptación
1. Como estudiante, quiero visualizar mis tareas para conocer las       actividades que debo realizar.
   Criterio: la pantalla principal muestra las cinco tareas con su título, prioridad y estado.
2. Como estudiante, quiero consultar el detalle de una tarea para conocer su descripción y demás información.
   Criterio: al seleccionar una tarjeta se muestra el detalle de la tarea correspondiente.
3. Como estudiante, quiero registrar nuevas actividades para organizar el desarrollo de TaskFlow.
   Criterio: el formulario futuro permite ingresar los datos de una tarea válida y agregarla a la lista.
4. Como estudiante, quiero editar una tarea para actualizar su información cuando sea necesario.
   Criterio: los cambios guardados se reflejan en la lista y en el detalle de cada tarea.
5. Como estudiante, quiero eliminar tareas que ya no necesito para mantener organizada mi lista.
   Criterio: después de confirmar al eliminar una tarea, la tarea desaparece de la lista.

### Modelo de datos
Task: id (entero único), title (texto), description (texto),
priority (Alta, Media o Baja), isCompleted (verdadero/falso),
userId (entero que identifica al usuario de prueba).

### Pantallas previstas
Lista: muestra las tareas mediante tarjetas con título, prioridad y estado. En futuras versiones permitirá crear tareas.
Detalle: presenta la información completa de la tarea seleccionada y permitirá incorporar acciones para editar o eliminar.
Formulario: pantalla futura para registrar o modificar tareas mediante campos de título, descripción y prioridad.

### Requisitos no funcionales
La interfaz debe presentar información clara y comprendida.
La navegación entre la lista y el detalle debe ser sencilla.
Las tareas deben tener identificadores únicos.
Si se consulta un identificador inexistente, la aplicación debe mostrar un mensaje informativo en lugar de cerrarse.

### Contrato de API que necesitaremos
GET      /tasks         Consultar todas las tareas
GET      /tasks/:id     Consultar una tarea específica
POST     /tasks         Registrar una nueva tarea
PATCH    /tasks/:id     Actualizar parcialmente una tarea
DELETE   /tasks/:id     Eliminar una tarea

Las rutas anteriores representan el contrato de API previsto para futuras funcionalidades de TaskFlow. Actualmente, la aplicación utiliza JSONPlaceholder para consultar tareas mediante GET /todos.

## API de tareas

### Conexión con la API
TaskFlow utiliza la API JSONPlaceholder para consultar tareas de forma remota mediante el paquete Dio.
- URL: https://jsonplaceholder.typicode.com
- Recurso: /todos
- Método HTTP: GET
- Parámetro: userId=2
- URL completa de consulta: https://jsonplaceholder.typicode.com/todos?userId=2

### Parámetro de consulta
Se utiliza el parámetro userId para obtener las tareas correspondientes a un usuario específico. Para esta adaptación del proyecto se seleccionó el usuario 2.

### Campos recibidos
La API proporciona los siguientes campos:
- userId: identificador del usuario.
- id: identificador de la tarea.
- title: título de la tarea.
- completed: estado de finalización.

### Valores predeterminados
El modelo Task, mediante el método Task.fromJson, transforma los datos recibidos y completa los campos que no proporciona la API:
- description: "Sin descripción (API)".
- priority: "Sin prioridad (API)".
El campo completed se adapta al atributo isCompleted del modelo Task.

### Arquitectura de consulta
La aplicación utiliza la siguiente cadena de responsabilidades:
Service → Repository → ViewModel
- Service: realiza la petición HTTP mediante Dio.
- Repository: administra la fuente de datos y entrega las tareas.
- ViewModel: gestiona la información que utiliza la interfaz.
La consulta utiliza Future, async y await para trabajar de forma asíncrona.

### Actualización del estado de las tareas
Actualmente, marcar una tarea como completada modifica únicamente la copia de la tarea en memoria mediante copyWith. Este cambio no se envía al servidor ni se conserva después de reiniciar la aplicación.

### Comprobación
Se verifica la conexión mediante el código HTTP 200, que indica que la consulta se realizó correctamente.
El usuario seleccionado para esta adaptación es el usuario 2.

## Semana 4 Sesión 8

### Objetivo
Implementar el manejo de estados asíncronos en TaskFlow para diferenciar la carga de información, la disponibilidad de tareas, las respuestas vacías y los errores de conexión, incorporando la opción de reintentar la consulta sin reiniciar la aplicación.

### Gestión de estados
Se actualizaron los archivos tasks_view_model.dart y task_list_screen.dart para controlar los diferentes estados de la aplicación.
Se implementaron los siguientes estados:
- Carga: muestra un indicador CircularProgressIndicator mientras se realiza la petición al servidor.
- Éxito: muestra la lista de tareas obtenidas desde JSONPlaceholder.
- Vacío: muestra el mensaje "Todavía no hay tareas para mostrar" cuando la consulta devuelve una lista sin elementos.
- Error: muestra el mensaje "No se pudieron cargar las tareas" cuando ocurre un problema durante la consulta y presenta el botón Reintentar.

### Herramientas y funcionalidades utilizadas
- ChangeNotifier: notifica los cambios de estado del ViewModel.
- context.watch: permite observar los cambios del ViewModel y actualizar la interfaz.
- context.read: permite ejecutar acciones desde los botones.
- Future y async/await: permiten realizar consultas asíncronas.
- try/catch/finally: permiten controlar los errores y finalizar el estado de carga.
- RefreshIndicator: permite actualizar la lista deslizando hacia abajo.
- Botón Actualizar: permite realizar una nueva consulta al servidor.
- Botón Reintentar: permite repetir la consulta después de un error.

### Pruebas realizadas
1. Estado de éxito
Se realizó una consulta a JSONPlaceholder utilizando el usuario 2. Se verificó que las tareas se mostraran correctamente en la pantalla principal y que fuera posible acceder al detalle de cada tarea.
2. Estado de carga
Se verificó el indicador de carga mientras la aplicación realizaba la petición de información al servidor.
3. Estado vacío
Se cambió temporalmente el valor de userId de 2 a 9999 en task_api_service.dart. Al realizar la consulta, la aplicación mostró el mensaje "Todavía no hay tareas para mostrar" y el botón Actualizar.
Después de la prueba se restauró el valor original userId = 2.
4. Estado de error
Se desactivó la conexión a internet del emulador y se solicitó actualizar la lista. La aplicación mostró el mensaje "No se pudieron cargar las tareas" y el botón Reintentar.
5. Prueba de reintento
Se restableció la conexión a internet y se pulsó el botón Reintentar. La aplicación volvió a consultar el servidor y recuperó la lista de tareas sin necesidad de reiniciarla.

### Resultado obtenido
TaskFlow diferencia correctamente los estados de carga, éxito, vacío y error. Además, permite actualizar y recuperar la información mediante los botones correspondientes, conservando la navegación entre la lista y el detalle de las tareas.

## Semana 5 Sesión 9

### Objetivo
Implementar un formulario para registrar nuevas tareas en TaskFlow, incorporando campos de texto, validaciones y selección de prioridad.

### Funcionalidades implementadas
- Formulario de creación de tareas utilizando Form.
- Validación del título: campo obligatorio y mínimo 3 caracteres.
- Validación de la descripción: campo obligatorio y mínimo 5 caracteres.
- Controladores TextEditingController para obtener los datos ingresados.
- Selector de prioridad mediante DropdownButtonFormField.
- Selector de fecha de entrega utilizando showDatePicker.
- Fecha de entrega opcional, no obligatoria para guardar.
- Mensajes personalizados para los errores de validación.
- Botón Guardar para validar y preparar los datos de la tarea.
- Botón Cancelar para regresar a la lista sin enviar información.
- Retorno de los datos mediante TaskDraft y context.pop(draft).

### Validaciones realizadas
Se realizaron pruebas para comprobar el funcionamiento del formulario:
1. Título vacío: muestra un mensaje de error.
2. Título de dos caracteres: muestra un mensaje indicando que se requieren al menos tres caracteres.
3. Título válido: permite continuar cuando los demás campos son correctos.
4. Fecha opcional: permite preparar una tarea sin seleccionar una fecha.
5. Cancelar: regresa a la pantalla de tareas sin mostrar el mensaje de formulario válido.
6. Mensaje de retorno: muestra el título de la tarea después de guardar el borrador.

### Resultado
Se implementó un formulario funcional con validaciones, controladores, selector de prioridad y fecha de entrega opcional. Los datos se preparan como un borrador temporal y se devuelven a la pantalla anterior.

## Semana 5 Sesión 10

### Implementación
Se implementaron las operaciones HTTP para gestionar las tareas de TaskFlow:
- POST: permite crear nuevas tareas desde el formulario.
- PATCH: permite editar el título de una tarea desde la pantalla de detalle.
- DELETE: permite eliminar tareas mediante un diálogo de confirmación.

### Funcionalidades adicionales
- Envío de datos mediante mapas JSON.
- Uso de SnackBar para mostrar mensajes de éxito y error.
- Diálogo de confirmación antes de eliminar una tarea.
- Actualización de la lista después de cada operación.
- Manejo de errores mediante bloques try/catch.

### Consideración sobre JSONPlaceholder
Se utilizó JSONPlaceholder como API de práctica. Este servicio simula las operaciones de escritura POST, PATCH y DELETE, pero no conserva los cambios realizados. Por lo tanto, las tareas creadas, editadas o eliminadas no permanecen guardadas después de realizar una nueva consulta al servidor.

## Semana 8 Sesión 15
## TaskFlow
TaskFlow es una aplicación móvil desarrollada con Flutter que permite organizar actividades académicas, consultar tareas pendientes y administrar su estado.
Problema: los estudiantes necesitan organizar sus actividades académicas y conocer cuáles están pendientes y cuáles han sido completadas.
Usuario objetivo: estudiantes que necesitan planificar y administrar sus entregas y actividades semanales.

## Requisitos
Para instalar y ejecutar TaskFlow se necesita:
- Flutter SDK.
- Dart SDK (incluido con Flutter).
- Android SDK.
- Android Studio o Visual Studio Code.
- Un emulador Android o un teléfono físico.
- Conexión a Internet para consultar la API JSONPlaceholder.
También es posible ejecutar la aplicación en Google Chrome si se utiliza Flutter Web.

## Instalación
1. Clonar el repositorio: git clone https://github.com/yelenita14/TaskFlow---AppMoviles.git
2. Entrar en la carpeta del proyecto: cd TaskFlow---AppMoviles
3. Instalar las dependencias: flutter pub get
4. Ejecutar la aplicación: flutter run
Para ejecutar en Chrome: flutter run -d chrome

## Arquitectura
TaskFlow utiliza una arquitectura organizada por responsabilidades, separando la interfaz, la lógica de presentación, el acceso a los datos y el servicio de comunicación con la API.
Flujo principal:
View → ViewModel → Repository → TaskApiService → API
- View: contiene las pantallas y los componentes visuales que utiliza el usuario.
- ViewModel: administra los estados, las operaciones y los datos que necesita la interfaz.
- Repository: administra el acceso a los datos y permite separar la fuente local de la remota.
- TaskApiService: realiza las solicitudes HTTP mediante Dio.
- API: proporciona los datos de las tareas mediante JSONPlaceholder.

### Estructura del proyecto
lib/
├── main.dart
├── app/
│   └── taskflow_app.dart
├── core/
│   ├── app_theme.dart
│   ├── settings_screen.dart
│   ├── task_failure.dart
│   └── user_preferences.dart
└── features/
    └── tasks/
        ├── data/
        │   ├── local_task_repository.dart
        │   ├── remote_task_repository.dart
        │   ├── task_api_service.dart
        │   └── task_repository.dart
        ├── domain/
        │   └── task.dart
        └── presentation/
            ├── tasks_view_model.dart
            ├── task_detail_screen.dart
            ├── task_form_screen.dart
            ├── task_list_screen.dart
            └── task_search_controls.dart
test/
├── fake_task_repository.dart
├── tasks_view_model_test.dart
├── task_model_test.dart
└── task_widgets_test.dart

### Descripción de los archivos principales
Punto de entrada y aplicación
- lib/main.dart: punto de entrada de la aplicación.
- lib/app/taskflow_app.dart: configuración principal de TaskFlow y navegación.

Presentación
- lib/features/tasks/presentation/task_list_screen.dart: muestra la lista de tareas.
- lib/features/tasks/presentation/task_detail_screen.dart: presenta el detalle de una tarea.
- lib/features/tasks/presentation/task_form_screen.dart: permite crear y editar tareas.
- lib/features/tasks/presentation/tasks_view_model.dart: administra el estado y las operaciones de las tareas.
- lib/features/tasks/presentation/task_search_controls.dart: contiene los controles de búsqueda y filtrado.

Datos y dominio
- lib/features/tasks/domain/task.dart: define el modelo de datos Task.
- lib/features/tasks/data/task_repository.dart: define el contrato del repositorio.
- lib/features/tasks/data/remote_task_repository.dart: administra el acceso a los datos remotos.
- lib/features/tasks/data/local_task_repository.dart: implementa el repositorio de datos locales.
- lib/features/tasks/data/task_api_service.dart: realiza las solicitudes a la API.

Configuración general
- lib/core/app_theme.dart: configuración del tema visual.
- lib/core/settings_screen.dart: pantalla de preferencias.
- lib/core/user_preferences.dart: administración de preferencias.
- lib/core/task_failure.dart: manejo de errores relacionados con las tareas.

## API y limitaciones
### API utilizada
TaskFlow utiliza JSONPlaceholder como servicio REST de práctica.
- URL base: https://jsonplaceholder.typicode.com
- Recurso principal: /todos
- Usuario de prueba: userId=2
- Consulta principal: GET /todos?userId=2

### Endpoints utilizados
| Método HTTP | Endpoint        | Operación             |
|-------------|-----------------|-----------------------|
| GET         | /todos?userId=2 |Consultar tareas       |
| POST        | /todos          | Simular creación      |
| PATCH       | /todos/:id`     | Simular actualización |
| DELETE      | /todos/:id`     | Simular eliminación   |

### Campos recibidos de la API
- userId: identificador del usuario.
- id: identificador de la tarea.
- title: título de la tarea.
- completed: estado de finalización.
El modelo Task adapta los datos recibidos y utiliza los atributos adicionales de la aplicación, como descripción y prioridad.

### Limitaciones
JSONPlaceholder es una API de pruebas. Las operaciones POST, PATCH y DELETE devuelven respuestas simuladas, pero no guardan permanentemente los cambios en el servidor.
Por esta razón:
- Las tareas creadas no permanecen después de una nueva consulta.
- Las modificaciones no se conservan en el servidor.
- Las eliminaciones no son permanentes.
- El estado de las tareas modificado en memoria puede perderse al reiniciar o volver a consultar la API.

## Pruebas
Para verificar el funcionamiento y la calidad del código se utilizan los siguientes comandos:
### Formatear código
dart format lib test
### Analizar el proyecto
flutter analyze
### Ejecutar pruebas automatizadas
flutter test
### Archivos de pruebas
- test/task_model_test.dart: comprueba el modelo de datos.
- test/tasks_view_model_test.dart: comprueba la lógica y los estados del ViewModel.
- test/task_widgets_test.dart: comprueba el comportamiento de los componentes visuales.
- test/fake_task_repository.dart: proporciona un repositorio simulado para realizar pruebas.
### Resultados de verificación
En la revisión de la sesión 15 se comprobó lo siguiente:
- La aplicación inicia y consulta correctamente la API.
- La lista y el detalle muestran la tarea correspondiente.
- Las operaciones de creación, edición y eliminación funcionan.
- El sistema permite reintentar una consulta después de un error.
- La búsqueda, los filtros y las preferencias funcionan.
- flutter analyze finaliza sin problemas.
- flutter test finaliza con todas las pruebas aprobadas.

## Capturas
Las siguientes capturas permiten observar las principales funcionalidades de TaskFlow.
### Lista de tareas
[Lista de tareas](docs/capturas/lista.png)
### Detalle de una tarea
![Detalle de una tarea](docs/capturas/detalle.png)
### Formulario de tareas
![Formulario de tareas](docs/capturas/formulario.png)
### Manejo de errores
![Manejo de errores](docs/capturas/error.png)