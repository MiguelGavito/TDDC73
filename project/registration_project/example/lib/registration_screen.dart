import 'package:material_ui/material_ui.dart';
import 'package:registration_sdk/registration_sdk.dart';

final _registrationFields = [
  const RegistrationField(name: 'name', label: 'Full name', isRequired: true),
  RegistrationField(
    name: 'email',
    label: 'Email',
    isRequired: true,
    validators: [emailValidator],
  ),
  RegistrationField(
    name: 'password',
    label: 'Password',
    isRequired: true,
    isPassword: true,
    validators: [minLengthValidator(8)],
  ),
];

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registration SDK')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Create your account',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 24),
                    AccountRegistrationForm(
                      fields: _registrationFields,
                      onSubmit: (values) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Registration submitted for ${values['email']}',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
