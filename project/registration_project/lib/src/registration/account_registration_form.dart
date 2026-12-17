/*
Recibe una lista de RegistrationField y un callback onSubmit.
Dibuja un campo de texto por cada elemento de la lista, valida al pulsar "Registrar" y, si todo está bien, llama a onSubmit con los datos.
Aquí se conectan los dos patterns: si un campo está marcado como contraseña, el formulario coloca debajo un PasswordStrengthMeter.
*/

import 'package:material_ui/material_ui.dart';

import '../password/password_strength_meter.dart';
import '../validation/validators.dart';
import 'registration_field.dart';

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
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    for (final field in widget.fields) {
      _controllers[field.name] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final field in widget.fields) ...[
            TextFormField(
              key: ValueKey(field.name),
              controller: _controllers[field.name],
              decoration: InputDecoration(
                labelText: field.label,
                border: const OutlineInputBorder(),
              ),
              obscureText: field.isPassword,
              validator: (value) => _validateField(field, value),
            ),
            if (field.isPassword)
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _controllers[field.name]!,
                builder: (context, value, child) => Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: PasswordStrengthMeter(
                    password: value.text,
                    strengthAlgorithm: field.strengthAlgorithm,
                  ),
                ),
              ),
            const SizedBox(height: 16),
          ],
          ElevatedButton(onPressed: _submitForm, child: const Text('Register')),
        ],
      ),
    );
  }

  String? _validateField(RegistrationField field, String? value) {
    if (field.isRequired) {
      final requiredError = requiredValidator(value);
      if (requiredError != null) {
        return requiredError;
      }
    }

    for (final validator in field.validators) {
      final error = validator(value);
      if (error != null) {
        return error;
      }
    }

    return null;
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final data = <String, String>{};
      for (final field in widget.fields) {
        data[field.name] = _controllers[field.name]!.text;
      }

      widget.onSubmit(data);
    }
  }
}
