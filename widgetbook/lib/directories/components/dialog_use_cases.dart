import 'package:material_ui/material_ui.dart';
import 'package:thanks_design_system/thanks_design_system.dart';
import 'package:widgetbook/widgetbook.dart';

Widget dialogPlaygroundUseCase(BuildContext context) {
  final thanksTheme = ThanksTheme.of(context);
  final spacing = thanksTheme.spacing;

  final maxFitSize = context.knobs.object.dropdown<FitSize>(
    label: 'maxFitSize',
    options: FitSize.values,
    initialOption: FitSize.mobile,
    labelBuilder: (s) =>
        '${s.name} (${s.maxWidth == double.infinity ? 'Infinity' : '${s.maxWidth.toInt()}px'})',
  );

  final title = context.knobs.string(
    label: 'Title',
    initialValue: 'Dialog Title',
  );

  final message = context.knobs.string(
    label: 'Message',
    initialValue: 'This dialog demonstrates strict minWidth and maxWidth sizing governed by maxFitSize.',
  );

  final useCustomContent = context.knobs.boolean(
    label: 'Use Custom Content',
    initialValue: true,
  );

  final wrapContentInCard = context.knobs.boolean(
    label: 'Wrap Content in Card',
    initialValue: true,
  );

  final contentCardPadding = context.knobs.object.dropdown<ThanksCardSpacing>(
    label: 'Content Card Padding',
    options: ThanksCardSpacing.values,
    initialOption: ThanksCardSpacing.medium,
    labelBuilder: (s) => s.name,
  );

  final scrollable = context.knobs.boolean(
    label: 'Scrollable',
    initialValue: true,
  );

  final barrierDismissible = context.knobs.boolean(
    label: 'Barrier Dismissible',
    initialValue: true,
  );

  final showActions = context.knobs.boolean(
    label: 'Show Actions',
    initialValue: true,
  );

  final isDestructive = context.knobs.boolean(
    label: 'Destructive Primary Action',
    initialValue: false,
  );

  void openDialog() {
    ThanksDialog.show<void>(
      context: context,
      title: title.isEmpty ? null : title,
      message: useCustomContent ? null : message,
      content: useCustomContent
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(message, style: Theme.of(context).textTheme.bodyMedium),
                spacing.spaceMedium,
                const TextField(
                  decoration: InputDecoration(
                    labelText: 'Sample Input Field',
                    hintText: 'Type something...',
                  ),
                ),
                spacing.spaceSmall,
                Row(
                  children: [
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(labelText: 'Row Field 1'),
                      ),
                    ),
                    spacing.spaceSmall,
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(labelText: 'Row Field 2'),
                      ),
                    ),
                  ],
                ),
              ],
            )
          : null,
      scrollable: scrollable,
      barrierDismissible: barrierDismissible,
      wrapContentInCard: wrapContentInCard,
      contentCardPadding: contentCardPadding,
      maxFitSize: maxFitSize,
      actions: showActions
          ? [
              ThanksDialogAction.secondary(
                label: 'Cancel',
                onPressed: () => ThanksNavigator.pop(),
              ),
              if (isDestructive)
                ThanksDialogAction.primaryDestructive(
                  label: 'Delete',
                  onPressed: () => ThanksNavigator.pop(),
                )
              else
                ThanksDialogAction.primary(
                  label: 'Confirm',
                  onPressed: () => ThanksNavigator.pop(),
                ),
            ]
          : const [],
    );
  }

  void openConfirm() {
    ThanksDialog.confirm(
      context: context,
      title: title.isEmpty ? null : title,
      message: message,
      isDestructive: isDestructive,
      barrierDismissible: barrierDismissible,
      maxFitSize: maxFitSize,
    );
  }

  void openNotice() {
    ThanksDialog.notice(
      context: context,
      title: title.isEmpty ? null : title,
      message: message,
      barrierDismissible: barrierDismissible,
      maxFitSize: maxFitSize,
    );
  }

  return _DialogPlaygroundView(
    maxFitSize: maxFitSize,
    title: title,
    message: message,
    useCustomContent: useCustomContent,
    onOpenDialog: openDialog,
    onOpenConfirm: openConfirm,
    onOpenNotice: openNotice,
  );
}

