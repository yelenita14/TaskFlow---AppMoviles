import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'tasks_view_model.dart';

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key, required this.taskId});

  final int? taskId;

  @override
  Widget build(BuildContext context) {
    final task = context.watch<TasksViewModel>().findTask(taskId);

    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de tarea')),
      body: task == null
          ? const Center(child: Text('No se encontró esta tarea.'))
          : ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Text(
                  task.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                Text(task.description),
                const SizedBox(height: 16),
                Text('Prioridad: ${task.priority}'),
                Text(
                  task.isCompleted ? 'Estado: completada' : 'Estado: pendiente',
                ),
                Text('Usuario: ${task.userId}'),
                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () {
                    context.read<TasksViewModel>().toggleCompleted(task.id);
                  },
                  child: Text(
                    task.isCompleted
                        ? 'Marcar como pendiente'
                        : 'Marcar como completada',
                  ),
                ),

                const SizedBox(height: 16),

                // PASO 5A: EDITAR TÍTULO
                ElevatedButton(
                  onPressed: () async {
                    final formKey = GlobalKey<FormState>();
                    String nuevoTitulo = task.title;

                    final tituloEditado = await showDialog<String>(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        title: const Text('Editar título'),
                        content: Form(
                          key: formKey,
                          child: TextFormField(
                            initialValue: task.title,
                            autofocus: true,
                            decoration: const InputDecoration(
                              labelText: 'Nuevo título',
                            ),
                            onChanged: (value) {
                              nuevoTitulo = value;
                            },
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'El título es obligatorio';
                              }
                              if (value.trim().length < 3) {
                                return 'Mínimo 3 caracteres';
                              }
                              return null;
                            },
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            child: const Text('Cancelar'),
                          ),
                          FilledButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                Navigator.pop(
                                  dialogContext,
                                  nuevoTitulo.trim(),
                                );
                              }
                            },
                            child: const Text('Guardar'),
                          ),
                        ],
                      ),
                    );

                    if (tituloEditado == null || !context.mounted) {
                      return;
                    }

                    try {
                      await context.read<TasksViewModel>().updateTask(
                        task.copyWith(title: tituloEditado),
                      );

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Tarea actualizada')),
                        );
                      }
                    } catch (_) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('No se pudo actualizar la tarea'),
                          ),
                        );
                      }
                    }
                  },
                  child: const Text('Editar título'),
                ),

                const SizedBox(height: 16),

                // PASO 5: ELIMINAR CON CONFIRMACIÓN
                ElevatedButton(
                  onPressed: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        title: const Text('Eliminar tarea'),
                        content: Text('¿Eliminar ${task.title}?'),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(dialogContext, false),
                            child: const Text('Cancelar'),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(dialogContext, true),
                            child: const Text('Eliminar'),
                          ),
                        ],
                      ),
                    );

                    if (confirmed != true || !context.mounted) {
                      return;
                    }

                    try {
                      await context.read<TasksViewModel>().deleteTask(task.id);

                      if (context.mounted) {
                        context.pop();
                      }
                    } catch (_) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('No se pudo eliminar la tarea'),
                          ),
                        );
                      }
                    }
                  },
                  child: const Text('Eliminar tarea'),
                ),
              ],
            ),
    );
  }
}
