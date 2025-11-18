import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_breaking/l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/entities/character.dart';
import '../../bloc/character_detail/character_detail_bloc.dart';
import '../../bloc/favorites/favorites_bloc.dart';

class CharacterDetailsScreen extends StatelessWidget {
  const CharacterDetailsScreen({
    super.key,
    required this.characterId,
    this.initialCharacter,
  });

  final int characterId;
  final Character? initialCharacter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CharacterDetailBloc, CharacterDetailState>(
          builder: (context, state) {
            final character = state.character ?? initialCharacter;
            if (character == null) {
              if (state.status == CharacterDetailStatus.failure) {
                return _Error(message: state.errorMessage ?? 'Unknown error');
              }
              return const Center(child: CircularProgressIndicator());
            }
            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 320,
                  pinned: true,
                  actions: [
                    IconButton(
                      tooltip: l10n.detailsShareTooltip,
                      icon: const Icon(Icons.share),
                      onPressed: () => _shareCharacter(l10n, character),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(character.name),
                    background: Hero(
                      tag: 'character-${character.id}',
                      child: Image.network(
                        character.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _DetailRow(
                              label: l10n.detailsStatus,
                          value: character.status,
                        ),
                        _DetailRow(
                              label: l10n.detailsSpecies,
                          value: character.species,
                        ),
                        _DetailRow(
                              label: l10n.detailsGender,
                          value: character.gender,
                        ),
                        _DetailRow(
                              label: l10n.detailsOrigin,
                          value: character.origin.name,
                        ),
                        _DetailRow(
                              label: l10n.detailsLocation,
                          value: character.location.name,
                        ),
                        _DetailRow(
                              label: l10n.detailsEpisodes,
                          value: character.episode.length.toString(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: BlocBuilder<CharacterDetailBloc,
          CharacterDetailState>(
        builder: (context, state) {
          final character = state.character ?? initialCharacter;
          if (character == null) return const SizedBox.shrink();
          final isFavorite =
              context.watch<FavoritesBloc>().state.isFavorite(character.id);
          return FloatingActionButton.extended(
            onPressed: () {
              context.read<FavoritesBloc>().add(FavoriteToggled(character));
            },
            backgroundColor:
                isFavorite ? AppColors.warning : AppColors.primary,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
            ),
            label: Text(
              isFavorite
                  ? l10n.detailsRemoveFavorite
                  : l10n.detailsAddFavorite,
              style: const TextStyle(color: Colors.white),
            ),
          );
        },
      ),
    );
  }

  void _shareCharacter(AppLocalizations l10n, Character character) {
    final link = AppRoutePath.deepLinkForCharacter(character.id);
    Share.share(l10n.shareCharacter(character.name, link));
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Text(
            '$label:',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          )
        ],
      ),
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(message),
    );
  }
}


