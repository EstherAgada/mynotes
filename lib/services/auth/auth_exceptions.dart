//login exceptions
class InvalidPasswordAuthException implements Exception {}

class UserNotFoundAuthException implements Exception {}

class InvalidCredentialAuthException implements Exception {}

//register exceptions

class WeakPasswordAuthException implements Exception {}

class EmailAlreadyInUseAuthException implements Exception {}

class InvalidEmailAuthException implements Exception {}

class InvalidUserAuthException implements Exception {}

//generic exceptions

class GenericAuthException implements Exception {}

class UserNotLoggedInAuthException implements Exception {}
