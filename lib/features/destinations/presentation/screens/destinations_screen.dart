import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/destinations/data/destination_repository.dart';
import 'package:travluv/features/destinations/presentation/widgets/destination_card.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/shared/components/app_search_field.dart';
import 'package:travluv/shared/components/app_states.dart';

class DestinationsScreen extends ConsumerStatefulWidget {
  const DestinationsScreen({super.key});

  @override
  ConsumerState<DestinationsScreen> createState() => _DestinationsScreenState();
}

class _DestinationsScreenState extends ConsumerState<DestinationsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final provider = destinationsProvider(_query);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.destinations)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: AppSearchField(
              hint: context.l10n.searchDestination,
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Expanded(
            child: AsyncView(
              value: ref.watch(provider),
              onRetry: () => ref.invalidate(provider),
              builder: (items) => items.isEmpty
                  ? EmptyState(title: context.l10n.noResults)
                  : GridView.builder(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 220,
                            mainAxisSpacing: AppSpacing.lg,
                            crossAxisSpacing: AppSpacing.lg,
                            childAspectRatio: 0.85,
                          ),
                      itemCount: items.length,
                      itemBuilder: (context, index) => DestinationCard(
                        destination: items[index],
                        onTap: () => context.push(
                          AppRoutes.staysFor(
                            StayFilter(destinationId: items[index].id),
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
