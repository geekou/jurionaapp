import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jurionaapp/main.dart' as app;
import 'package:jurionaapp/src/connection_page.dart';
import 'package:prism_ui/prism_ui.dart';

void main() {
  Future<void> openWorkspace(
    WidgetTester tester,
    TargetPlatform platform,
    Size size, {
    bool signedIn = true,
  }) async {
    debugDefaultTargetPlatformOverride = platform;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    FlutterSecureStorage.setMockInitialValues(
      signedIn
          ? {
              'juriona.baseUrl': 'http://localhost:9852',
              'juriona.accessToken': 'test-access-token',
              'juriona.refreshToken': 'test-refresh-token',
            }
          : {},
    );
    addTearDown(() {
      debugDefaultTargetPlatformOverride = null;
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      FlutterSecureStorage.setMockInitialValues({});
    });
    app.main();
    await tester.pumpAndSettle();
  }

  testWidgets('first launch uses Prism input fields and button', (
    tester,
  ) async {
    await openWorkspace(
      tester,
      TargetPlatform.android,
      const Size(360, 640),
      signedIn: false,
    );
    expect(find.byType(TextField), findsNWidgets(3));
    expect(find.byType(FilledButton), findsOneWidget);
    expect(find.byType(SecretTextFormField), findsOneWidget);
    final icon = tester.widget<Image>(find.byType(Image));
    expect(
      (icon.image as AssetImage).assetName,
      'assets/branding/juriona-icon.jpg',
    );

    final password = find.descendant(
      of: find.byType(SecretTextFormField),
      matching: find.byType(TextField),
    );
    expect(tester.widget<TextField>(password).obscureText, isTrue);
    await tester.tap(
      find.descendant(
        of: find.byType(SecretTextFormField),
        matching: find.byType(IconButton),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(password).obscureText, isFalse);

    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(find.text('请输入后端地址、邮箱和密码'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the login form scrolls above the mobile keyboard', (
    tester,
  ) async {
    await openWorkspace(
      tester,
      TargetPlatform.iOS,
      const Size(320, 568),
      signedIn: false,
    );
    tester.view.viewInsets = const FakeViewPadding(bottom: 260);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();

    final submit = find.byType(FilledButton);
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    expect(submit.hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(submit).dy, lessThan(308));
    expect(tester.takeException(), isNull);
  });

  testWidgets('the desktop login puts branding beside the form', (
    tester,
  ) async {
    await openWorkspace(
      tester,
      TargetPlatform.macOS,
      const Size(1100, 780),
      signedIn: false,
    );
    final page = find.byType(ConnectionPage);
    final icon = find.descendant(of: page, matching: find.byType(Image));
    expect(
      tester.getTopRight(icon).dx,
      lessThan(tester.getTopLeft(find.byType(TextField).first).dx),
    );
    expect(tester.takeException(), isNull);
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    for (final size in [const Size(320, 568), const Size(844, 390)]) {
      testWidgets('$platform at $size keeps the Prism dock', (tester) async {
        await openWorkspace(tester, platform, size);
        final dock = find.byType(NavigationDock);
        expect(dock, findsOneWidget);
        expect(find.byType(NavigationSidebar), findsNothing);
        final navigation = tester.widget<NavigationDock>(dock);
        expect(navigation.destinations.map((item) => item.label), [
          '首页',
          '案件',
          'AI',
          '法规',
          '我的',
        ]);

        await tester.tap(find.byType(IconButton).first);
        await tester.pumpAndSettle();
        for (final label in ['添加案件', '添加客户', '添加日程']) {
          expect(find.text(label), findsOneWidget);
        }
        await tester.tap(find.text('添加案件'));
        await tester.pumpAndSettle();
        expect(find.text('添加案件'), findsNothing);

        await tester.tap(find.descendant(of: dock, matching: find.text('案件')));
        await tester.pumpAndSettle();
        expect(find.byType(PrismScaffold), findsOneWidget);
        expect(find.byType(SearchField), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }

  for (final platform in [TargetPlatform.windows, TargetPlatform.macOS]) {
    testWidgets('$platform uses the Prism sidebar', (tester) async {
      await openWorkspace(tester, platform, const Size(1100, 800));
      final sidebar = find.byType(NavigationSidebar);
      expect(sidebar, findsOneWidget);
      expect(find.byType(NavigationDock), findsNothing);

      await tester.tap(find.descendant(of: sidebar, matching: find.text('法规')));
      await tester.pumpAndSettle();
      expect(find.text('法规与知识'), findsOneWidget);
      expect(find.byType(SearchField), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
