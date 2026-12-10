import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:taskflow/features/tasks/domain/task.dart';
import 'package:taskflow/features/tasks/presentation/task_form_screen.dart';
import 'package:taskflow/features/tasks/presentation/task_list_screen.dart';
import 'package:taskflow/features/tasks/presentation/tasks_view_model.dart';

import 'fake_task_repository.dart';

void main() {
  testWidgets('formulario pide un título', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TaskFormScreen()));

    final saveButton = find.text('Guardar tarea');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();

    expect(find.text('El título es obligatorio.'), findsOneWidget);
  });

  testWidgets('lista muestra estado vacío', (tester) async {
    final model = TasksViewModel(FakeTaskRepository([]));
    await model.loadTasks();

    await tester.pumpWidget(
      ChangeNotifierProvider<TasksViewModel>.value(
        value: model,
        child: const MaterialApp(home: TaskListScreen()),
      ),
    );

    expect(find.text('Todavía no hay tareas para mostrar.'), findsOneWidget);
  });

  testWidgets('lista carga y muestra tareas del repositorio', (tester) async {
    final tasks = [
      Task(
        id: 1,
        title: 'Completar pruebas de Flutter',
        description: 'Verificar modelo, ViewModel y widgets sin red',
        priority: 'Alta',
        isCompleted: false,
        userId: 1,
      ),
    ];

    final model = TasksViewModel(FakeTaskRepository(tasks));
    await model.loadTasks();

    await tester.pumpWidget(
      ChangeNotifierProvider<TasksViewModel>.value(
        value: model,
        child: const MaterialApp(home: TaskListScreen()),
      ),
    );

    expect(find.text('Completar pruebas de Flutter'), findsOneWidget);
  });

  testWidgets('lista muestra mensaje cuando falla la carga', (tester) async {
    final model = TasksViewModel(
      FakeTaskRepository([], shouldThrowError: true),
    );
    await model.loadTasks();

    await tester.pumpWidget(
      ChangeNotifierProvider<TasksViewModel>.value(
        value: model,
        child: const MaterialApp(home: TaskListScreen()),
      ),
    );

    expect(find.text(model.errorMessage!), findsOneWidget);
  });
}
