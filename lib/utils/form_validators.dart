/// Kumpulan validator form autentikasi yang mudah disesuaikan.
class FormValidators {
  FormValidators._();

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  /// Memvalidasi input nama lengkap agar tidak kosong dan minimal 2 karakter.
  static String? validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) {
      return 'Nama lengkap wajib diisi';
    }
    if (name.length < 2) {
      return 'Nama lengkap minimal 2 karakter';
    }
    return null;
  }

  /// Memvalidasi input email agar tidak kosong dan sesuai format email.
  static String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Email wajib diisi';
    }
    if (!_emailRegex.hasMatch(email)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  /// Memvalidasi input password agar tidak kosong dan minimal [minLength] karakter.
  static String? validatePassword(String? value, {int minLength = 6}) {
    final password = value ?? '';
    if (password.trim().isEmpty) {
      return 'Password wajib diisi';
    }
    if (password.length < minLength) {
      return 'Password minimal $minLength karakter';
    }
    return null;
  }
}
