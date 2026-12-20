import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

import 'models.dart';
import 'api_client.dart';
import 'connection_page.dart';
import 'pages.dart';
import 'theme.dart';
import 'widgets.dart';

class AppEntry extends StatefulWidget {
  const AppEntry({super.key});

  @override
  State<AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<AppEntry> {
  final store = const JurionaAuthStore(
    FlutterSecureStorage(
      // Developer ID signing is needed for the data protection keychain.
      mOptions: MacOsOptions(
        useDataProtectionKeyChain: !bool.fromEnvironment(
          'JURIONA_AD_HOC_MACOS',
        ),
      ),
    ),
  );
  JurionaSession? session;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    store.read().then((value) {
      if (mounted)
        setState(() {
          session = value;
          loading = false;
        });
    });
  }

  Future<void> connected(JurionaSession value) async {
    await store.write(value);
    if (mounted) setState(() => session = value);
  }

  @override
  Widget build(BuildContext context) {
    if (loading)
      return const ColoredBox(
        color: jurionaSlate,
        child: Center(child: Text('加载中…')),
      );
    return session == null
        ? ConnectionPage(onConnected: connected)
        : JurionaApp(
            session: session!,
            onLogout: () async {
              await store.clear();
              if (mounted) setState(() => session = null);
            },
          );
  }
}

class JurionaApp extends StatefulWidget {
  const JurionaApp({required this.session, required this.onLogout, super.key});

  final JurionaSession session;
  final VoidCallback onLogout;

  @override
  State<JurionaApp> createState() => _JurionaAppState();
}

class _JurionaAppState extends State<JurionaApp> {
  WorkspaceSection section = WorkspaceSection.home;

  @override
  Widget build(BuildContext context) {
    final mobile = ViewScope.isMobileOf(context);
    final page = sectionPage(section);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: !mobile
          ? DesktopShell(
              section: section,
              onSectionChanged: (value) => setState(() => section = value),
              child: page,
            )
          : MobileShell(
              section: section,
              onSectionChanged: (value) => setState(() => section = value),
              child: page,
            ),
    );
  }
}

class DesktopShell extends StatelessWidget {
  const DesktopShell({
    required this.section,
    required this.onSectionChanged,
    required this.child,
    super.key,
  });

  final WorkspaceSection section;
  final ValueChanged<WorkspaceSection> onSectionChanged;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: jurionaSlate,
      child: Row(
        children: [
          DesktopSidebar(section: section, onSectionChanged: onSectionChanged),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class MobileShell extends StatelessWidget {
  const MobileShell({
    required this.section,
    required this.onSectionChanged,
    required this.child,
    super.key,
  });

  final WorkspaceSection section;
  final ValueChanged<WorkspaceSection> onSectionChanged;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: jurionaSlate,
      child: Column(
        children: [
          Expanded(
            child: MediaQuery.removePadding(
              context: context,
              removeBottom: true,
              child: child,
            ),
          ),
          MobileNavigationDock(
            section: section,
            onSectionChanged: onSectionChanged,
          ),
        ],
      ),
    );
  }
}
