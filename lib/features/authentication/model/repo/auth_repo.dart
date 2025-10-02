abstract class AuthRepo {
  Future<void> loginWithEmail();

  Future<void> loginWithPhoneNumber();

  Future<void> registerWithEmail();

  Future<void> registerWithFacebook();

  Future<void> registerWithAppleAccount();

  Future<void> registerWithGoogleAccount();

  Future<void> resetPassword();

  Future<void> logout();
}
