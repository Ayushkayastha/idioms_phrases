import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:idioms_phrases/core/ads/ad_services.dart'; // <-- added
import '../../domain/entities/idiom.dart';
import '../pages/idiom_detail_page.dart';

class IdiomCard extends ConsumerWidget {
  final Idiom idiom;
  final VoidCallback onFavoriteToggle;

  const IdiomCard({
    super.key,
    required this.idiom,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          AdService.showInterstitialAd();
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  IdiomDetailPage(idiomId: idiom.id),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
              transitionDuration: const Duration(milliseconds: 400),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Idiom text + meaning
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      idiom.idiom,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '"${idiom.meaning}"',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6C757D),
                      ),
                    ),
                  ],
                ),
              ),

              // Bookmark button
              IconButton(
                icon: Icon(
                  idiom.isFavorite ? Icons.bookmark : Icons.bookmark_border,
                  color: idiom.isFavorite ? Colors.green : Colors.grey.shade600,
                ),
                onPressed: () {
                  onFavoriteToggle();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
