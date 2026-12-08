import 'package:material_ui/material_ui.dart';

import '../foundations/spacing.dart';
import '../foundations/theme.dart';

/// The visual surface treatment used by [ThanksCard].
enum ThanksCardVariant {
  /// Transparent background and no border. Useful for logical grouping without
  /// visual boundaries.
  none,

  /// Solid surface background with no border.
  filled,

  /// Transparent background with an outline border.
  outlined,

  /// Solid surface background with an outline border.
  filledOutlined,
}

/// Spacing preset sizes for [ThanksCard] padding, margin, and radius.
enum ThanksCardSpacing {
  /// Zero spacing (`0px`).
  none,

  /// Compact spacing (`8px`).
  small,

  /// Standard spacing (`16px`).
  medium;

  /// Returns the corresponding symmetric [EdgeInsets].
  EdgeInsets get insets => switch (this) {
    ThanksCardSpacing.none => EdgeInsets.zero,
    ThanksCardSpacing.small => const EdgeInsets.all(ThanksSpacing.small),
    ThanksCardSpacing.medium => const EdgeInsets.all(ThanksSpacing.medium),
  };

  /// Returns the corresponding [BorderRadius].
  BorderRadius get borderRadius => switch (this) {
    ThanksCardSpacing.none => BorderRadius.zero,
    ThanksCardSpacing.small => BorderRadius.circular(ThanksSpacing.radiusSmall),
    ThanksCardSpacing.medium => BorderRadius.circular(
      ThanksSpacing.radiusMedium,
    ),
  };

  /// Returns the radius value in pixels.
  double get radius => switch (this) {
    ThanksCardSpacing.none => 0,
    ThanksCardSpacing.small => ThanksSpacing.radiusSmall,
    ThanksCardSpacing.medium => ThanksSpacing.radiusMedium,
  };
}

/// The placement of the title, subtitle, and actions relative to the card surface.
enum ThanksCardHeaderPosition {
  /// Places the header outside and above the card surface container.
  ///
  /// **When to use [outside]:**
  /// - **Page & Form Sections**: Use for section-level groupings (e.g., "Personal
  ///   Details", "Security & Login", "Billing Information").
  /// - **Settings Screens**: Where a label and descriptive subtitle sit above
  ///   an inset card container holding form controls or list items.
  /// - **Main Page Cards**: Keeps the card surface clean and focused on content
  ///   without visual competition from header elements.
  outside,

  /// Places the header inside the card surface container, above the content child.
  ///
  /// **When to use [inside]:**
  /// - **Self-Contained Tiles & Widgets**: Metric cards, KPI tiles, pricing plan
  ///   cards, and dashboard overview items.
  /// - **Interactive & Tappable Cards**: Cards with [onTap] callbacks where the
  ///   header needs to be part of the interactive surface with hover/tap ripples.
  /// - **Grid & List Items**: Multiple cards arranged in a grid or list where
  ///   each card is an independent entity.
  /// - **Nested Sub-Cards**: When a card is placed inside a larger outer main card.
  inside,
}

/// A standard card surface for Thanks applications.
///
/// Can be used as a top-level page card or nested within other cards.
/// Supports [variant] surface styling (`none`, `filled`, `outlined`, `filledOutlined`),
/// customizable [padding], [margin], and [radius] spacing presets, [onTap] interactions,
/// and header placement via [headerPosition] (`outside` or `inside`).
///
/// Use [ThanksCardHeaderPosition.outside] for page sections and form groups, or
/// [ThanksCardHeaderPosition.inside] for self-contained tiles, interactive cards,
/// and nested widgets.
class ThanksCard extends StatelessWidget {
  const ThanksCard({
    super.key,
    required this.child,
    this.variant = .none,
    this.padding = .none,
    this.margin = .none,
    this.radius = .none,
    this.headerPosition = ThanksCardHeaderPosition.outside,
    this.leadingWidget,
    this.title,
    this.titleWidget,
    this.subtitle,
    this.subtitleWidget,
    this.actions = const [],
    this.customPadding,
    this.customMargin,
    this.customBorderRadius,
    this.backgroundColor,
    this.borderColor,
    this.showDivider = false,
    this.onTap,
  });

  /// The primary content rendered inside the card.
  final Widget child;

  final Widget? leadingWidget;

  /// The header title displayed in the card header.
  final String? title;
  final Widget? titleWidget;

  /// The secondary text displayed beneath [title].
  final String? subtitle;
  final Widget? subtitleWidget;

  /// Action widgets rendered to the right of [title] and [subtitle].
  final List<Widget> actions;

  /// Whether the header is rendered [outside] (above) or [inside] the card surface.
  ///
  /// See [ThanksCardHeaderPosition] for detailed placement guidelines.
  final ThanksCardHeaderPosition headerPosition;

  /// The visual treatment of the card container.
  final ThanksCardVariant variant;

  /// Internal padding preset for the card content.
  final ThanksCardSpacing padding;

  /// External margin preset around the entire card widget.
  final ThanksCardSpacing margin;

  /// Corner radius preset for the card surface container. Defaults to [ThanksCardSpacing.medium].
  final ThanksCardSpacing radius;

  /// Explicit internal padding overriding [padding].
  final EdgeInsetsGeometry? customPadding;

  /// Explicit external margin overriding [margin].
  final EdgeInsetsGeometry? customMargin;

