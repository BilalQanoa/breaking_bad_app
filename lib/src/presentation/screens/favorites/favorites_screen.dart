import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_breaking/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/entities/character.dart';
import '../../bloc/favorites/favorites_bloc.dart';
import '../../widgets/settings_drawer.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  int _calculateCrossAxisCount(double width) {
    if (width >= 900) return 4;
    if (width >= 600) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.favoritesTitle),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.tune_rounded),
              tooltip: l10n.drawerTitle,
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      endDrawer: const SettingsDrawer(),
      body: BlocConsumer<FavoritesBloc, FavoritesState>(
        listener: (context, state) {
          if (state.status == FavoritesStatus.failure &&
              state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage!)),
            );
          }
        },
        builder: (context, state) {
          if (state.status == FavoritesStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.favorites.isEmpty) {
            return _EmptyFavorites(l10n: l10n);
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: _calculateCrossAxisCount(size.width),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.68,
            ),
            itemCount: state.favorites.length,
            itemBuilder: (context, index) {
              final character = state.favorites[index];
              return FavoriteCharacterTile(
                character: character,
                index: index,
                removeTooltip: l10n.favoritesRemoveTooltip,
              );
            },
          );
        },
      ),
    );
  }
}

class FavoriteCharacterTile extends StatefulWidget {
  const FavoriteCharacterTile({
    super.key,
    required this.character,
    required this.index,
    required this.removeTooltip,
  });

  final Character character;
  final int index;
  final String removeTooltip;

  @override
  State<FavoriteCharacterTile> createState() => _FavoriteCharacterTileState();
}

class _FavoriteCharacterTileState extends State<FavoriteCharacterTile>
    with SingleTickerProviderStateMixin {
  bool _visible = true;

  Future<void> _remove() async {
    setState(() => _visible = false);
    await Future.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;
    context
        .read<FavoritesBloc>()
        .add(FavoriteRemoved(widget.character.id));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: _visible ? 1 : 0,
      child: GestureDetector(
        onTap: () {
          context.push(
            AppRoutePath.detailWithId(widget.character.id),
            extra: widget.character,
          );
        },
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Hero(
                      tag: 'character-${widget.character.id}',
                      child: Image.network(
                        widget.character.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: IconButton(
                        tooltip: widget.removeTooltip,
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black45,
                        ),
                        onPressed: _remove,
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.character.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.character.species,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyFavorites extends StatelessWidget {
  const _EmptyFavorites({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.favorite_border,
            size: 64,
            color: AppColors.primary,
          ),
          const SizedBox(height: 12),
          Text(l10n.favoritesEmptyMessage),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => context.go(AppRoutePath.home),
            child: Text(l10n.browseCharacters),
          ),
        ],
      ),
    );
  }
}

