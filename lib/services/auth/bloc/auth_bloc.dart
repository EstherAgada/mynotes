import 'package:bloc/bloc.dart';
import 'package:mynotes/services/auth/auth_provider.dart';
import 'package:mynotes/services/auth/bloc/auth_event.dart';
import 'package:mynotes/services/auth/bloc/auth_state.dart';

// AuthBloc connects EVENTS to STATES
// EVENT → BLOC does the work → STATE

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(AuthProvider provider)
    : super(const AuthStateUninitialized(isLoading: true)) {
    //send email verification
    on<AuthEventSendEmailVerification>((event, emit) async {
      await provider.sendEmailVerification();
      emit(state);
    });

    // REGISTER
    on<AuthEventRegister>((event, emit) async {
      final email = event.email;
      final password = event.password;

      try {
        await provider.createUser(email: email, password: password);
        //send email verification
        await provider.sendEmailVerification();
        emit(const AuthStateNeedsVerification(isLoading: false));

        //  catch any exception that might occur during the registration process
      } on Exception catch (e) {
        emit(AuthStateRegistering(exception: e, isLoading: false));
      }
    });

    // INITIALIZE
    // When AuthEventInitialize is received:
    on<AuthEventInitialize>((event, emit) async {
      // 1. Initialize the AuthProvider.
      await provider.initialize();
      // 2. Check the current user.
      final user = provider.currentUser;
      // 3. No user → LoggedOut state.
      if (user == null) {
        emit(const AuthStateLoggedOut(exception: null, isLoading: false));
        // 4. Not verified  → NeedsVerification state.
      } else if (!user.isEmailVerified) {
        emit(const AuthStateNeedsVerification(isLoading: false));
        // 5. Verified user → LoggedIn state.
      } else {
        emit(AuthStateloggedIn(user: user, isLoading: false));
      }
    });

    // LOG IN
    // When AuthEventLogIn is received:
    on<AuthEventLogIn>((event, emit) async {
      emit(
        const AuthStateLoggedOut(
          exception: null,
          isLoading: true,
          loadingText: 'Please wait a moment',
        ),
      );

      final email = event.email;
      final password = event.password;
      try {
        // 1. Log in the user with the provided email and password.
        final user = await provider.logIn(email: email, password: password);

        if (!user.isEmailVerified) {
          // 2. If the user's email is not verified, emit the NeedsVerification state.
          emit(const AuthStateLoggedOut(exception: null, isLoading: false));
          emit(const AuthStateNeedsVerification(isLoading: false));
        } else {
          // 3. If the user's email is verified, emit the LoggedIn state.
          emit(AuthStateloggedIn(user: user, isLoading: false));
        }
      } on Exception catch (e) {
        emit(AuthStateLoggedOut(exception: e, isLoading: false));
      }
    });

    //LOG OUT
    // When AuthEventLogOut is received:
    on<AuthEventLogOut>((event, emit) async {
      try {
        // 1. Log out the user.
        await provider.logOut();
        // 2. Emit the LoggedOut state.
        emit(const AuthStateLoggedOut(exception: null, isLoading: false));
      } on Exception catch (e) {
        emit(AuthStateLoggedOut(exception: e, isLoading: false));
      }
    });
  }
}
