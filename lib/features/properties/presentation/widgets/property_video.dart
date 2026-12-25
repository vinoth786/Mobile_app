import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:video_player/video_player.dart';

/// Loads the video only after a tap, so that opening a property costs no
/// mobile data.
class PropertyVideo extends StatefulWidget {
  const PropertyVideo({required this.url, super.key});

  final String url;

  @override
  State<PropertyVideo> createState() => _PropertyVideoState();
}

class _PropertyVideoState extends State<PropertyVideo> {
  VideoPlayerController? _controller;

  Future<void> _start() async {
    final controller = VideoPlayerController.networkUrl(Uri.parse(widget.url));
    try {
      await controller.initialize();
    } on Exception {
      await controller.dispose();
      if (mounted) context.showMessage(context.l10n.errorUnexpected);
      return;
    }
    if (!mounted) return controller.dispose();
    setState(() => _controller = controller);
    await controller.play();
  }

  @override
  void dispose() {
    _controller?.dispose().ignore();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) {
      return AppButton(
        label: context.l10n.playVideo,
        icon: LucideIcons.play,
        style: AppButtonStyle.outlined,
        onPressed: _start,
      );
    }
    return ClipRRect(
      borderRadius: AppRadius.medium,
      child: AspectRatio(
        aspectRatio: controller.value.aspectRatio,
        child: ValueListenableBuilder(
          valueListenable: controller,
          builder: (context, value, child) => InkWell(
            onTap: value.isPlaying ? controller.pause : controller.play,
            child: Stack(
              alignment: Alignment.center,
              children: [
                child!,
                if (!value.isPlaying)
                  const Icon(LucideIcons.play, size: 48, color: Colors.white),
              ],
            ),
          ),
          child: VideoPlayer(controller),
        ),
      ),
    );
  }
}
