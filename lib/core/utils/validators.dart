class Validators {
  static String? validateName(String name) {
    if (name.isEmpty) return 'Введите имя';
    if (name.length < 2) return 'Имя должно содержать минимум 2 символа';
    if (name.length > 50) return 'Имя слишком длинное';
    final nameRegex = RegExp(r'^[a-zA-Zа-яА-ЯёЁ\s\-]+$');
    if (!nameRegex.hasMatch(name)) {
      return 'Имя может содержать только буквы, пробелы и дефисы';
    }
    return null;
  }

  static String? validateEmail(String email) {
    if (email.isEmpty) return 'Введите email';
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!regex.hasMatch(email)) return 'Некорректный email';
    return null;
  }

  static String? validatePassword(String password) {
    if (password.isEmpty) return 'Введите пароль';
    if (password.length < 6) return 'Минимум 6 символов';
    return null;
  }

  static String? validateConfirmPassword(
    String password,
    String confirmPassword,
  ) {
    if (confirmPassword.isEmpty) return 'Повторите пароль';
    if (confirmPassword != password) return 'Пароли не совпадают';
    return null;
  }
}
