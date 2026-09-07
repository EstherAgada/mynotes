import 'package:flutter/foundation.dart' show immutable;
import 'package:mynotes/services/auth/auth_user.dart';

// AuthState = a label telling the BLoC/UI the current auth situation.
@immutable
// State tells me WHAT is happening, not HOW it happens.
abstract class AuthState {
  const AuthState();
}

// loading → We are checking what's happening.
class AuthStateLoading extends AuthState {
  const AuthStateLoading();
}

// LoggedIn     → The user is logged in, and we have their user information.
class AuthStateloggedIn extends AuthState {
  final AuthUser user;
  const AuthStateloggedIn({required this.user});
}

// NeedsVerification → The user is logged in but needs to verify their email.
class AuthStateNeedsVerification extends AuthState {
  const AuthStateNeedsVerification();
}

// LoggedOut → The user is not logged in.
class AuthStateLoggedOut extends AuthState {
  final Exception? exception;
  const AuthStateLoggedOut({this.exception});
}

// LogOutFailure → Something went wrong while logging out.
class AuthStateLogOutFailure extends AuthState {
  final Exception exception;
  const AuthStateLogOutFailure({required this.exception});
}
