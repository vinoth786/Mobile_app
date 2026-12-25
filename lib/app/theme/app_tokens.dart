import 'package:material_ui/material_ui.dart';

/// 4-point spacing scale.
abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;

  static const page = EdgeInsetsDirectional.symmetric(horizontal: lg);
}

abstract final class AppRadius {
  static const sm = Radius.circular(8);
  static const md = Radius.circular(12);
  static const lg = Radius.circular(20);

  static const small = BorderRadius.all(sm);
  static const medium = BorderRadius.all(md);
  static const large = BorderRadius.all(lg);
}

abstract final class AppShadows {
  /// One soft shadow, reserved for surfaces that float above content.
  static const raised = [
    BoxShadow(color: Color(0x1F2A2131), blurRadius: 16, offset: Offset(0, 4)),
  ];
}

abstract final class AppDurations {
  static const fast = Duration(milliseconds: 150);
  static const normal = Duration(milliseconds: 250);
}

abstract final class AppBreakpoints {
  static const tablet = 600.0;
  static const desktop = 1024.0;

  /// Longest comfortable width for forms and text.
  static const readable = 640.0;
}
