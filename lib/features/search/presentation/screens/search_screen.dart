import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/localization/app_settings.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/core/analytics/analytics_service.dart';
import 'package:travluv/core/utils/time_zones.dart';
import 'package:travluv/features/hourly_stays/domain/hourly_stay_policy.dart';
import 'package:travluv/features/hourly_stays/presentation/widgets/hourly_slot_picker.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/features/properties/presentation/providers/property_providers.dart';
import 'package:travluv/features/search/presentation/providers/search_controller.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_search_field.dart';
import 'package:travluv/shared/components/count_stepper.dart';
import 'package:travluv/shared/components/date_field.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/responsive.dart';

String propertyTypeLabel(AppLocalizations l10n, PropertyType type) =>
    switch (type) {
      PropertyType.hotel => l10n.typeHotel,
      PropertyType.homestay => l10n.typeHomestay,
      PropertyType.villa => l10n.typeVilla,
      PropertyType.apartment => l10n.typeApartment,
      PropertyType.resort => l10n.typeResort,
      PropertyType.hostel => l10n.typeHostel,
      PropertyType.other => l10n.typeOther,
    };

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  void _search(BuildContext context, WidgetRef ref) {
    final filter = ref.read(staySearchControllerProvider);
    ref.read(staySearchControllerProvider.notifier).rememberQuery().ignore();
    ref.read(analyticsProvider).track(AnalyticsEvent.search, {
      'kind': filter.kind.name,
    });
    context.push(AppRoutes.staysFor(filter)).ignore();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final filter = ref.watch(staySearchControllerProvider);
    final controller = ref.read(staySearchControllerProvider.notifier);
    final hourlyEnabled = ref.watch(
      appConfigProvider.select((config) => config.features.hourlyStays),
    );
    final today = TimeZones.today(
      ref.watch(appSettingsControllerProvider.select((s) => s.timezone)),
    );
    final recent = ref.watch(recentSearchesProvider).value ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.search)),
      body: ReadableBody(
        children: [
          AppSearchField(
            // Rebuilt when a recent search replaces the text.
            key: ValueKey(recent.contains(filter.query) ? filter.query : ''),
            hint: l10n.searchHint,
            initialValue: filter.query,
            onChanged: controller.setQuery,
            onSubmitted: (_) => _search(context, ref),
          ),
          if (recent.isNotEmpty)
            Wrap(
              spacing: 8,
              children: [
                for (final query in recent.take(5))
                  ActionChip(
                    avatar: const Icon(LucideIcons.history, size: 16),
                    label: Text(query),
                    onPressed: () {
                      controller.setQuery(query);
                      _search(context, ref);
                    },
                  ),
              ],
            ),
          if (hourlyEnabled)
            SegmentedButton<StayKind>(
              segments: [
                ButtonSegment(
                  value: StayKind.overnight,
                  icon: const Icon(LucideIcons.moon),
                  label: Text(l10n.overnight),
                ),
                ButtonSegment(
                  value: StayKind.hourly,
                  icon: const Icon(LucideIcons.clock),
                  label: Text(l10n.hourly),
                ),
              ],
              selected: {filter.kind},
              onSelectionChanged: (selected) =>
                  controller.setKind(selected.first),
            ),
          if (filter.isHourly) ...[
            DateField(
              label: l10n.date,
              value: filter.date ?? today,
              first: today,
              last: today.add(
                const Duration(days: HourlyStayPolicy.defaultWindowDays),
              ),
              onChanged: controller.setDate,
            ),
            HourlyDurationSelector(
              hours: filter.hours,
              onChanged: controller.setHours,
            ),
          ] else
            DateRangeField(
              label: l10n.dates,
              start: filter.checkIn ?? today,
              end: filter.checkOut ?? today.add(const Duration(days: 1)),
              first: today,
              last: today.add(const Duration(days: 365)),
              onChanged: controller.setDates,
            ),
          CountStepper(
            label: l10n.guests,
            value: filter.guests,
            onChanged: controller.setGuests,
          ),
          CountStepper(
            label: l10n.rooms,
            value: filter.rooms,
            max: 10,
            onChanged: controller.setRooms,
          ),
          Text(l10n.propertyType, style: context.text.titleSmall),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final type in PropertyType.values)
                FilterChip(
                  label: Text(propertyTypeLabel(l10n, type)),
                  selected: filter.types.contains(type),
                  onSelected: (_) => controller.toggleType(type),
                ),
            ],
          ),
          AppButton(
            label: l10n.search,
            icon: LucideIcons.search,
            onPressed: () => _search(context, ref),
          ),
          const _RecentlyViewed(),
        ],
      ),
    );
  }
}

class _RecentlyViewed extends ConsumerWidget {
  const _RecentlyViewed();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(recentlyViewedProvider).value ?? const [];
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.recentlyViewed, style: context.text.titleMedium),
        for (final property in items.take(5))
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(property.name),
            subtitle: Text('${property.city}, ${property.country}'),
            trailing: const Icon(LucideIcons.chevronRight),
            onTap: () => context.push(AppRoutes.property(property.id)),
          ),
      ],
    );
  }
}