  /// Optional custom border radius for the card surface overriding [radius].
  final BorderRadiusGeometry? customBorderRadius;

  /// Optional explicit background color overriding the variant background color.
  final Color? backgroundColor;

  /// Optional explicit border color overriding the variant border color.
  final Color? borderColor;

  /// Optional callback invoked when the card is tapped.
  final VoidCallback? onTap;

  /// Whether to render a divider between the inside header and the [child].
  ///
  /// Only applies when [headerPosition] is [ThanksCardHeaderPosition.inside]
  /// and a header is present.
  final bool showDivider;

  bool get _hasHeader =>
      title != null ||
      titleWidget != null ||
      subtitle != null ||
      subtitleWidget != null ||
      actions.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final thanksTheme = ThanksTheme.of(context);
    final surfaceColor = thanksTheme.surface.panel;
    final defaultBorderColor = thanksTheme.borderSubtle;
    final effectiveBorderColor = borderColor ?? defaultBorderColor;

    final effectiveMargin = customMargin ?? margin.insets;
    final effectivePadding = customPadding ?? padding.insets;
    final effectiveRadius = customBorderRadius ?? radius.borderRadius;

    final isOutsideHeader =
        _hasHeader && headerPosition == ThanksCardHeaderPosition.outside;
    final isInsideHeader =
        _hasHeader && headerPosition == ThanksCardHeaderPosition.inside;

    Widget surfaceContent;

    if (isInsideHeader) {
      final headerWidget = _buildHeader(context);
      surfaceContent = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          headerWidget,
          if (showDivider) Divider(color: effectiveBorderColor, height: 1),
          Padding(padding: effectivePadding, child: child),
        ],
      );
    } else {
      surfaceContent = Padding(padding: effectivePadding, child: child);
    }

    // Build the visual card surface
    final surface = _buildSurface(
      context: context,
      surfaceColor: surfaceColor,
      defaultBorderColor: defaultBorderColor,
      borderRadius: effectiveRadius,
      content: surfaceContent,
      backgroundColor: backgroundColor,
      borderColor: borderColor,
    );

    Widget rootWidget;
    if (isOutsideHeader) {
      final headerWidget = _buildHeader(context);
      rootWidget = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [headerWidget, surface],
      );
    } else {
      rootWidget = surface;
    }

    if (effectiveMargin != EdgeInsets.zero) {
      rootWidget = Padding(padding: effectiveMargin, child: rootWidget);
    }

    return rootWidget;
  }

  Widget _buildHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final defaultHeaderPadding = EdgeInsets.fromLTRB(
      ThanksSpacing.medium,
      ThanksSpacing.medium,
      ThanksSpacing.medium,
      ThanksSpacing.small,
    );

    return Padding(
      padding: defaultHeaderPadding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (leadingWidget != null) ...[
            ?leadingWidget,
            ThanksSpacing.spaceMedium,
          ],

          if (title != null ||
              titleWidget != null ||
              subtitle != null ||
              subtitleWidget != null)
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null || titleWidget != null)
                    Row(
                      spacing: ThanksSpacing.medium,
                      children: [
                        if (title != null)
                          Flexible(
                            child: Text(title!, style: textTheme.titleMedium),
                          ),
                        ?titleWidget,
                      ],
                    ),

                  if (subtitle != null || subtitleWidget != null)
                    Row(
                      spacing: ThanksSpacing.medium,
                      children: [
                        if (subtitle != null)
                          Flexible(
                            child: Text(
                              subtitle!,
                              style: textTheme.bodySmall?.copyWith(
                                color: ThanksTheme.of(context).textSecondary,
                              ),
                            ),
                          ),
                        ?subtitleWidget,
                      ],
                    ),
                ],
              ),
            )
          else
            const Spacer(),

          if (actions.isNotEmpty) ...[
            ThanksSpacing.spaceSmall,
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: ThanksSpacing.small,
              children: actions,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSurface({
    required BuildContext context,
    required Color surfaceColor,
    required Color defaultBorderColor,
    required BorderRadiusGeometry borderRadius,
    required Widget content,
    Color? backgroundColor,
    Color? borderColor,
  }) {
    final effectiveBorderColor = borderColor ?? defaultBorderColor;
    final (defaultBackgroundColor, border) = switch (variant) {
      ThanksCardVariant.none => (
        Colors.transparent,
        borderColor != null ? Border.all(color: borderColor) : null,
      ),
      ThanksCardVariant.filled => (
        surfaceColor,
        borderColor != null ? Border.all(color: borderColor) : null,
      ),
      ThanksCardVariant.outlined => (
        Colors.transparent,
        Border.all(color: effectiveBorderColor),
      ),
      ThanksCardVariant.filledOutlined => (
        surfaceColor,
        Border.all(color: effectiveBorderColor),
      ),
    };

    final effectiveBackgroundColor = backgroundColor ?? defaultBackgroundColor;

    if (onTap != null) {
      return Material(
        color: effectiveBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: border == null ? BorderSide.none : border.top,
        ),
        clipBehavior: Clip.hardEdge,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius.resolve(Directionality.of(context)),
          child: content,
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        border: border,
        borderRadius: borderRadius,
      ),
      clipBehavior: Clip.hardEdge,
      child: content,
    );
  }
}
