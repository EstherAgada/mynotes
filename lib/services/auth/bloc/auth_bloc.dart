import 'package:bloc/bloc.dart';
import 'package:mynotes/services/auth/auth_provider.dart';
import 'package:mynotes/services/auth/bloc/auth_event.dart';
import 'package:mynotes/services/auth/bloc/auth_state.dart';

// AuthBloc connects EVENTS to STATES
// EVENT → BLOC does the work → STATE

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(AuthProvider provider) : super(const AuthStateLoading()) {
    // INITIALIZE
    // When AuthEventInitialize is received:
    on<AuthEventInitialize>((event, emit) async {
      // 1. Initialize the AuthProvider.
      await provider.initialize();
      // 2. Check the current user.
      final user = provider.currentUser;
      // 3. No user       → LoggedOut state.
      if (user == null) {
        emit(const AuthStateLoggedOut());
        // 4. Not verified  → NeedsVerification state.
      } else if (!user.isEmailVerified) {
        emit(const AuthStateNeedsVerification());
        // 5. Verified user → LoggedIn state.
      } else {
        emit(AuthStateloggedIn(user: user));
      }
    });

    // LOG IN
    // When AuthEventLogIn is received:
    on<AuthEventLogIn>((event, emit) async {
      emit(const AuthStateLoading());
      final email = event.email;
      final password = event.password;
      try {
        // 1. Log in the user with the provided email and password.
        final user = await provider.logIn(email: email, password: password);

        emit(AuthStateloggedIn(user: user));
      } on Exception catch (e) {
        emit(AuthStateLoginFailure(exception: e));
      }
    });

    //LOG OUT
    // When AuthEventLogOut is received:
    on<AuthEventLogOut>((event, emit) async {
      emit(const AuthStateLoading());
      try {
        // 1. Log out the user.
        await provider.logOut();
        // 2. Emit the LoggedOut state.
        emit(const AuthStateLoggedOut());
      } on Exception catch (e) {
        emit(AuthStateLogOutFailure(exception: e));
      }
    });
  }
}
