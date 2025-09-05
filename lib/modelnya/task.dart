class Task {
final String id;
final String title;
bool done;
final DateTime createdAt;


Task({
required this.id,
required this.title,
this.done = false,
DateTime? createdAt,
}) : createdAt = createdAt ?? DateTime.now();
}