
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_app/validators/form_validators.dart';

void main() {
  group('Form Validators', () {
    test('Accepts a valid full name', () {
      expect(validateFullName('Juan Dela Cruz'), null);
    });

    test('Rejects an empty email', () {
      expect(validateEmail(''), isNotNull);
    });

    test('Accepts a valid student number', () {
      expect(validateStudentNumber('2024-12345'), null);
    });

    test('Rejects a short password', () {
      expect(validatePassword('12345'), isNotNull);
    });

    test('Accepts matching passwords', () {
      expect(validateConfirmPassword('password123', 'password123'), null);
    });
  });
}
