/*
Recibe una lista de RegistrationField y un callback onSubmit.
Dibuja un campo de texto por cada elemento de la lista, valida al pulsar "Registrar" y, si todo está bien, llama a onSubmit con los datos.
Aquí se conectan los dos patterns: si un campo está marcado como contraseña, el formulario coloca debajo un PasswordStrengthMeter.
*/

import 'package:flutter/material.dart';
import 'registration_field.dart';
import '../validation/validators.dart';
import '../password/password_strength_meter.dart';

class AccountRegistrationForm extends StatefulWidget {
  final List<RegistrationField> fields;
  final void Function(Map<String, String>) onSubmit;

  const AccountRegistrationForm({
    super.key,
    required this.fields,
    required this.onSubmit,
  });

  @override
  State<AccountRegistrationForm> createState() =>
      _AccountRegistrationFormState();
}

class _AccountRegistrationFormState extends State<AccountRegistrationForm> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> controllers = {};

  @override
  void initState() {
    super.initState();
    for (var field in widget.fields) {
      controllers[field.name] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (var controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();  
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          //...widget.fields.map((field) => _buildField(field)).toList(),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _submitForm,
            child: const Text('Register'),
          ),
        ],
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final data = <String, String>{};
      for (var field in widget.fields) {
        data[field.name] = controllers[field.name]!.text;
      }

      widget.onSubmit(data);
    }
  }

}