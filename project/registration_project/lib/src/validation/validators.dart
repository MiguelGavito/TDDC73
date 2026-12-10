/*
validators.dart (la pieza compartida)

Un typedef Validator, que es la "regla de la clavija": una función que recibe un texto y devuelve un mensaje de error, o null si está bien.
Algunos validadores listos para usar: campo obligatorio, email, longitud mínima.
No necesitas una clase Validator propiamente dicha. Con el typedef basta, y es más sencillo.
*/

typedef Validator = String? Function(String? value);