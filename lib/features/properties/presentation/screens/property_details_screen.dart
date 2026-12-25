import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/analytics/analytics_service.dart';
import 'package:travluv/core/utils/time_zones.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/hotels/domain/entities/room.dart';
import 'package:travluv/features/hotels/presentation/widgets/room_picker.dart';
import 'package:travluv/features/hourly_stays/domain/entities/hourly_slot.dart';
import 'package:travluv/features/hourly_stays/presentation/widgets/hourly_slot_picker.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/features/properties/presentation/providers/property_providers.dart';
import 'package:travluv/features/properties/presentation/widgets/property_map.dart';
import 'package:travluv/features/properties/presentation/widgets/property_video.dart';
import 'package:travluv/features/wishlist/presentation/widgets/wishlist_button.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/count_stepper.dart';
import 'package:travluv/shared/components/date_field.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/image_gallery.dart';
import 'package:travluv/shared/widgets/rating_label.dart';
import 'package:travluv/shared/widgets/responsive.dart';

class PropertyDetailsScreen extends ConsumerStatefulWidget {
  const PropertyDetailsScreen({
    required this.propertyId,
    required this.filter,
    super.key,
  });

  final String propertyId;
  final StayFilter filter;

  @override
  ConsumerState<PropertyDetailsScreen> createState() =>
      _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends ConsumerState<PropertyDetailsScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(analyticsProvider).track(AnalyticsEvent.viewProperty, {
      'property_id': widget.propertyId,
    });
  }

  Future<void> _share(PropertySummary property) async {
    final box = context.findRenderObject() as RenderBox?;
    final link = Uri.https(
      ref.read(appConfigProvider).webHost,
      AppRoutes.property(property.id),
    );
    await SharePlus.instance.share(
      ShareParams(
        uri: link,
        subject: property.name,
        // iPad needs an anchor for the share popover.
        sharePositionOrigin: box == null
            ? null
            : box.localToGlobal(Offset.zero) & box.size,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = propertyDetailsProvider(widget.propertyId);
    final details = ref.watch(provider);
    final summary = details.value?.summary;
    return Scaffold(
      appBar: AppBar(
        actions: [
          if (summary != null)
            IconButton(
              tooltip: context.l10n.share,
              icon: const Icon(LucideIcons.share2),
              onPressed: () => _share(summary),
            ),
          WishlistButton(propertyId: widget.propertyId),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: AsyncView(
        value: details,
        onRetry: () => ref.invalidate(provider),
        builder: (property) => ReadableBody(
          children: [
            ClipRRect(
              borderRadius: AppRadius.medium,
              child: ImageGallery(urls: property.photoUrls),
            ),
            Text(property.summary.name, style: context.text.headlineSmall),
            Text(
              property.address ??
                  '${property.summary.city}, ${property.summary.country}',
            ),
            InkWell(
              onTap: () =>
                  context.push(AppRoutes.propertyReviews(widget.propertyId)),
              child: Row(
                children: [
                  RatingLabel(
                    rating: property.summary.rating,
                    count: property.summary.reviewCount,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    context.l10n.reviews,
                    style: context.text.labelMedium?.copyWith(
                      color: context.colors.primary,
                    ),
                  ),
                ],
              ),
            ),
            if (property.hostName != null)
              Text(context.l10n.hostedBy(property.hostName!)),
            Text(property.description),
            if (property.videoUrl != null)
              PropertyVideo(url: property.videoUrl!),
            if (property.amenities.isNotEmpty)
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final amenity in property.amenities)
                    Chip(label: Text(amenity)),
                ],
              ),
            PropertyMap(property: property.summary),
            const Divider(),
            _BookingPanel(property: property, initial: widget.filter),
          ],
        ),
      ),
    );
  }
}

/// Date, room and slot selection. The state lives in the widget because no
/// other screen needs it; the result goes to checkout as a draft.
class _BookingPanel extends ConsumerStatefulWidget {
  const _BookingPanel({required this.property, required this.initial});

  final PropertyDetails property;
  final StayFilter initial;

  @override
  ConsumerState<_BookingPanel> createState() => _BookingPanelState();
}

