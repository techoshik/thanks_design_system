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
}
