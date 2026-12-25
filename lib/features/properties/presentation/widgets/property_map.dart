import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/presentation/providers/property_providers.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/models/geo_point.dart';
import 'package:url_launcher/url_launcher.dart';

LatLng toLatLng(GeoPoint point) => LatLng(point.latitude, point.longitude);

/// Location of one property, with an optional route from the user.
class PropertyMap extends ConsumerWidget {
  const PropertyMap({required this.property, super.key});

  final PropertySummary property;

  Future<void> _openMapsApp(BuildContext context, GeoPoint location) async {
    final opened = await launchUrl(
      Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': '${location.latitude},${location.longitude}',
      }),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      context.showMessage(context.l10n.errorUnexpected);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = property.location;
    if (location == null) return const SizedBox.shrink();
    final mapsEnabled = ref.watch(
      appConfigProvider.select((config) => config.mapsEnabled),
    );
    final provider = propertyRouteProvider(property.id);
    final route = ref.watch(provider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        if (mapsEnabled)
          ClipRRect(
            borderRadius: AppRadius.medium,
            child: SizedBox(
              height: 200,
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: toLatLng(location),
                  zoom: 14,
                ),
                // Static bitmap on Android: much cheaper inside a scroll view.
                liteModeEnabled:
                    Theme.of(context).platform == TargetPlatform.android,
                zoomControlsEnabled: false,
                myLocationButtonEnabled: false,
                markers: {
                  Marker(
                    markerId: MarkerId(property.id),
                    position: toLatLng(location),
                  ),
                },
                polylines: {
                  if (route.isNotEmpty)
                    Polyline(
                      polylineId: const PolylineId('route'),
                      points: route.map(toLatLng).toList(),
                      color: context.colors.primary,
                      width: 4,
                    ),
                },
              ),
            ),
          ),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            AppButton(
              label: context.l10n.openInMaps,
              icon: LucideIcons.mapPin,
              style: AppButtonStyle.outlined,
              onPressed: () => _openMapsApp(context, location),
            ),
            if (mapsEnabled && route.isEmpty)
              AppButton(
                label: context.l10n.showRoute,
                icon: LucideIcons.route,
                style: AppButtonStyle.text,
                onPressed: () => ref.read(provider.notifier).load(),
              ),
          ],
        ),
      ],
    );
  }
}
