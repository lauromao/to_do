/// Formata a data como dd/mm/aaaa.
String formatDate(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/'
    '${d.month.toString().padLeft(2, '0')}/'
    '${d.year}';

/// Modelo imutável: para alterar, use copyWith e troque o item na lista.
class Task {
  const Task({
    required this.id,
    required this.title,
    this.description = '',
    this.category = 'Geral',
    this.dueDate,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime? dueDate;
  final bool isDone;

  Task copyWith({
    String? title,
    String? description,
    String? category,
    DateTime? dueDate,
    bool clearDueDate = false,
    bool? isDone,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      isDone: isDone ?? this.isDone,
    );
  }

  String? get dueDateText => dueDate == null ? null : formatDate(dueDate!);
}
