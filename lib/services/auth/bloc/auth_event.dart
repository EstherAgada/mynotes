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

//EmailVerificationRequest → "Please send a verification email to the user."
class AuthEventSendEmailVerification extends AuthEvent {
  const AuthEventSendEmailVerification();
}

// LogIn     → "Please log this user in with this email and password."
class AuthEventLogIn extends AuthEvent {
  final String email;
  final String password;
  const AuthEventLogIn({required this.email, required this.password});
}

//Register → "Please register this user with this email and password."
class AuthEventRegister extends AuthEvent {
  final String email;
  final String password;
  const AuthEventRegister({required this.email, required this.password});
}

//AuthEventShouldRegister → "Please switch to the registration view."
class AuthEventShouldRegister extends AuthEvent {
  const AuthEventShouldRegister();
}

//forgotPassword → "Please send a password reset email to this user."
class AuthEventForgotPassword extends AuthEvent {
  final String? email;
  const AuthEventForgotPassword({this.email});
}

// LogOut    → "Please log the user out."
class AuthEventLogOut extends AuthEvent {
  const AuthEventLogOut();
}
