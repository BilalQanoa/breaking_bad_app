import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_breaking/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/entities/character.dart';
import '../../bloc/character_list/character_list_bloc.dart';
import '../../bloc/favorites/favorites_bloc.dart';
import '../../cubit/search/search_cubit.dart';
import '../../widgets/settings_drawer.dart';
import 'widgets/animated_search_bar.dart';
import 'widgets/character_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    final isSearching =
        context.read<SearchCubit>().state.query.isNotEmpty;
    if (isSearching) return;
    if (_scrollController.position.pixels >
        _scrollController.position.maxScrollExtent - 200) {
      context.read<CharacterListBloc>().add(const CharacterListLoadMore());
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_outline),
            onPressed: () => context.push(AppRoutePath.favorites),
          ),
        ],
      ),
      drawer: const SettingsDrawer(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: BlocBuilder<FavoritesBloc, FavoritesState>(
            builder: (context, favoritesState) {
              return Column(
                children: [
                  BlocBuilder<SearchCubit, SearchState>(
                    builder: (context, searchState) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: AnimatedSearchBar(
                          onChanged: context.read<SearchCubit>().queryChanged,
                          isSearching: searchState.isSearching,
                          hintText: l10n.searchHint,
                        ),
                      );
                    },
                  ),
                  Expanded(
                    child: BlocBuilder<SearchCubit, SearchState>(
                      builder: (context, searchState) {
                        if (searchState.query.isNotEmpty) {
                          return _SearchResultsView(
                            searchState: searchState,
                            favoritesState: favoritesState,
                            l10n: l10n,
                          );
                        }
                        return BlocBuilder<CharacterListBloc,
                            CharacterListState>(
                          builder: (context, state) {
                            if (state.status ==
                                    CharacterListStatus.loading &&
                                state.characters.isEmpty) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            }
                            if (state.status ==
                                CharacterListStatus.failure) {
                              return _ErrorView(
                                message: state.errorMessage ??
                                    l10n.errorGeneric,
                                buttonLabel: l10n.retry,
                                onRetry: () => context
                                    .read<CharacterListBloc>()
                                    .add(const CharacterListStarted()),
                              );
                            }
                            if (state.characters.isEmpty) {
                              return _EmptyState(
                                message: l10n.charactersEmptyMessage,
                                onRefresh: () => context
                                    .read<CharacterListBloc>()
                                    .add(const CharacterListRefreshed()),
                              );
                            }
                            return RefreshIndicator(
                              onRefresh: () async {
                                context
                                    .read<CharacterListBloc>()
                                    .add(const CharacterListRefreshed());
                              },
                              child: _CharactersGrid(
                                characters: state.characters,
                                favoritesState: favoritesState,
                                controller: _scrollController,
                                showLoadingTail: !state.hasReachedMax,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutePath.favorites),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.favorite_rounded, color: Colors.white),
        label: Text(
          l10n.favoritesButtonLabel,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class _CharactersGrid extends StatelessWidget {
  const _CharactersGrid({
    required this.characters,
    required this.favoritesState,
    this.controller,
    this.showLoadingTail = false,
  });

  final List<Character> characters;
  final FavoritesState favoritesState;
  final ScrollController? controller;
  final bool showLoadingTail;

  int _calculateCrossAxisCount(double width) {
    if (width >= 900) return 4;
    if (width >= 600) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final crossAxisCount = _calculateCrossAxisCount(size.width);
    return GridView.builder(
      controller: controller,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      physics: const AlwaysScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.68,
      ),
      itemCount: characters.length + (showLoadingTail ? 1 : 0),
      itemBuilder: (context, index) {
        if (showLoadingTail && index == characters.length) {
          return const Center(child: CircularProgressIndicator());
        }
        final character = characters[index];
        final isFavorite = favoritesState.isFavorite(character.id);
        return CharacterCard(
          character: character,
          index: index,
          isFavorite: isFavorite,
        );
      },
    );
  }
}

class _SearchResultsView extends StatelessWidget {
  const _SearchResultsView({
    required this.searchState,
    required this.favoritesState,
    required this.l10n,
  });

  final SearchState searchState;
  final FavoritesState favoritesState;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    switch (searchState.status) {
      case SearchStatus.loading:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 12),
              Text(l10n.homeSearchLoading),
            ],
          ),
        );
      case SearchStatus.failure:
        return _ErrorView(
          message: searchState.errorMessage ?? l10n.errorGeneric,
          buttonLabel: l10n.retry,
          onRetry: () => context.read<SearchCubit>().queryChanged(
                searchState.query,
              ),
        );
      case SearchStatus.success:
        if (searchState.results.isEmpty) {
          return _EmptyState(
            message: l10n.searchEmptyMessage(searchState.query),
            onRefresh: () => context.read<SearchCubit>().clear(),
            actionLabel: l10n.searchClearAction,
          );
        }
        return _CharactersGrid(
          characters: searchState.results,
          favoritesState: favoritesState,
        );
      case SearchStatus.idle:
        return const SizedBox.shrink();
    }
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.message,
    required this.onRetry,
    this.buttonLabel,
  });

  final String message;
  final VoidCallback onRetry;
  final String? buttonLabel;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onRetry,
            child: Text(buttonLabel ?? 'Retry'),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.message,
    required this.onRefresh,
    this.actionLabel,
  });

  final String message;
  final VoidCallback onRefresh;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => onRefresh(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 120, left: 24, right: 24),
            child: Column(
              children: [
                Text(
                  message,
                  textAlign: TextAlign.center,
                ),
                if (actionLabel != null) ...[
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: onRefresh,
                    child: Text(actionLabel!),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}


