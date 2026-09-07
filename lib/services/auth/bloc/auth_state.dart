import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:mynotes/services/auth/auth_user.dart';

// AuthState = a label telling the BLoC/UI the current auth situation.
@immutable
// State tells me WHAT is happening, not HOW it happens.
abstract class AuthState {
  const AuthState();
}

//Uninitialized → The BLoC has not yet checked the authentication status of the user.
class AuthStateUninitialized extends AuthState {
  const AuthStateUninitialized();
}

// Registering → The user is in the process of registering an account.
class AuthStateRegistering extends AuthState {
  final Exception? exception;
  const AuthStateRegistering({this.exception});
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
class AuthStateLoggedOut extends AuthState with Equatable {
  final Exception? exception;
  final bool isLoading;
  const AuthStateLoggedOut({required this.exception, required this.isLoading});

  @override
  List<Object?> get props => [exception, isLoading];
}
