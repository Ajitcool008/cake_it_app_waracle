import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../localization/app_localizations.dart';
import '../bloc/cake_bloc.dart';
import '../bloc/cake_event.dart';
import '../bloc/cake_state.dart';
import 'cake_list_tile.dart';

/// Displays a list of cakes.
class CakeListView extends StatelessWidget {
  const CakeListView({super.key});

  static const routeName = '/';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.cakeListTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              context.push('/settings');
            },
          ),
        ],
      ),
      body: BlocBuilder<CakeBloc, CakeState>(
        builder: (context, state) {
          switch (state.status) {
            case CakeStatus.initial:
            case CakeStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case CakeStatus.failure:
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(l10n.failedToFetchCakes),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CakeBloc>().add(CakeFetched());
                      },
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              );
            case CakeStatus.success:
              if (state.cakes.isEmpty) {
                return Center(child: Text(l10n.noCakesFound));
              }
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<CakeBloc>().add(CakeFetched(isRefresh: true));
                },
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: state.cakes.length,
                  separatorBuilder: (context, index) => const Divider(
                    height: 1,
                    indent: 88,
                  ),
                  itemBuilder: (context, index) {
                    final cake = state.cakes[index];
                    return CakeListTile(
                      cake: cake,
                      onTap: () {
                        context.go('/details', extra: cake);
                      },
                    );
                  },
                ),
              );
          }
        },
      ),
    );
  }
}
