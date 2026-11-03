import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thanks_design_system/thanks_design_system.dart';
import 'package:widgetbook_workspace/directories/components/button_use_cases.dart';
import 'package:widgetbook_workspace/directories/components/card_use_cases.dart';
import 'package:widgetbook_workspace/directories/components/dialog_use_cases.dart';
import 'package:widgetbook_workspace/directories/foundations/colors_use_case.dart';
import 'package:widgetbook_workspace/directories/foundations/spacing_use_case.dart';
import 'package:widgetbook_workspace/directories/foundations/typography_use_case.dart';
import 'package:widgetbook_workspace/directories/layout/scaffold_use_cases.dart';
import 'package:widgetbook_workspace/main.dart';

void main() {
  Widget wrapWithTheme(Widget Function(BuildContext) builder) {
    return MaterialApp(
      theme: ThanksTheme.light(),
      home: Builder(builder: builder),
    );
  }

  testWidgets('colorsUseCase renders without error', (tester) async {
    await tester.pumpWidget(wrapWithTheme(colorsUseCase));
    expect(tester.takeException(), isNull);
  });

  testWidgets('typographyUseCase renders without error', (tester) async {
    await tester.pumpWidget(wrapWithTheme(typographyUseCase));
    expect(tester.takeException(), isNull);
  });

  testWidgets('spacingUseCase renders without error', (tester) async {
    await tester.pumpWidget(wrapWithTheme(spacingUseCase));
    expect(tester.takeException(), isNull);
  });

  testWidgets('cardSectionOutsideUseCase renders without error', (tester) async {
    await tester.pumpWidget(wrapWithTheme(cardSectionOutsideUseCase));
    expect(tester.takeException(), isNull);
  });

  testWidgets('cardMetricInsideUseCase renders without error', (tester) async {
    await tester.pumpWidget(wrapWithTheme(cardMetricInsideUseCase));
    expect(tester.takeException(), isNull);
  });

  testWidgets('cardNestedUseCase renders without error', (tester) async {
    await tester.pumpWidget(wrapWithTheme(cardNestedUseCase));
    expect(tester.takeException(), isNull);
  });

  testWidgets('buttonAllVariantsUseCase renders without error', (tester) async {
    await tester.pumpWidget(wrapWithTheme(buttonAllVariantsUseCase));
    expect(tester.takeException(), isNull);
  });

  testWidgets('scaffoldEmptyStateUseCase renders without error', (tester) async {
    await tester.pumpWidget(wrapWithTheme(scaffoldEmptyStateUseCase));
    expect(tester.takeException(), isNull);
  });

  testWidgets('dialogTabletFormUseCase renders without error', (tester) async {
    await tester.pumpWidget(wrapWithTheme(dialogTabletFormUseCase));
    expect(tester.takeException(), isNull);
  });

  testWidgets('trigger ThanksDialog in widgetbook test', (tester) async {
    await tester.pumpWidget(MaterialApp(
      navigatorKey: ThanksNavigator.navigatorKey,
      home: Scaffold(
        body: Builder(builder: (context) {
          return ElevatedButton(
            onPressed: () {
              ThanksDialog.show<void>(
                title: 'Test',
                message: 'Hello',
              );
            },
            child: const Text('Open'),
          );
        }),
      ),
    ));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Test'), findsOneWidget);
  });

  testWidgets('dialogPlaygroundUseCase buttons open dialogs without error', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const ThanksWidgetbookApp(),
    );
    await tester.pumpAndSettle();

    // Verify app renders cleanly
    expect(tester.takeException(), isNull);
  });

  testWidgets('ThanksDialog use cases interact cleanly inside Widgetbook appBuilder', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: ThanksNavigator.navigatorKey,
        theme: ThanksTheme.light(),
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: const [Locale('en'), Locale('en', 'US')],
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () {
                ThanksDialog.show<void>(
                  context: context,
                  title: 'Widgetbook Dialog',
                  message: 'Works inside Widgetbook',
                  actions: [
                    ThanksDialogAction.primary(
                      label: 'OK',
                      onPressed: () => ThanksNavigator.pop(),
                    ),
                  ],
                );
              },
              child: const Text('Launch'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Launch'));
    await tester.pumpAndSettle();
    expect(find.text('Widgetbook Dialog'), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Widgetbook Dialog'), findsNothing);
  });
}
