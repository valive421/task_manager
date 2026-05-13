import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_manager_app/models/task.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Reference to user's tasks collection
  CollectionReference _getUserTasksRef(String userId) {
    return _firestore.collection('users').doc(userId).collection('tasks');
  }

  /// Add a new task
  Future<String> addTask({
    required String userId,
    required String title,
    required String description,
    required DateTime date,
    required String status,
  }) async {
    try {
      DocumentReference docRef = await _getUserTasksRef(userId).add({
        'title': title,
        'description': description,
        'date': date,
        'status': status,
        'isCompleted': status == 'Completed',
        'userId': userId,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return docRef.id;
    } catch (e) {
      throw 'Failed to add task: $e';
    }
  }

  /// Get all tasks for a user
  Stream<List<Task>> getTasks(String userId) {
    return _getUserTasksRef(userId)
        .orderBy('date', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Task.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    }).handleError((e) {
      throw 'Failed to fetch tasks: $e';
    });
  }

  /// Update a task
  Future<void> updateTask({
    required String userId,
    required String taskId,
    required String title,
    required String description,
    required DateTime date,
    required String status,
    required bool isCompleted,
  }) async {
    try {
      await _getUserTasksRef(userId).doc(taskId).update({
        'title': title,
        'description': description,
        'date': date,
        'status': status,
        'isCompleted': isCompleted,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw 'Failed to update task: $e';
    }
  }

  /// Delete a task
  Future<void> deleteTask({
    required String userId,
    required String taskId,
  }) async {
    try {
      await _getUserTasksRef(userId).doc(taskId).delete();
    } catch (e) {
      throw 'Failed to delete task: $e';
    }
  }

  /// Mark task as completed
  Future<void> toggleTaskCompletion({
    required String userId,
    required String taskId,
    required bool isCompleted,
  }) async {
    try {
      await _getUserTasksRef(userId).doc(taskId).update({
        'status': isCompleted ? 'Completed' : 'Pending',
        'isCompleted': isCompleted,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw 'Failed to toggle task completion: $e';
    }
  }

  /// Get tasks by status
  Stream<List<Task>> getTasksByStatus({
    required String userId,
    required String status,
  }) {
    return _getUserTasksRef(userId)
        .where('status', isEqualTo: status)
        .orderBy('date', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Task.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    }).handleError((e) {
      throw 'Failed to fetch tasks by status: $e';
    });
  }

  /// Get upcoming tasks (not completed, today or later)
  Stream<List<Task>> getUpcomingTasks(String userId) {
    final now = DateTime.now();
    return _getUserTasksRef(userId)
        .where('isCompleted', isEqualTo: false)
        .where('date', isGreaterThanOrEqualTo: now)
        .orderBy('date', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Task.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    }).handleError((e) {
      throw 'Failed to fetch upcoming tasks: $e';
    });
  }
}
