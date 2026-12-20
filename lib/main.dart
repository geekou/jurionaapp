import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:prism_ui/prism_ui.dart';

import 'src/app.dart';
import 'src/localizations.dart';
import 'src/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    PrismApp(
      title: 'Juriona',
      theme: jurionaTheme,
      darkTheme: jurionaDarkTheme,
      themeMode: ThemeMode.light,
      supportedLocales: const [Locale('zh', 'CN')],
      localizationsDelegates: const [
        JurionaUiLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      home: const AppEntry(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        final size = MediaQuery.sizeOf(context);
        return ViewScope(
          size: size,
          isMobile: switch (defaultTargetPlatform) {
            TargetPlatform.android || TargetPlatform.iOS => true,
            TargetPlatform.windows || TargetPlatform.macOS => false,
            _ => size.width < 760,
          },
          child: child ?? const SizedBox.shrink(),
        );
      },
    ),
  );
}