Widget dialogTabletFormUseCase(BuildContext context) {
  void openTabletForm() {
    ThanksDialog.show<void>(
      context: context,
      title: 'Create Product Request',
      maxFitSize: FitSize.tablet,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Tablet form locked to FitSize.tablet (800px minWidth and maxWidth).',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          ThanksSpacing.spaceMedium,
          const TextField(
            decoration: InputDecoration(
              labelText: 'Product Name',
              hintText: 'e.g. Organic Almond Milk 1L',
            ),
          ),
          ThanksSpacing.spaceSmall,
          const Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Category',
                    hintText: 'Select category',
                  ),
                ),
              ),
              ThanksSpacing.spaceSmall,
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Manufacturer',
                    hintText: 'Brand / Manufacturer',
                  ),
                ),
              ),
            ],
          ),
          ThanksSpacing.spaceSmall,
          const Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Unit Price',
                    hintText: '0.00',
                  ),
                ),
              ),
              ThanksSpacing.spaceSmall,
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Case Price',
                    hintText: '0.00',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        ThanksDialogAction.secondary(
          label: 'Cancel',
          onPressed: () => ThanksNavigator.pop(),
        ),
        ThanksDialogAction.primary(
          label: 'Submit Request',
          onPressed: () => ThanksNavigator.pop(),
        ),
      ],
    );
  }

  return Center(
    child: Padding(
      padding: const EdgeInsets.all(ThanksSpacing.medium),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'FitSize.tablet Multi-Column Form',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          ThanksSpacing.spaceSmall,
          Text(
            'Demonstrates strict 800px dialog width without shrink-wrapping.',
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: ThanksTheme.of(context).textSecondary),
          ),
          ThanksSpacing.spaceMedium,
          ThanksButton(
            label: 'Open Tablet Form Dialog',
            variant: ThanksButtonVariant.filled,
            leadingIcon: const Icon(Icons.open_in_new),
            onPressed: openTabletForm,
          ),
        ],
      ),
    ),
  );
}

