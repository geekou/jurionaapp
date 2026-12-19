import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

import 'src/app.dart';
import 'src/api_client.dart';
import 'src/connection_page.dart';
import 'src/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    PrismApp(
      title: 'Juriona',
      theme: jurionaTheme,
      darkTheme: jurionaDarkTheme,
      themeMode: ThemeMode.light,
      home: const AppEntry(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        final size = MediaQuery.sizeOf(context);
        return ViewScope(
          size: size,
          isMobile: size.width < 760,
          child: child ?? const SizedBox.shrink(),
        );
      },
    ),
  );
}
