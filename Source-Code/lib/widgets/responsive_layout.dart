import 'package:material_ui/material_ui.dart';

enum DeviceSize { mobile, tablet, desktop }

abstract final class ResponsiveBreakpoints {
  static const double tablet = 600;
  static const double rail = 840;
  static const double desktop = 1100;

  static DeviceSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= desktop) return DeviceSize.desktop;
    if (width >= tablet) return DeviceSize.tablet;
    return DeviceSize.mobile;
  }

  static bool useNavigationRail(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= rail;

  static bool useExtendedRail(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktop;

  static double maxContentWidth(BuildContext context) {
    switch (of(context)) {
      case DeviceSize.desktop:
        return 1040;
      case DeviceSize.tablet:
        return 820;
      case DeviceSize.mobile:
        return double.infinity;
    }
  }
}

class ResponsiveContent extends StatelessWidget {
  const ResponsiveContent({
    super.key,
    required this.child,
    this.maxWidth,
  });

  final Widget child;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    final effectiveMax = maxWidth ?? ResponsiveBreakpoints.maxContentWidth(context);
    if (!effectiveMax.isFinite) return child;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: effectiveMax),
        child: child,
      ),
    );
  }
}
