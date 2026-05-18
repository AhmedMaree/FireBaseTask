class AppValidator {
  AppValidator._();

  static String? validateEmail(String? email) {
    // final emailRegExp = RegExp(
    //   'r^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}\$',
    // );
    if (email != null && isBlank(email) != null) {
      return 'Email is required';
    }
    // else if (emailRegExp.hasMatch(email!)) {
    //   return 'Enter valid email';
    // }
    return null;
  }

  static String? isBlank(String value) {
    if (value.trim().isEmpty) {
      return 'This field is Required';
    }
    return null;
  }

  static String? validatePassword(String? password) {
    final RegExp strongRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$');
    if (password != null && isBlank(password) != null) {
      return 'Password is required';
    } else if (strongRegex.hasMatch(password!)) {
      return 'Enter valid password';
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? confirmPassword,
    String? password,
  ) {
    if (validatePassword(password) == null) {
      if (password != confirmPassword) {
        return 'Password Fields not matched';
      }
    }
    return null;
  }
}
