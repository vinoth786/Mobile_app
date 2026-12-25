import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/properties/presentation/providers/property_providers.dart';
import 'package:travluv/features/properties/presentation/widgets/property_card.dart';
import 'package:travluv/features/properties/presentation/widgets/property_map.dart';
import 'package:travluv/shared/components/app_states.dart';

class NearbyScreen extends ConsumerWidget {
  const NearbyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nearby = ref.watch(nearbyStaysProvider);
    final mapsEnabled = ref.watch(
      appConfigProvider.select((config) => config.mapsEnabled),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(nearby.value?.city ?? context.l10n.nearbyStays),
      ),
      body: AsyncView(
        value: nearby,
        onRetry: () => ref.invalidate(nearbyStaysProvider),
        builder: (data) => Column(
          children: [
            if (mapsEnabled)
              Expanded(
                flex: 2,
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: toLatLng(data.center),
                    zoom: 12,
                  ),
                  myLocationEnabled: true,
                  markers: {
                    for (final stay in data.stays)
                      if (stay.location != null)
                        Marker(
                          markerId: MarkerId(stay.id),
                          position: toLatLng(stay.location!),
                          infoWindow: InfoWindow(
                            title: stay.name,
                            onTap: () =>
                                context.push(AppRoutes.property(stay.id)),
                          ),
                        ),
                  },
                ),
              ),
            Expanded(
              flex: 3,
              child: data.stays.isEmpty
                  ? EmptyState(title: context.l10n.noStaysTitle)
                  : ListView.separated(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      itemCount: data.stays.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.lg),
                      itemBuilder: (_, index) =>
                          PropertyCard(property: data.stays[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
