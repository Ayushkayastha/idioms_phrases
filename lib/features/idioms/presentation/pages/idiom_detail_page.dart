import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:screenshot/screenshot.dart';
import '../providers/idiom_providers.dart';

class IdiomDetailPage extends ConsumerStatefulWidget {
  final int idiomId;
  const IdiomDetailPage({super.key, required this.idiomId});

  @override
  ConsumerState<IdiomDetailPage> createState() => _IdiomDetailPageState();
}

class _IdiomDetailPageState extends ConsumerState<IdiomDetailPage> {
  final ScreenshotController screenshotController = ScreenshotController();
  bool _isSaving = false;

  @override
  Widget build(BuildContext context) {
    final idiomsAsync = ref.watch(idiomsProvider);

    return idiomsAsync.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('Error: $e'))),
      data: (idioms) {
        final idiomIndex = idioms.indexWhere((i) => i.id == widget.idiomId);
        if (idiomIndex == -1) {
          return const Scaffold(body: Center(child: Text('Idiom not found')));
        }
        final idiom = idioms[idiomIndex];

        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 🔹 Top bar row
                      Row(
                        children: [
                          _circularIconButton(
                            icon: Icons.arrow_back,
                            onPressed: () => Navigator.pop(context),
                          ),
                          const Spacer(),
                          const Text('Idiom of the Day',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20)),
                          const Spacer(),
                          _circularIconButton(
                            icon: idiom.isFavorite ? Icons.bookmark : Icons.bookmark_border,
                            onPressed: () {
                              ref.read(idiomsProvider.notifier).toggleFavorite(idiom);
                            },
                          ),
                          const SizedBox(width: 12),
                          _circularIconButton(
                            icon: Icons.download,
                            onPressed: _isSaving ? null : () => _saveScreenshot(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),

                      // 🔹 Section you want to screenshot
                      Screenshot(
                        controller: screenshotController,
                        child: Container(
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                // Idiom title
                                Text(
                                  idiom.idiom,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.green,
                                  ),
                                ),
                                const SizedBox(height: 12),

                                // Meaning
                                Text(
                                  '"${idiom.meaning}"',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(height: 26),

                                // Use-case
                                const Text('Use-Case',
                                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                                const SizedBox(height: 8),
                                Text(idiom.useCase,
                                    style: const TextStyle(fontSize: 16, color: Colors.black54)),
                                const SizedBox(height: 22),

                                // Examples
                                const Text('Examples',
                                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                                const SizedBox(height: 12),
                                _exampleRow(idiom.example1),
                                const SizedBox(height: 12),
                                _exampleRow(idiom.example2),
                                const SizedBox(height: 26),

                                // Origin
                                const Text('Origin',
                                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                                const SizedBox(height: 8),
                                Text(idiom.origin,
                                    style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black54,
                                        fontStyle: FontStyle.italic)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 🔹 Bottom nav: taller button like before
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  height: 60, // increased height
                  child: ElevatedButton.icon(
                    onPressed: _isSaving
                        ? null
                        : () {
                      final nextIndex = (idiomIndex + 1) % idioms.length;
                      final nextId = idioms[nextIndex].id;
                      Navigator.pushReplacement(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation, secondaryAnimation) =>
                              IdiomDetailPage(idiomId: nextId),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                          transitionDuration: const Duration(milliseconds: 400), // adjust duration
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28)),
                    ),
                    icon: const Icon(Icons.arrow_forward, color: Colors.white),
                    label: const Text("Next Idiom", style: TextStyle(color: Colors.white)),
                  ),

                ),
              ),
            ),

            // 🔹 Fullscreen green loader
            if (_isSaving)
              Container(
                color: Colors.green.withOpacity(0.3),
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
          ],
        );
      },
    );
  }

  Future<void> _saveScreenshot() async {
    // Show loader overlay
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: Colors.green),
      ),
    );

    try {
      final Uint8List? image = await screenshotController.capture();
      if (image == null) {
        Navigator.pop(context); // remove loader
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to capture screenshot.")),
        );
        return;
      }

      final result = await ImageGallerySaverPlus.saveImage(
        image,
        quality: 100,
        name: "idiom_${DateTime.now().millisecondsSinceEpoch}",
      );

      Navigator.pop(context); // remove loader

      if (result['isSuccess'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Screenshot saved to gallery!")),
        );
        Navigator.pop(context); // go back after success
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to save image.")),
        );
      }
    } catch (e) {
      Navigator.pop(context); // remove loader
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  static Widget _circularIconButton(
      {required IconData icon, required VoidCallback? onPressed}) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: Color(0xFFEFF9F0),
        shape: BoxShape.circle,
      ),
      child: IconButton(icon: Icon(icon, color: Colors.green), onPressed: onPressed),
    );
  }

  static Widget _exampleRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: Color(0xFFEFF9F0),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, color: Colors.green, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(text,
              style: const TextStyle(fontSize: 16, color: Colors.black54)),
        ),
      ],
    );
  }
}
