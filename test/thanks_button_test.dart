import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thanks_design_system/thanks_design_system.dart';

void main() {
  final theme = ThanksTheme.light();
  final colorScheme = theme.colorScheme;

  Widget buildApp(Widget child) => MaterialApp(
    theme: theme,
    home: Scaffold(body: Center(child: child)),
  );

  Material findButtonMaterial(WidgetTester tester) => tester.widget<Material>(
    find
        .descendant(
          of: find.byType(ThanksButton),
          matching: find.byType(Material),
        )
        .first,
  );

  Color? textColor(WidgetTester tester, String label) =>
      DefaultTextStyle.of(tester.element(find.text(label))).style.color;

  Color? iconColor(WidgetTester tester, IconData icon) =>
      IconTheme.of(tester.element(find.byIcon(icon))).color;

  group('ThanksButtonColor.error', () {
    testWidgets('filled variant uses error background and onError foreground', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          ThanksButton(
            label: 'Delete',
            color: ThanksButtonColor.error,
            variant: ThanksButtonVariant.filled,
            leadingIcon: const Icon(Icons.delete_outline),
            onPressed: () {},
          ),
        ),
      );

      final material = findButtonMaterial(tester);
      expect(material.color, colorScheme.error);
      expect(textColor(tester, 'Delete'), colorScheme.onError);
      expect(iconColor(tester, Icons.delete_outline), colorScheme.onError);
    });

    testWidgets('outlined variant uses error foreground and border side', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          ThanksButton(
            label: 'Remove',
            color: ThanksButtonColor.error,
            variant: ThanksButtonVariant.outlined,
            leadingIcon: const Icon(Icons.delete_outline),
            onPressed: () {},
          ),
        ),
      );

      final material = findButtonMaterial(tester);
      final shape = material.shape! as OutlinedBorder;
      expect(shape.side.color, colorScheme.error);
      expect(textColor(tester, 'Remove'), colorScheme.error);
      expect(iconColor(tester, Icons.delete_outline), colorScheme.error);
    });

    testWidgets('text variant uses error foreground', (tester) async {
      await tester.pumpWidget(
        buildApp(
          ThanksButton(
            label: 'Discard',
            color: ThanksButtonColor.error,
            variant: ThanksButtonVariant.text,
            leadingIcon: const Icon(Icons.delete_outline),
            onPressed: () {},
          ),
        ),
      );

      expect(textColor(tester, 'Discard'), colorScheme.error);
      expect(iconColor(tester, Icons.delete_outline), colorScheme.error);
    });

    testWidgets('loading spinner uses onError for filled and error for text/outlined', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ThanksButton(
                label: 'Filled',
                color: ThanksButtonColor.error,
                variant: ThanksButtonVariant.filled,
                isLoading: true,
                onPressed: () {},
              ),
              ThanksButton(
                label: 'Outlined',
                color: ThanksButtonColor.error,
                variant: ThanksButtonVariant.outlined,
                isLoading: true,
                onPressed: () {},
              ),
              ThanksButton(
                label: 'Text',
                color: ThanksButtonColor.error,
                variant: ThanksButtonVariant.text,
                isLoading: true,
                onPressed: () {},
              ),
            ],
          ),
        ),
      );

      final spinners = tester
          .widgetList<CircularProgressIndicator>(
            find.byType(CircularProgressIndicator),
          )
          .toList();
      expect(spinners, hasLength(3));
      expect(spinners[0].color, colorScheme.onError);
      expect(spinners[1].color, colorScheme.error);
      expect(spinners[2].color, colorScheme.error);
    });

    testWidgets('ThanksButton.icon supports error across all variants', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ThanksButton.icon(
                icon: const Icon(Icons.delete),
                tooltip: 'Filled Delete',
                color: ThanksButtonColor.error,
                variant: ThanksButtonVariant.filled,
                onPressed: () {},
              ),
              ThanksButton.icon(
                icon: const Icon(Icons.close),
                tooltip: 'Outlined Close',
                color: ThanksButtonColor.error,
                variant: ThanksButtonVariant.outlined,
                onPressed: () {},
              ),
              ThanksButton.icon(
                icon: const Icon(Icons.warning_amber),
                tooltip: 'Text Warn',
                color: ThanksButtonColor.error,
                variant: ThanksButtonVariant.text,
                onPressed: () {},
              ),
            ],
          ),
        ),
      );

      final materials = tester
          .widgetList<Material>(
            find.descendant(
              of: find.byType(ThanksButton),
              matching: find.byType(Material),
            ),
          )
          .toList();

      expect(materials[0].color, colorScheme.error);
      expect(iconColor(tester, Icons.delete), colorScheme.onError);

      final outlinedShape = materials[1].shape! as OutlinedBorder;
      expect(outlinedShape.side.color, colorScheme.error);
      expect(iconColor(tester, Icons.close), colorScheme.error);

      expect(iconColor(tester, Icons.warning_amber), colorScheme.error);
    });
  });

  group('ThanksButton style precedence', () {
    const customForeground = Color(0xFF9C27B0);
    const customBackground = Color(0xFF00695C);

    testWidgets('custom style foregroundColor overrides text variant default', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          ThanksButton(
            label: 'Delete',
            variant: ThanksButtonVariant.text,
            leadingIcon: const Icon(Icons.delete_outline),
            style: TextButton.styleFrom(foregroundColor: customForeground),
            onPressed: () {},
          ),
        ),
      );

      expect(textColor(tester, 'Delete'), customForeground);
      expect(iconColor(tester, Icons.delete_outline), customForeground);
    });

    testWidgets(
      'custom style merges over base while preserving unspecified base properties',
      (tester) async {
        await tester.pumpWidget(
          buildApp(
            ThanksButton(
              label: 'Action',
              variant: ThanksButtonVariant.filled,
              style: FilledButton.styleFrom(foregroundColor: customForeground),
              onPressed: () {},
            ),
          ),
        );

        final material = findButtonMaterial(tester);
        expect(material.color, colorScheme.primary);
        expect(textColor(tester, 'Action'), customForeground);

        await tester.pumpWidget(
          buildApp(
            ThanksButton(
              label: 'Action',
              variant: ThanksButtonVariant.filled,
              style: FilledButton.styleFrom(backgroundColor: customBackground),
              onPressed: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        final updatedMaterial = findButtonMaterial(tester);
        expect(updatedMaterial.color, customBackground);
        expect(textColor(tester, 'Action'), colorScheme.onPrimary);
      },
    );

    testWidgets(
      'adaptive mobile icon-only button respects ThanksButtonColor.error and style',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          buildApp(
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ThanksButton(
                  label: 'Delete',
                  adaptive: true,
                  color: ThanksButtonColor.error,
                  variant: ThanksButtonVariant.filled,
                  leadingIcon: const Icon(Icons.delete),
                  onPressed: () {},
                ),
                ThanksButton(
                  label: 'Custom',
                  adaptive: true,
                  variant: ThanksButtonVariant.text,
                  leadingIcon: const Icon(Icons.edit),
                  style: IconButton.styleFrom(
                    foregroundColor: customForeground,
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        );

        expect(find.text('Delete'), findsNothing);
        expect(find.byTooltip('Delete'), findsOneWidget);
        expect(iconColor(tester, Icons.delete), colorScheme.onError);

        final materials = tester
            .widgetList<Material>(
              find.descendant(
                of: find.byType(ThanksButton),
                matching: find.byType(Material),
              ),
            )
            .toList();
        expect(materials[0].color, colorScheme.error);

        expect(find.text('Custom'), findsNothing);
        expect(find.byTooltip('Custom'), findsOneWidget);
        expect(iconColor(tester, Icons.edit), customForeground);
      },
    );

    testWidgets('custom style overrides outlined foreground and side', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          ThanksButton(
            label: 'Outlined',
            variant: ThanksButtonVariant.outlined,
            style: OutlinedButton.styleFrom(
              foregroundColor: customForeground,
              side: const BorderSide(color: customBackground, width: 2),
            ),
            onPressed: () {},
          ),
        ),
      );

      final material = findButtonMaterial(tester);
      final shape = material.shape! as OutlinedBorder;
      expect(shape.side, const BorderSide(color: customBackground, width: 2));
      expect(textColor(tester, 'Outlined'), customForeground);
    });

    testWidgets('custom style overrides ThanksButton.icon foregroundColor', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          ThanksButton.icon(
            icon: const Icon(Icons.delete),
            tooltip: 'Custom Icon',
            variant: ThanksButtonVariant.text,
            style: IconButton.styleFrom(foregroundColor: customForeground),
            onPressed: () {},
          ),
        ),
      );

      expect(iconColor(tester, Icons.delete), customForeground);
    });

    testWidgets('custom style foregroundColor applies to loading spinner', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          ThanksButton(
            label: 'Loading',
            variant: ThanksButtonVariant.text,
            isLoading: true,
            style: TextButton.styleFrom(foregroundColor: customForeground),
            onPressed: () {},
          ),
        ),
      );

      final spinner = tester.widget<CircularProgressIndicator>(
        find.byType(CircularProgressIndicator),
      );
      expect(spinner.color, customForeground);
    });
  });

  group('Existing ThanksButtonColor mappings', () {
    testWidgets('primary, secondary, and tertiary use colorScheme colors', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildApp(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ThanksButton(
                label: 'Primary',
                color: ThanksButtonColor.primary,
                onPressed: () {},
              ),
              ThanksButton(
                label: 'Secondary',
                color: ThanksButtonColor.secondary,
                onPressed: () {},
              ),
              ThanksButton(
                label: 'Tertiary',
                color: ThanksButtonColor.tertiary,
                onPressed: () {},
              ),
            ],
          ),
        ),
      );

      final materials = tester
          .widgetList<Material>(
            find.descendant(
              of: find.byType(ThanksButton),
              matching: find.byType(Material),
            ),
          )
          .toList();

      expect(materials[0].color, colorScheme.primary);
      expect(textColor(tester, 'Primary'), colorScheme.onPrimary);
      expect(materials[1].color, colorScheme.secondary);
      expect(textColor(tester, 'Secondary'), colorScheme.onSecondary);
      expect(materials[2].color, colorScheme.tertiary);
      expect(textColor(tester, 'Tertiary'), colorScheme.onTertiary);
    });
  });
}
