String? validateFullName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Please enter your full name';
  }

  if (value.trim().length < 2) {
    return 'Name must contain at least 2 characters';
  }

  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Please enter your email';
  }

  final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  if (!emailPattern.hasMatch(value.trim())) {
    return 'Enter a valid email address';
  }

  return null;
}

String? validateStudentNumber(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Please enter your student number';
  }

  final pattern = RegExp(r'^\d{4}-\d{5}$');

  if (!pattern.hasMatch(value.trim())) {
    return 'Format must be 2024-12345';
  }

  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter your password';
  }

  if (value.length < 8) {
    return 'Password must be at least 8 characters';
  }

  return null;
}

String? validateConfirmPassword(
  String? value,
  String password,
) {
  if (value == null || value.isEmpty) {
    return 'Please confirm your password';
  }

  if (value != password) {
    return 'Passwords do not match';
  }

  return null;
}
