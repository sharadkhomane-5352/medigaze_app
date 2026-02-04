class Priority {
  final int id;
  final int userId;
  final String name;
  final String priorityColor;
  final String description;
  final String dbUpdate;

  Priority({
    required this.id,
    required this.userId,
    required this.name,
    required this.priorityColor,
    required this.description,
    required this.dbUpdate,
  });

  factory Priority.fromJson(Map<String, dynamic> json) {
    return Priority(
      id: json['id'],
      userId: json['user_id'],
      name: json['name'],
      priorityColor: json['priority_color'],
      description: json['description'],
      dbUpdate: json['db_update'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'priority_color': priorityColor,
      'description': description,
      'db_update': dbUpdate,
    };
  }
}