Widget dialogResponsiveUseCase(BuildContext context) {
  final thanksTheme = ThanksTheme.of(context);
  final spacing = thanksTheme.spacing;

  final maxFitSize = context.knobs.object.dropdown<FitSize>(
    label: 'maxFitSize',
    options: FitSize.values,
    initialOption: FitSize.tablet,
    labelBuilder: (s) =>
        '${s.name} (${s.maxWidth == double.infinity ? 'Infinity' : '${s.maxWidth.toInt()}px'})',
  );

  final title = context.knobs.string(
    label: 'Title',
    initialValue: 'Order #1042',
  );

  final showTitleWidget = context.knobs.boolean(
    label: 'Show Title Widget',
    initialValue: true,
  );

  final subtitle = context.knobs.string(
    label: 'Subtitle',
    initialValue: 'Created 2 hours ago by Alex',
  );

  final showSubtitleWidget = context.knobs.boolean(
    label: 'Show Subtitle Widget',
    initialValue: true,
  );

  final showCloseButton = context.knobs.boolean(
    label: 'Show Close Button',
    initialValue: true,
  );

  final barrierDismissible = context.knobs.boolean(
    label: 'Barrier Dismissible',
    initialValue: true,
  );

  final showActions = context.knobs.boolean(
    label: 'Show Actions',
    initialValue: true,
  );

  final multipleActions = context.knobs.boolean(
    label: 'Multiple Actions',
    initialValue: true,
  );

  void openResponsiveDialog() {
    ThanksDialog.showResponsive<void>(
      context: context,
      useRootNavigator: false,
      title: title.isEmpty ? null : title,
      titleWidget: showTitleWidget
          ? const ThanksStatusBadge(
              label: 'Published',
              tone: ThanksBadgeTone.success,
            )
          : null,
      subtitle: subtitle.isEmpty ? null : subtitle,
      subtitleWidget: showSubtitleWidget
          ? const ThanksStatusBadge(
              label: 'v2.4',
              tone: ThanksBadgeTone.neutral,
            )
          : null,
      showCloseButton: showCloseButton,
      barrierDismissible: barrierDismissible,
      maxFitSize: maxFitSize,
      actions: showActions
          ? [
              if (multipleActions)
                ThanksButton(
                  label: 'Cancel',
                  variant: ThanksButtonVariant.outlined,
                  onPressed: () => ThanksNavigator.pop(),
                ),
              ThanksButton(
                label: 'Save',
                variant: ThanksButtonVariant.filled,
                onPressed: () => ThanksNavigator.pop(),
              ),
            ]
          : const [],
      child: ListView(
        padding: spacing.insetMedium,
        children: [
          Text(
            'Responsive Side-Panel / Full-Screen Dialog',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          spacing.spaceSmall,
          Text(
            'Docks on the right on tablet/desktop up to maxFitSize (${maxFitSize.name}) and fills the viewport on mobile.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: thanksTheme.textSecondary,
            ),
          ),
          spacing.spaceMedium,
          const TextField(
            decoration: InputDecoration(
              labelText: 'Customer Name',
              hintText: 'Enter customer name',
            ),
          ),
          spacing.spaceSmall,
          const TextField(
            decoration: InputDecoration(
              labelText: 'Notes',
              hintText: 'Add internal notes...',
            ),
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  return Center(
    child: Padding(
      padding: EdgeInsets.all(spacing.medium),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'ThanksDialog.showResponsive()',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          spacing.spaceSmall,
          Text(
            'Left back button, title + optional titleWidget, subtitle + optional subtitleWidget, and right-aligned header actions.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: thanksTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          spacing.spaceMedium,
          ThanksButton(
            label: 'Open Responsive Dialog',
            variant: ThanksButtonVariant.filled,
            leadingIcon: const Icon(Icons.view_sidebar_outlined),
            onPressed: openResponsiveDialog,
          ),
        ],
      ),
    ),
  );
}

class _DialogPlaygroundView extends StatelessWidget {
  const _DialogPlaygroundView({
    required this.maxFitSize,
    required this.title,
    required this.message,
    required this.useCustomContent,
    required this.onOpenDialog,
    required this.onOpenConfirm,
    required this.onOpenNotice,
  });

  final FitSize maxFitSize;
  final String title;
  final String message;
  final bool useCustomContent;
  final VoidCallback onOpenDialog;
  final VoidCallback onOpenConfirm;
  final VoidCallback onOpenNotice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final thanksTheme = ThanksTheme.of(context);
    final spacing = thanksTheme.spacing;

    final widthText = maxFitSize.maxWidth == double.infinity
        ? 'Infinity'
        : '${maxFitSize.maxWidth.toInt()} px';

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Padding(
          padding: EdgeInsets.all(spacing.medium),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ThanksCard(
                variant: ThanksCardVariant.filledOutlined,
                padding: ThanksCardSpacing.medium,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.aspect_ratio,
                          color: thanksTheme.primary.main,
                          size: ThanksSpacing.iconMedium,
                        ),
                        spacing.spaceSmall,
                        Text(
                          'Sizing Diagnostics',
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    spacing.spaceSmall,
                    Text(
                      'maxFitSize: ${maxFitSize.name}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'minWidth: $widthText | maxWidth: $widthText',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: thanksTheme.textSecondary,
                      ),
                    ),
                    spacing.spaceSmall,
                    Text(
                      'Strict sizing ensures the dialog occupies exactly the decided width on large screens with zero shrink-wrapping, while gracefully clamping to available viewport width on small screens.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              spacing.spaceMedium,
              Wrap(
                spacing: spacing.small,
                runSpacing: spacing.small,
                alignment: WrapAlignment.center,
                children: [
                  ThanksButton(
                    label: 'ThanksDialog.show()',
                    variant: ThanksButtonVariant.filled,
                    leadingIcon: const Icon(Icons.open_in_browser),
                    onPressed: onOpenDialog,
                  ),
                  ThanksButton(
                    label: 'ThanksDialog.confirm()',
                    variant: ThanksButtonVariant.outlined,
                    leadingIcon: const Icon(Icons.help_outline),
                    onPressed: onOpenConfirm,
                  ),
                  ThanksButton(
                    label: 'ThanksDialog.notice()',
                    variant: ThanksButtonVariant.text,
                    leadingIcon: const Icon(Icons.info_outline),
                    onPressed: onOpenNotice,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
