import 'package:flutter/material.dart' show immutable;

//Event = something that happens / something the user or app asks the BLoC to do.
// Events are ACTIONS/REQUESTS sent TO the BLoC.
@immutable
abstract class AuthEvent {
  const AuthEvent();
}

// Initialize → "Start/check the authentication process."
class AuthEventInitialize extends AuthEvent {
  const AuthEventInitialize();
}

// LogIn     → "Please log this user in with this email and password."
class AuthEventLogIn extends AuthEvent {
  final String email;
  final String password;
  const AuthEventLogIn({required this.email, required this.password});
}

// LogOut    → "Please log the user out."
class AuthEventLogOut extends AuthEvent {
  const AuthEventLogOut();
}
