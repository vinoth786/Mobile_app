import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/features/properties/presentation/providers/property_providers.dart';
import 'package:travluv/features/properties/presentation/widgets/property_card.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/paged_list_view.dart';

class StaysScreen extends StatelessWidget {
  const StaysScreen({required this.filter, super.key});

  final StayFilter filter;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        filter.isHourly ? context.l10n.hourlyStays : context.l10n.stays,
      ),
    ),
    body: StayResults(filter: filter),
  );
}

class StayResults extends ConsumerWidget {
  const StayResults({required this.filter, super.key});

  final StayFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = propertySearchProvider(filter);
    return PagedListView<PropertySummary>(
      value: ref.watch(provider),
      onLoadMore: () => ref.read(provider.notifier).loadMore(),
      onRefresh: () => ref.refresh(provider.future),
      itemBuilder: (_, property) =>
          PropertyCard(property: property, filter: filter),
      empty: EmptyState(
        title: context.l10n.noStaysTitle,
        message: context.l10n.noStaysMessage,
      ),
    );
  }
}
