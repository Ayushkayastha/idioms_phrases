import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:idioms_phrases/core/ads/ad_services.dart';
import '../providers/idiom_providers.dart';
import 'idiom_detail_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late final PageController _pageController;

  // swipe counter and threshold
  int _swipeCount = 0;
  static const int _swipeThreshold = 5;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int pageIndex) {
    // increment swipe counter each time page changes
    _swipeCount++;

    if (_swipeCount >= _swipeThreshold) {
      // show interstitial (AdService handles queueing/loading)
      AdService.showInterstitialAd();

      // reset counter so next interstitial shows after another N swipes
      _swipeCount = 0;
    }

    // optional: debug print
    // debugPrint('Page changed to $pageIndex — swipeCount: $_swipeCount');
  }

  @override
  Widget build(BuildContext context) {
    final idiomsAsync = ref.watch(idiomsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: idiomsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text("Error: $e")),
          data: (idioms) {
            if (idioms.isEmpty) {
              return const Center(child: Text("No idioms found"));
            }

            return Column(
              children: [
                const SizedBox(height: 20),

                // 🔹 Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Idiom of the Day",
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 22,
                          color: Color(0xFF1A1C2B),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // 🔹 PageView with arc-style animation
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: idioms.length,
                    onPageChanged: _onPageChanged, // <-- count swipes here
                    itemBuilder: (context, index) {
                      final idiom = idioms[index];

                      return AnimatedBuilder(
                        animation: _pageController,
                        builder: (context, child) {
                          double value = 0.0;
                          if (_pageController.position.haveDimensions) {
                            value = index - _pageController.page!;
                            value = (value * 0.04).clamp(-1, 1);
                          }

                          // Apply rotation + slight translation
                          return Transform(
                            transform: Matrix4.identity()
                              ..setEntry(3, 2, 0.001)
                              ..rotateZ(value)
                              ..translate(value * -50),
                            alignment: Alignment.center,
                            child: child,
                          );
                        },
                        child: GestureDetector(
                          onTap: () {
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
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 24.0),
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFAF0),
                                borderRadius: BorderRadius.circular(28),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  // 🔹 Bookmark button
                                  Positioned(
                                    top: 20,
                                    right: 20,
                                    child: Container(
                                      width: 46,
                                      height: 46,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                      ),
                                      child: IconButton(
                                        iconSize: 26,
                                        icon: Icon(
                                          idiom.isFavorite ? Icons.bookmark : Icons.bookmark_border,
                                          color: Colors.green,
                                        ),
                                        onPressed: () {
                                          ref.read(idiomsProvider.notifier).toggleFavorite(idiom);
                                        },
                                      ),
                                    ),
                                  ),

                                  // 🔹 Card Content
                                  Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 28),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            idiom.idiom,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 28,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.green,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            idiom.meaning,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              color: Colors.black54,
                                            ),
                                          ),
                                          const SizedBox(height: 80),
                                          const Text(
                                            "Swipe for next idiom",
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.greenAccent.withOpacity(0.2),
        child: AdService.bannerAdWidget(),
      ),
    );
  }
}
