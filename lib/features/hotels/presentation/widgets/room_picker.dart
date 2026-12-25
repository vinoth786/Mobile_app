import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/hotels/data/room_repository.dart';
import 'package:travluv/features/hotels/domain/entities/room.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

class RoomPicker extends ConsumerWidget {
  const RoomPicker({
    required this.query,
    required this.guests,
    required this.rooms,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final RoomQuery query;
  final int guests;
  final int rooms;
  final Room? selected;
  final ValueChanged<Room> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formatters = ref.watch(formattersProvider);
    final provider = availableRoomsProvider(query);
    return AsyncView(
      value: ref.watch(provider),
      onRetry: () => ref.invalidate(provider),
      builder: (items) => items.isEmpty
          ? EmptyState(title: l10n.noRooms)
          : Column(
              children: [
                for (final room in items)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    enabled:
                        room.available >= rooms &&
                        room.maxGuests * rooms >= guests,
                    selected: room.id == selected?.id,
                    leading: Icon(
                      room.id == selected?.id
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                    ),
                    title: Text(room.name),
                    subtitle: Text(
                      '${l10n.guestCount(room.maxGuests)} · '
                      '${l10n.roomsLeft(room.available)}',
                    ),
                    trailing: Text(
                      l10n.pricePerNight(formatters.money(room.pricePerNight)),
                      style: context.text.titleSmall,
                    ),
                    onTap: () => onSelected(room),
                  ),
              ],
            ),
    );
  }
}
