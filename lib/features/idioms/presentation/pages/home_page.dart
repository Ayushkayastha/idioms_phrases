// lib/features/idioms/presentation/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../providers/idiom_providers.dart';
import '../widget/idiom_card.dart';

// Provider to hold search text
final searchQueryProvider = StateProvider<String>((ref) => "");

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final idiomsAsync = ref.watch(idiomsProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              const Center(
                child: Text(
                  "Idioms",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Search Bar
              TextField(
                onChanged: (value) =>
                ref.read(searchQueryProvider.notifier).state = value,
                decoration: InputDecoration(
                  hintText: "Search idioms...",
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFFF7F7F7),
                  contentPadding: const EdgeInsets.symmetric(
                      vertical: 0, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),



              // Idiom List
              Expanded(
                child: idiomsAsync.when(
                  data: (idioms) {
                    // Filter idioms based on search query
                    final filtered = idioms.where((i) {
                      final q = searchQuery.toLowerCase();
                      return i.idiom.toLowerCase().contains(q) ||
                          i.meaning.toLowerCase().contains(q);
                    }).toList();

                    if (filtered.isEmpty) {
                      return const Center(
                        child: Text(
                          "No idioms found",
                          style: TextStyle(color: Colors.grey),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final idiom = filtered[index];
                        return IdiomCard(
                          idiom: idiom,
                          onFavoriteToggle: () => ref
                              .read(idiomsProvider.notifier)
                              .toggleFavorite(idiom),
                        );
                      },
                    );
                  },
                  loading: () =>
                  const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(child: Text("Error: $e")),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
