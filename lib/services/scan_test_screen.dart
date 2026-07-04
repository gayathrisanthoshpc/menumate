
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/ocr_service.dart';
import '../services/tts_service.dart';

class ScanTestScreen extends StatefulWidget {
  const ScanTestScreen({super.key});

  @override
  State<ScanTestScreen> createState() => _ScanTestScreenState();
}

class _ScanTestScreenState extends State<ScanTestScreen> {
  final OcrService _ocrService = OcrService();
  final TtsService _ttsService = TtsService();

  bool _isLoading = false;
  String _extractedText = "";

  Future<void> _scanMenu(ImageSource source) async {
    setState(() => _isLoading = true);

    final file = await _ocrService.pickImage(source: source);

    if (file == null) {
      setState(() => _isLoading = false);
      return;
    }

    final text = await _ocrService.extractText(file);

    setState(() {
      _extractedText = text;
      _isLoading = false;
    });
  }

  Future<void> _speakSample() async {
    await _ttsService.speakDish(
      name: "Tomato Soup",
      description: "Creamy tomato soup",
      price: "180 rupees",
    );
  }

  @override
  void dispose() {
    _ocrService.dispose();
    _ttsService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("OCR + TTS Test")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton(
                      onPressed: () => _scanMenu(ImageSource.camera),
                      child: const Text("Scan with Camera"),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => _scanMenu(ImageSource.gallery),
                      child: const Text("Pick from Gallery"),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _speakSample,
                      child: const Text("🔊 Speak Sample Dish"),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Extracted Text:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(_extractedText),
                  ],
                ),
              ),
      ),
    );
  }
}