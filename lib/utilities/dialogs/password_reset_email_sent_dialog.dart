import 'package:flutter/widgets.dart';
import 'package:mynotes/utilities/dialogs/generic_dialog.dart';

Future<void> showPasswordResetEmailSentDialog(BuildContext context) {
  return showGenericDialog(
    context: context,
    title: 'Password Reset Email Sent',
    content:
        'We have sent a password reset email to your inbox. Please check your email and follow the instructions to reset your password.',
    optionsBuilder: () {
      return {'OK': null};
    },
  );
}
