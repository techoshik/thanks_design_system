import 'package:material_ui/material_ui.dart';
import 'package:thanks_design_system/thanks_design_system.dart';
import 'package:widgetbook/widgetbook.dart';

Widget buttonPlaygroundUseCase(BuildContext context) {
  final theme = Theme.of(context);
  final spacing = ThanksTheme.of(context).spacing;
  final label = context.knobs.string(
    label: 'Label',
    initialValue: 'Save Changes',
  );
  final variant = context.knobs.object.dropdown<ThanksButtonVariant>(
    label: 'Variant',
    options: ThanksButtonVariant.values,
    initialOption: ThanksButtonVariant.filled,
    labelBuilder: (v) => v.name,
  );
  final color = context.knobs.object.dropdown<ThanksButtonColor>(
    label: 'Color',
    options: ThanksButtonColor.values,
    initialOption: ThanksButtonColor.primary,
    labelBuilder: (c) => c.name,
  );
  final isLoading = context.knobs.boolean(
    label: 'Is Loading',
    initialValue: false,
  );
  final isExpanded = context.knobs.boolean(
    label: 'Is Expanded',
    initialValue: false,
  );
  final showLeadingIcon = context.knobs.boolean(
    label: 'Show Leading Icon',
    initialValue: true,
  );
  final showTrailingIcon = context.knobs.boolean(
    label: 'Show Trailing Icon',
    initialValue: false,
  );

  return Scaffold(
    backgroundColor: theme.scaffoldBackgroundColor,
    body: Center(
      child: Padding(
        padding: spacing.insetMedium,
        child: ThanksButton(
          label: label,
          variant: variant,
          color: color,
          isLoading: isLoading,
          isExpanded: isExpanded,
          leadingIcon: showLeadingIcon ? const Icon(Icons.check) : null,
          trailingIcon: showTrailingIcon
              ? const Icon(Icons.arrow_forward)
              : null,
          onPressed: () {},
        ),
      ),
    ),
  );
}

Widget buttonAllVariantsUseCase(BuildContext context) {
  final theme = Theme.of(context);
  final spacing = ThanksTheme.of(context).spacing;
  return Scaffold(
    backgroundColor: theme.scaffoldBackgroundColor,
    body: Center(
      child: SingleChildScrollView(
        padding: spacing.insetMedium,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Primary Color',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            spacing.spaceSmall,
            Wrap(
              spacing: spacing.medium,
              runSpacing: spacing.medium,
              children: [
                ThanksButton(
                  label: 'Filled Primary',
                  variant: ThanksButtonVariant.filled,
                  onPressed: () {},
                ),
                ThanksButton(
                  label: 'Outlined Primary',
                  variant: ThanksButtonVariant.outlined,
                  onPressed: () {},
                ),
                ThanksButton(
                  label: 'Text Primary',
                  variant: ThanksButtonVariant.text,
                  onPressed: () {},
                ),
              ],
            ),
            spacing.spaceMedium,
            Text(
              'Secondary Color',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            spacing.spaceSmall,
            Wrap(
              spacing: spacing.medium,
              runSpacing: spacing.medium,
              children: [
                ThanksButton(
                  label: 'Filled Secondary',
                  color: ThanksButtonColor.secondary,
                  variant: ThanksButtonVariant.filled,
                  onPressed: () {},
                ),
                ThanksButton(
                  label: 'Outlined Secondary',
                  color: ThanksButtonColor.secondary,
                  variant: ThanksButtonVariant.outlined,
                  onPressed: () {},
                ),
                ThanksButton(
                  label: 'Text Secondary',
                  color: ThanksButtonColor.secondary,
                  variant: ThanksButtonVariant.text,
                  onPressed: () {},
                ),
              ],
            ),
            spacing.spaceMedium,
            Text(
              'Tertiary Color',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            spacing.spaceSmall,
            Wrap(
              spacing: spacing.medium,
              runSpacing: spacing.medium,
              children: [
                ThanksButton(
                  label: 'Filled Tertiary',
                  color: ThanksButtonColor.tertiary,
                  variant: ThanksButtonVariant.filled,
                  onPressed: () {},
                ),
                ThanksButton(
                  label: 'Outlined Tertiary',
                  color: ThanksButtonColor.tertiary,
                  variant: ThanksButtonVariant.outlined,
                  onPressed: () {},
                ),
                ThanksButton(
                  label: 'Text Tertiary',
                  color: ThanksButtonColor.tertiary,
                  variant: ThanksButtonVariant.text,
                  onPressed: () {},
                ),
              ],
            ),
            spacing.spaceMedium,
            Text(
              'Error Color',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            spacing.spaceSmall,
            Wrap(
              spacing: spacing.medium,
              runSpacing: spacing.medium,
              children: [
                ThanksButton(
                  label: 'Filled Error',
                  color: ThanksButtonColor.error,
                  variant: ThanksButtonVariant.filled,
                  onPressed: () {},
                ),
                ThanksButton(
                  label: 'Outlined Error',
                  color: ThanksButtonColor.error,
                  variant: ThanksButtonVariant.outlined,
                  onPressed: () {},
                ),
                ThanksButton(
                  label: 'Text Error',
                  color: ThanksButtonColor.error,
                  variant: ThanksButtonVariant.text,
                  onPressed: () {},
                ),
              ],
            ),
            spacing.spaceMedium,
            Text(
              'Icon Buttons',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            spacing.spaceSmall,
            Wrap(
              spacing: spacing.medium,
              runSpacing: spacing.medium,
              children: [
                ThanksButton.icon(
                  icon: const Icon(Icons.add),
                  tooltip: 'Add Item',
                  variant: ThanksButtonVariant.filled,
                  onPressed: () {},
                ),
                ThanksButton.icon(
                  icon: const Icon(Icons.edit),
                  tooltip: 'Edit Item',
                  variant: ThanksButtonVariant.outlined,
                  onPressed: () {},
                ),
                ThanksButton.icon(
                  icon: const Icon(Icons.delete),
                  tooltip: 'Delete Item',
                  variant: ThanksButtonVariant.text,
                  onPressed: () {},
                ),
                ThanksButton.icon(
                  icon: const Icon(Icons.download),
                  tooltip: 'Loading',
                  isLoading: true,
                  variant: ThanksButtonVariant.filled,
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
