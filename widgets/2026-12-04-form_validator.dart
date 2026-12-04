import 'package:flutter/material.dart';

class FormValidatorWidget extends StatefulWidget {
  const FormValidatorWidget({super.key});
  @override State<FormValidatorWidget> createState() => _FormValidatorWidgetState();
}

class _FormValidatorWidgetState extends State<FormValidatorWidget> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _submitted = false;

  String? _validateName(String? v)  => (v?.trim().isEmpty ?? true) ? 'Nombre requerido' : null;
  String? _validateEmail(String? v) => v?.contains('@') == true ? null : 'Email invalido';
  String? _validatePass(String? v)  => (v?.length ?? 0) >= 8 ? null : 'Minimo 8 caracteres';

  void _submit() {
    if (_formKey.currentState!.validate()) {
      setState(() => _submitted = true);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registro exitoso')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Registro')),
    body: Padding(padding: const EdgeInsets.all(24), child: Form(key: _formKey, child: Column(children: [
      TextFormField(controller: _name, validator: _validateName, decoration: const InputDecoration(labelText: 'Nombre', prefixIcon: Icon(Icons.person))),
      const SizedBox(height: 16),
      TextFormField(controller: _email, validator: _validateEmail, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email))),
      const SizedBox(height: 16),
      TextFormField(controller: _pass, validator: _validatePass, obscureText: true, decoration: const InputDecoration(labelText: 'Contrasena', prefixIcon: Icon(Icons.lock))),
      const SizedBox(height: 24),
      SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _submit, child: const Text('Registrarse'))),
    ]))),
  );
}
