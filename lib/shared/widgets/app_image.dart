import 'package:cached_network_image/cached_network_image.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

/// Network image decoded at the size it is shown. A 12 MP photo decoded at
/// full size takes about 48 MB of memory; a card needs a fraction of that.
class AppImage extends StatelessWidget {
  const AppImage(
    this.url, {
    this.aspectRatio,
    this.borderRadius,
    this.semanticLabel,
    super.key,
  });

  final String? url;
  final double? aspectRatio;
  final BorderRadius? borderRadius;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    Widget image = LayoutBuilder(
      builder: (context, constraints) {
        final placeholder = ColoredBox(
          color: context.colors.surfaceContainerHigh,
          child: Center(
            child: Icon(
              LucideIcons.image,
              color: context.colors.onSurfaceVariant,
            ),
          ),
        );
        final url = this.url;
        if (url == null || url.isEmpty) return placeholder;
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        return CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          memCacheWidth: (width * MediaQuery.devicePixelRatioOf(context))
              .round(),
          fadeInDuration: AppDurations.fast,
          placeholder: (context, _) =>
              ColoredBox(color: context.colors.surfaceContainerHigh),
          errorWidget: (_, _, _) => placeholder,
        );
      },
    );
    if (aspectRatio != null) {
      image = AspectRatio(aspectRatio: aspectRatio!, child: image);
    }
    if (borderRadius != null) {
      image = ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return Semantics(
      image: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: image,
    );
  }
}
