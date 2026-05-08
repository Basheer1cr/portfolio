import '../repositories/profile_repository.dart';

class AuthService {
  final ProfileRepository _repository;

  AuthService({required ProfileRepository repository})
      : _repository = repository;

  String? validateEmail(String email) {
    if (email.trim().isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailRegex.hasMatch(email.trim())) return 'Enter a valid email';
    return null;
  }

  String? validatePassword(String password) {
    if (password.isEmpty) return 'Password is required';
    if (password.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  Future<AuthResult> signIn(String email, String password) async {
    final emailError = validateEmail(email);
    if (emailError != null) return AuthResult.failure(emailError);
    final pwdError = validatePassword(password);
    if (pwdError != null) return AuthResult.failure(pwdError);

    final success =
    await _repository.authenticateUser(email.trim(), password);
    if (!success) return AuthResult.failure('Invalid email or password');

    await _repository.saveSession(email.trim());
    return AuthResult.success(email.trim());
  }

  Future<AuthResult> signUp(String email, String password,
      String confirmPassword) async {
    final emailError = validateEmail(email);
    if (emailError != null) return AuthResult.failure(emailError);
    final pwdError = validatePassword(password);
    if (pwdError != null) return AuthResult.failure(pwdError);
    if (password != confirmPassword) {
      return AuthResult.failure('Passwords do not match');
    }

    final registered =
    await _repository.registerUser(email.trim(), password);
    if (!registered) {
      return AuthResult.failure('An account with this email already exists');
    }

    await _repository.saveSession(email.trim());
    return AuthResult.success(email.trim());
  }

  Future<String?> checkSession() async {
    return _repository.getSession();
  }

  Future<void> signOut() async {
    await _repository.clearSession();
  }
}

class AuthResult {
  final bool isSuccess;
  final String? email;
  final String? error;

  AuthResult._({required this.isSuccess, this.email, this.error});

  factory AuthResult.success(String email) =>
      AuthResult._(isSuccess: true, email: email);

  factory AuthResult.failure(String error) =>
      AuthResult._(isSuccess: false, error: error);
}
