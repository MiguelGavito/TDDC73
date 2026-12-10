/*
Recibe una lista de RegistrationField y un callback onSubmit.
Dibuja un campo de texto por cada elemento de la lista, valida al pulsar "Registrar" y, si todo está bien, llama a onSubmit con los datos.
Aquí se conectan los dos patterns: si un campo está marcado como contraseña, el formulario coloca debajo un PasswordStrengthMeter.
*/

import 'package:flutter/material.dart';
import 'registration_field.dart';
import '../validation/validators.dart';
import '../password/password_strength_meter.dart';

