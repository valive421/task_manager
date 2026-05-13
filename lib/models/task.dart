import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String status;
  final bool isCompleted;
  final String userId;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    this.status = 'Pending',
    this.isCompleted = false,
    required this.userId,
  });

  /// Convert Task to JSON for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date,
      'status': status,
      'isCompleted': isCompleted,
      'userId': userId,
    };
  }

  /// Create Task from Firestore document
  factory Task.fromMap(Map<String, dynamic> map, String docId) {
    final String resolvedStatus = (map['status'] as String?) ??
        ((map['isCompleted'] == true) ? 'Completed' : 'Pending');

    return Task(
      id: docId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      date: (map['date'] as Timestamp).toDate(),
      status: resolvedStatus,
      isCompleted: map['isCompleted'] ?? resolvedStatus == 'Completed',
      userId: map['userId'] ?? '',
    );
  }

  /// Create a copy with modified fields
  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    String? status,
    bool? isCompleted,
    String? userId,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      status: status ?? this.status,
      isCompleted: isCompleted ?? this.isCompleted,
      userId: userId ?? this.userId,
    );
  }

  @override
  String toString() =>
      'Task(id: $id, title: $title, status: $status, isCompleted: $isCompleted, date: $date)';
}
