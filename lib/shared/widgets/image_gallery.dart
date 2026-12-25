import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/app_image.dart';

/// Swipeable photos that open full screen with pinch to zoom.
class ImageGallery extends StatefulWidget {
  const ImageGallery({required this.urls, this.aspectRatio = 4 / 3, super.key});

  final List<String> urls;
  final double aspectRatio;

  @override
  State<ImageGallery> createState() => _ImageGalleryState();
}

class _ImageGalleryState extends State<ImageGallery> {
  int _index = 0;

  void _open(int index) => Navigator.of(context, rootNavigator: true)
      .push(
        MaterialPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) => _FullScreenGallery(urls: widget.urls, index: index),
        ),
      )
      .ignore();

  @override
  Widget build(BuildContext context) {
    final urls = widget.urls;
    if (urls.isEmpty) return AppImage(null, aspectRatio: widget.aspectRatio);
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        CarouselSlider.builder(
          itemCount: urls.length,
          options: CarouselOptions(
            aspectRatio: widget.aspectRatio,
            viewportFraction: 1,
            enableInfiniteScroll: false,
            onPageChanged: (index, _) => setState(() => _index = index),
          ),
          itemBuilder: (context, index, _) => GestureDetector(
            onTap: () => _open(index),
            child: AppImage(
              urls[index],
              semanticLabel: context.l10n.photoOf(index + 1, urls.length),
            ),
          ),
        ),
        if (urls.length > 1)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: AnimatedSmoothIndicator(
              activeIndex: _index,
              count: urls.length,
              effect: ScrollingDotsEffect(
                dotHeight: 7,
                dotWidth: 7,
                activeDotColor: context.colors.secondary,
                dotColor: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
}

class _FullScreenGallery extends StatefulWidget {
  const _FullScreenGallery({required this.urls, required this.index});

  final List<String> urls;
  final int index;

  @override
  State<_FullScreenGallery> createState() => _FullScreenGalleryState();
}

class _FullScreenGalleryState extends State<_FullScreenGallery> {
  late final _controller = PageController(initialPage: widget.index);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    appBar: AppBar(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
    ),
    body: PhotoViewGallery.builder(
      pageController: _controller,
      itemCount: widget.urls.length,
      builder: (context, index) => PhotoViewGalleryPageOptions(
        imageProvider: CachedNetworkImageProvider(widget.urls[index]),
        minScale: PhotoViewComputedScale.contained,
        maxScale: PhotoViewComputedScale.covered * 3,
      ),
    ),
  );
}
