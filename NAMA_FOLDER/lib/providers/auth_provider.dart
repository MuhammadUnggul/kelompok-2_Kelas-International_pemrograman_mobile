import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final _service = AuthService();
  User? user;
  String role = 'member';
  bool loading = false;
  String? error;

  bool get isAdmin => role == 'admin';

  AuthProvider() {
    _service.authState.listen((u) async {
      role = u != null ? await _service.getRole(u.uid) : 'member';
      user = u;
      notifyListeners();
    });
  }

  Future<void> login(String email, String pass) =>
      _run(() => _service.login(email, pass));

  Future<void> register(String name, String email, String pass) =>
      _run(() => _service.register(name, email, pass));

  Future<void> logout() => _service.logout();

  Future<void> _run(Future<void> Function() action) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      error = e.message;
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}