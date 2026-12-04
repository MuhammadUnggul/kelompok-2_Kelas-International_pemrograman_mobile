import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _isRegister = false;

  void _submit() {
    if (!_form.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    if (_isRegister) {
      auth.register(_name.text.trim(), _email.text.trim(), _pass.text);
    } else {
      auth.login(_email.text.trim(), _pass.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Form(
              key: _form,
              child: Column(children: [
                Text(_isRegister ? 'Daftar' : 'Masuk',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 24),
                if (_isRegister)
                  TextFormField(
                    key: const Key('name'),
                    controller: _name,
                    decoration: const InputDecoration(labelText: 'Nama'),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Nama wajib diisi' : null,
                  ),
                TextFormField(
                  key: const Key('email'),
                  controller: _email,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (v) => (v != null && v.contains('@'))
                      ? null
                      : 'Email tidak valid',
                ),
                TextFormField(
                  key: const Key('password'),
                  controller: _pass,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Password'),
                  validator: (v) => (v == null || v.length < 6)
                      ? 'Minimal 6 karakter'
                      : null,
                ),
                if (auth.error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(auth.error!,
                        style: const TextStyle(color: Colors.red)),
                  ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: auth.loading ? null : _submit,
                  child: auth.loading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(_isRegister ? 'Daftar' : 'Masuk'),
                ),
                TextButton(
                  onPressed: () => setState(() => _isRegister = !_isRegister),
                  child: Text(_isRegister
                      ? 'Sudah punya akun? Masuk'
                      : 'Belum punya akun? Daftar'),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}