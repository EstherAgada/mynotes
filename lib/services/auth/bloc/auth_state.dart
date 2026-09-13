import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:mynotes/services/auth/auth_user.dart';

// AuthState = a label telling the BLoC/UI the current auth situation.
@immutable
// State tells me WHAT is happening, not HOW it happens.
abstract class AuthState {
  final bool isLoading;
  final String? loadingText;
  const AuthState({
    required this.isLoading,
    this.loadingText = 'Please wait a moment',
  });
}

//Uninitialized → The BLoC has not yet checked the authentication status of the user.
class AuthStateUninitialized extends AuthState {
  const AuthStateUninitialized({required super.isLoading});
}

// Registering → The user is in the process of registering an account.
class AuthStateRegistering extends AuthState {
  final Exception? exception;
  const AuthStateRegistering({
    required this.exception,
    required super.isLoading,
  });
}

//Should register → The user is not logged in and wants to register an account.
class AuthStateShouldRegister extends AuthState {
  final Exception? exception;
  const AuthStateShouldRegister({this.exception, required super.isLoading});
}

//
class AuthStateForgotPassword extends AuthState {
  final Exception? exception;
  final bool hasSentEmail;
  const AuthStateForgotPassword({
    required this.exception,
    required this.hasSentEmail,
    required super.isLoading,
  });
}

// LoggedIn     → The user is logged in, and we have their user information.
class AuthStateloggedIn extends AuthState {
  final AuthUser user;
  const AuthStateloggedIn({required this.user, required super.isLoading});
}

// NeedsVerification → The user is logged in but needs to verify their email.
class AuthStateNeedsVerification extends AuthState {
  const AuthStateNeedsVerification({required super.isLoading});
}

// LoggedOut → The user is not logged in.
class AuthStateLoggedOut extends AuthState with Equatable {
  final Exception? exception;

  const AuthStateLoggedOut({
    required this.exception,
    required super.isLoading,
    super.loadingText,
  });

  @override
  List<Object?> get props => [exception, isLoading];
}