class _BookingPanelState extends ConsumerState<_BookingPanel> {
  late final DateTime _today = TimeZones.today(widget.property.timezone);
  late StayFilter _filter;
  Room? _room;
  HourlySlot? _slot;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    DateTime notPast(DateTime? date) =>
        date == null || date.isBefore(_today) ? _today : date;
    final checkIn = notPast(initial.checkIn);
    final checkOut = initial.checkOut;
    _filter = initial.copyWith(
      kind: widget.property.offersHourlyStays
          ? initial.kind
          : StayKind.overnight,
      date: notPast(initial.date),
      checkIn: checkIn,
      checkOut: checkOut != null && checkOut.isAfter(checkIn)
          ? checkOut
          : checkIn.add(const Duration(days: 1)),
    );
  }

  /// Every change of the criteria invalidates the selected room and slot.
  void _update(StayFilter filter) => setState(() {
    _filter = filter;
    _room = null;
    _slot = null;
  });

  BookingDraft? get _draft {
    final slot = _slot;
    final room = _room;
    final (String, StayPeriod)? choice = _filter.isHourly
        ? (slot == null
              ? null
              : (
                  slot.roomId,
                  StayPeriod.hourly(
                    slotId: slot.id,
                    start: slot.start,
                    end: slot.end,
                  ),
                ))
        : (room == null
              ? null
              : (
                  room.id,
                  StayPeriod.overnight(
                    checkIn: _filter.checkIn!,
                    checkOut: _filter.checkOut!,
                  ),
                ));
    if (choice == null) return null;
    return BookingDraft(
      propertyId: widget.property.summary.id,
      roomId: choice.$1,
      stay: choice.$2,
      guests: _filter.guests,
      rooms: _filter.rooms,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final property = widget.property;
    final hourlyEnabled =
        property.offersHourlyStays &&
        ref.watch(
          appConfigProvider.select((config) => config.features.hourlyStays),
        );
    final draft = _draft;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        if (hourlyEnabled)
          SegmentedButton<StayKind>(
            segments: [
              ButtonSegment(
                value: StayKind.overnight,
                label: Text(l10n.overnight),
              ),
              ButtonSegment(value: StayKind.hourly, label: Text(l10n.hourly)),
            ],
            selected: {_filter.kind},
            onSelectionChanged: (selected) =>
                _update(_filter.copyWith(kind: selected.first)),
          ),
        CountStepper(
          label: l10n.guests,
          value: _filter.guests,
          onChanged: (value) => _update(_filter.copyWith(guests: value)),
        ),
        CountStepper(
          label: l10n.rooms,
          value: _filter.rooms,
          max: 10,
          onChanged: (value) => _update(_filter.copyWith(rooms: value)),
        ),
        if (_filter.isHourly)
          HourlySlotPicker(
            propertyId: property.summary.id,
            timezone: property.timezone,
            date: _filter.date!,
            hours: _filter.hours,
            rooms: _filter.rooms,
            selected: _slot,
            onDateChanged: (date) => _update(_filter.copyWith(date: date)),
            onHoursChanged: (hours) => _update(_filter.copyWith(hours: hours)),
            onSelected: (slot) => setState(() => _slot = slot),
          )
        else ...[
          DateRangeField(
            label: l10n.dates,
            start: _filter.checkIn!,
            end: _filter.checkOut!,
            first: _today,
            last: _today.add(const Duration(days: 365)),
            onChanged: (start, end) =>
                _update(_filter.copyWith(checkIn: start, checkOut: end)),
          ),
          RoomPicker(
            query: (
              propertyId: property.summary.id,
              checkIn: _filter.checkIn!,
              checkOut: _filter.checkOut!,
            ),
            guests: _filter.guests,
            rooms: _filter.rooms,
            selected: _room,
            onSelected: (room) => setState(() => _room = room),
          ),
        ],
        AppButton(
          label: l10n.reserve,
          style: AppButtonStyle.accent,
          onPressed: draft == null
              ? null
              : () {
                  ref.read(analyticsProvider).track(
                    AnalyticsEvent.beginCheckout,
                    {'property_id': draft.propertyId},
                  );
                  context.push(AppRoutes.checkoutFor(draft)).ignore();
                },
        ),
      ],
    );
  }
}
