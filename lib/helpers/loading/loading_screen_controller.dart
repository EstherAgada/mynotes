//LoadingScreenController gives us two buttons/functions: close the loading screen and change its text.

import 'package:flutter/foundation.dart' show immutable;

// Gives a name to a function used to close the loading screen or update its text.
typedef CloseLoadingScreen = bool Function();
typedef UpdateLoadingScreen = bool Function(String text);

@immutable
class LoadingScreenController {
  // Function used to close the loading screen.
  final CloseLoadingScreen close;
  // Function used to update the loading screen's text.
  final UpdateLoadingScreen update;

  const LoadingScreenController({required this.close, required this.update});
}
