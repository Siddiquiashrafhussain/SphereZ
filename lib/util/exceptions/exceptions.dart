class TException implements Exception {
  final String code;

  TException(this.code);

  @override
  String toString() {
    return 'TFirebaseAuthException: $code';
  }
}
