import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thanks_design_system/thanks_design_system.dart';

void main() {
  Widget buildApp(Widget Function(BuildContext) childBuilder) {
    return MaterialApp(
      navigatorKey: ThanksNavigator.navigatorKey,
      theme: ThanksTheme.light(),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('en'), Locale('en', 'US')],
      home: Scaffold(
        body: Builder(builder: childBuilder),
      ),
    );
  }

  testWidgets('ThanksDialog wraps content in ThanksCard by default (wrapContentInCard: true)', (tester) async {
    await tester.pumpWidget(
      buildApp((context) => ElevatedButton(
            onPressed: () {
              ThanksDialog.show<void>(
                context: context,
                title: 'Dialog With Card',
                content: const Text('Custom Content'),
              );
            },
            child: const Text('Open'),
          )),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Dialog With Card'), findsOneWidget);
    expect(find.text('Custom Content'), findsOneWidget);
    // Should find a ThanksCard wrapping the content
    expect(find.byType(ThanksCard), findsOneWidget);
  });

  testWidgets('ThanksDialog renders content directly without ThanksCard when wrapContentInCard is false', (tester) async {
    await tester.pumpWidget(
      buildApp((context) => ElevatedButton(
            onPressed: () {
              ThanksDialog.show<void>(
                context: context,
                title: 'Dialog Without Card',
                wrapContentInCard: false,
                content: const Text('Direct Content'),
              );
            },
            child: const Text('Open'),
          )),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Dialog Without Card'), findsOneWidget);
    expect(find.text('Direct Content'), findsOneWidget);
    // Should NOT find a ThanksCard
    expect(find.byType(ThanksCard), findsNothing);
  });

  testWidgets('ThanksDialog.showResponsive docks right on desktop and returns result', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    String? result;
    await tester.pumpWidget(
      buildApp((context) => ElevatedButton(
            onPressed: () async {
              result = await ThanksDialog.showResponsive<String>(
                title: 'Side Panel',
                maxFitSize: FitSize.tablet,
                child: const Text('Panel Body'),
                actions: [
                  ThanksDialogAction.primary(
                    label: 'Save',
                    onPressed: () => ThanksNavigator.pop('saved'),
                  ),
                ],
              );
            },
            child: const Text('Open Panel'),
          )),
    );

    await tester.tap(find.text('Open Panel'));
    await tester.pumpAndSettle();

    expect(find.text('Side Panel'), findsOneWidget);
    expect(find.text('Panel Body'), findsOneWidget);
    final panelRect = tester.getRect(
      find.byKey(const Key('thanks_responsive_dialog_panel')),
    );
    expect(panelRect.right, 1280);
    expect(panelRect.top, 0);
    expect(panelRect.bottom, 800);
    expect(panelRect.width, FitSize.tablet.maxWidth);

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(result, 'saved');
  });

  testWidgets('ThanksDialog.showResponsive fills screen on mobile and dismisses on Escape', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      buildApp((context) => ElevatedButton(
            onPressed: () {
              ThanksDialog.showResponsive<void>(
                title: 'Mobile Panel',
                maxFitSize: FitSize.tablet,
                child: const Text('Full Screen Content'),
              );
            },
            child: const Text('Open Mobile'),
          )),
    );

    await tester.tap(find.text('Open Mobile'));
    await tester.pumpAndSettle();

    final panelRect = tester.getRect(
      find.byKey(const Key('thanks_responsive_dialog_panel')),
    );
    expect(panelRect.size, const Size(390, 844));

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Mobile Panel'), findsNothing);
  });
}
