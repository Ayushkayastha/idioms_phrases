// lib/features/idioms/presentation/pages/favorites_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:idioms_phrases/core/ads/ad_services.dart';
import '../providers/idiom_providers.dart';
import '../widget/idiom_card.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final idiomsAsync = ref.watch(idiomsProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: const Text("Favorites"),
        backgroundColor: Colors.white,
      ),
      body: idiomsAsync.when(
        data: (idioms) {
          final favs = idioms.where((i) => i.isFavorite).toList();
          return favs.isEmpty
              ? const Center(child: Text("No favorites yet"))
              : ListView.builder(
            itemCount: favs.length,
            itemBuilder: (context, index) {
              final idiom = favs[index];
              return IdiomCard(
                idiom: idiom,
                onFavoriteToggle: () => ref.read(idiomsProvider.notifier).toggleFavorite(idiom),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
      bottomNavigationBar:Container(
          color: Colors.greenAccent.withOpacity(0.2),
          child: AdService.bannerAdWidget()
      ),
    );
  }
}
