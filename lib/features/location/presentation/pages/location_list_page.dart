import 'dart:math';

import 'package:casttime/app/config/app_config.dart';
import 'package:casttime/app/di/injection.dart';
import 'package:casttime/app/localization/app_failure_localization.dart';
import 'package:casttime/app/localization/l10n_extension.dart';
import 'package:casttime/app/presentation/util/load_status.dart';
import 'package:casttime/core/failure/app_failure.dart';
import 'package:casttime/features/location/presentation/bloc/location_list_bloc.dart';
import 'package:casttime/features/location/presentation/bloc/location_list_event.dart';
import 'package:casttime/features/location/presentation/bloc/location_list_state.dart';
import 'package:casttime/features/location/presentation/pages/location_filter_dialog.dart';
import 'package:casttime/features/location/presentation/pages/widget/location_card.dart';
import 'package:casttime/features/location/presentation/pages/widget/search_filter_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocationsListPage extends StatelessWidget {
  const LocationsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LocationSearchBloc>()..add(LocationSearchStarted()),
      child: const _LocationsListView(),
    );
  }
}

class _LocationsListView extends StatelessWidget {
  const _LocationsListView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Stack(
      children: [
        BlocBuilder<LocationSearchBloc, LocationSearchState>(
          buildWhen: (previous, current) =>
              previous.status != current.status ||
              previous.locations != current.locations ||
              previous.isLoadingMore != current.isLoadingMore,
          builder: (context, state) {
            if (state.status == LoadStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.failure is NoLocationAvailable &&
                state.locations.isEmpty) {
              return const _NoLocationHint();
            }
            if (state.status == LoadStatus.failure && state.locations.isEmpty) {
              return Center(
                child: Text(
                  state.failure?.localizedMessage(l10n) ??
                      l10n.errorCallLocations,
                ),
              );
            }
            if (state.locations.isEmpty) {
              return RefreshIndicator(
                onRefresh: () async {
                  final bloc = context.read<LocationSearchBloc>();
                  bloc.add(LocationSearchSubmitted());
                  await bloc.stream
                      .firstWhere((s) => s.status != LoadStatus.loading)
                      .timeout(
                        const Duration(seconds: 10),
                        onTimeout: () => bloc.state,
                      );
                },
                child: ListView(
                  children: [
                    const SizedBox(height: 200),
                    Center(child: Text(l10n.noLocationsFound)),
                  ],
                ),
              );
            }

            return LayoutBuilder(
              builder: (context, constraints) {
                const headerHeight = 120.0;
                final crossAxisCount = max(1, constraints.maxWidth ~/ 400);

                return RefreshIndicator(
                  onRefresh: () async => context.read<LocationSearchBloc>().add(
                    LocationSearchSubmitted(),
                  ),
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      if (notification is ScrollUpdateNotification ||
                          notification is OverscrollNotification) {
                        if (notification.metrics.extentAfter < 300) {
                          context.read<LocationSearchBloc>().add(
                            LocationSearchLoadMoreRequested(),
                          );
                        }
                      }
                      return false;
                    },
                    child: GridView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        16,
                        16 + headerHeight,
                        16,
                        AppConfig.maxNavigationDockBarHeight,
                      ),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        mainAxisExtent: 300,
                      ),
                      itemCount:
                          state.locations.length +
                          (state.isLoadingMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index >= state.locations.length) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        return LocationCard(location: state.locations[index]);
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppConfig.maxAppWidth,
              ),
              child: const SearchAndFilterBar(),
            ),
          ),
        ),
      ],
    );
  }
}

class _NoLocationHint extends StatelessWidget {
  const _NoLocationHint();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(32, 120, 32, 32),
      children: [
        Icon(
          Icons.location_off_outlined,
          size: 48,
          color: colors.onSurfaceVariant,
        ),
        const SizedBox(height: 16),
        Text(
          l10n.noLocationTitle,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          l10n.noLocationHint,
          textAlign: TextAlign.center,
          style: TextStyle(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: () => LocationFilterDialog.show(context),
              icon: const Icon(Icons.tune),
              label: Text(l10n.choosePlaceManually),
            ),
            OutlinedButton.icon(
              onPressed: () => context.read<LocationSearchBloc>().add(
                LocationSearchStarted(),
              ),
              icon: const Icon(Icons.refresh),
              label: Text(l10n.retry),
            ),
          ],
        ),
      ],
    );
  }
}
