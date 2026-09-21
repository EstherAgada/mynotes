import 'package:flutter/widgets.dart' show BuildContext;
import 'package:mynotes/l10n/app_localizations.dart' show AppLocalizations;

extension Localization on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this)!;
}
