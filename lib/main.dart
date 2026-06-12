import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/firebase_options.dart';
import 'package:mynotes/login_view.dart';
import 'package:mynotes/register_view.dart';
import 'package:mynotes/verify_email_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
      routes: {
        '/login/' : (context) => const LoginView(),
        '/register/' : (context) => const RegisterView(), 

      },
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        ),
        builder: (context, asyncSnapshot) {
         switch (asyncSnapshot.connectionState) {
           case ConnectionState.done:
             final User = FirebaseAuth.instance.currentUser;
             if (User != null){
              if (User.emailVerified){
                print ('Email verified');
              }else{
                return const VerifyEmailView();
              }

             }else{
              return const LoginView();
             }
             return const Text('Done');

            default:
              return const CircularProgressIndicator();
          }
        },
    );
    
  }
}


