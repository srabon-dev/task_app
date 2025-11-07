import 'package:appifylab/app_export.dart';

class TextFieldValidator {
  static String? Function(String?) email() {
    return (value) {
      final trimmed = value?.trim() ?? '';
      if (trimmed.isEmpty) {
        return "Email Is Required";
      }
      final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
      if (!emailRegex.hasMatch(trimmed)) {
        return "Enter A Valid Email";
      }
      return null;
    };
  }

  static String? Function(String?) password() {
    return (value) {
      final trimmed = value?.trim() ?? '';
      if (trimmed.isEmpty) {
        return "Password isn't empty";
      }
      if (trimmed.length < 6) {
        return "Password Must Be At Least 6 Characters";
      }
      return null;
    };
  }

  static String? Function(String?) required(String error) {
    return (value) {
      final trimmed = value?.trim() ?? '';
      if (trimmed.isEmpty) {
        return error;
      }
      return null;
    };
  }
}
