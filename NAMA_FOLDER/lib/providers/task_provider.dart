import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final _col = FirebaseFirestore.instance.collection('tasks');
  StreamSubscription? _sub;
  List<Task> tasks = [];

  void listen(String uid, bool isAdmin) {
    _sub?.cancel();
    Query<Map<String, dynamic>> q = _col;
    if (!isAdmin) q = q.where('ownerId', isEqualTo: uid);
    _sub = q.snapshots().listen((snap) {
      tasks = snap.docs.map((d) => Task.fromMap(d.id, d.data())).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      notifyListeners();
    });
  }

  Future<void> add(Task t) => _col.add(t.toMap());
  Future<void> toggle(Task t) => _col.doc(t.id).update({'isDone': !t.isDone});
  Future<void> remove(Task t) => _col.doc(t.id).delete();

  void stop() {
    _sub?.cancel();
    tasks = [];
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}