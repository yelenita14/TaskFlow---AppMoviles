import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/features/tasks/domain/task.dart';

void main() {
  test('convierte completed y completa campos ausentes', () {
    final task = Task.fromJson({
      'id': 7,
      'title': 'Preparar demo',
      'completed': true,
      'userId': 1,
    });
    expect(task.id, 7);
    expect(task.title, 'Preparar demo');
    expect(task.isCompleted, isTrue);
    expect(task.priority, 'Sin prioridad (API)');
    expect(task.description, 'Sin descripción (API)');
  });

  test('convierte correctamente todos los campos del JSON', () {
    final task = Task.fromJson({
      'id': 8,
      'title': 'Diseñar interfaz',
      'description': 'Crear pantalla principal',
      'priority': 'Alta',
      'isCompleted': false,
      'userId': 1,
    });
    expect(task.id, 8);
    expect(task.title, 'Diseñar interfaz');
    expect(task.description, 'Crear pantalla principal');
    expect(task.priority, 'Alta');
    expect(task.isCompleted, isFalse);
    expect(task.userId, 1);
  });
}
