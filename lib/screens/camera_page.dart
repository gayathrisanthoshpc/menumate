import 'package:flutter/material.dart';
import '../utils/colors.dart';
import 'loading_page.dart';
import 'result_page.dart';

class CameraPage extends StatelessWidget {
  const CameraPage({super.key});

  Future<void> _handleCapture(BuildContext context) async {
    // Show the loading screen while OCR + Gemini process the image.
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoadingPage()),
    );

    // TODO (Member 3): replace this delay with the real OCR call,
    // then TODO (Member 2): pass the OCR text into the Gemini function.
    await Future.delayed(const Duration(seconds: 2));

    if (!context.mounted) return;

    // Once real data exists, pass it in: ResultPage(dishes: parsedDishes)
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const ResultPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Scan Menu'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          const Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt, size: 100, color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    'Align menu inside frame',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      // TODO (Member 3): open gallery picker
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      minimumSize: const Size(0, 44),
                    ),
                    icon: const Icon(Icons.image_outlined, color: Colors.white, size: 20),
                    label: const Text('Gallery', style: TextStyle(color: Colors.white)),
                  ),
                  ElevatedButton(
                    onPressed: () => _handleCapture(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                      minimumSize: const Size(0, 44),
                    ),
                    child: const Text('Capture'),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      // Skips OCR/Gemini and jumps straight to mock results
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ResultPage()),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      minimumSize: const Size(0, 44),
                    ),
                    icon: const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                    label: const Text('Mock', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}