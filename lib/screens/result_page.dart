import 'package:flutter/material.dart';
import '../models/dish.dart';
import '../widgets/menu_card.dart';
import '../utils/mock_data.dart';
import '../utils/colors.dart';

class ResultPage extends StatefulWidget {
  final List<Dish>? dishes; // pass real Gemini output in later; mock if null

  const ResultPage({super.key, this.dishes});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  String? _speakingDishName;

  void _handleSpeakerTap(Dish dish) {
    setState(() {
      _speakingDishName = _speakingDishName == dish.name ? null : dish.name;
    });

    // TODO (Member 3): hook up TTS here
    // if (_speakingDishName == dish.name) {
    //   ttsService.speak('${dish.name}. ${dish.description}. ${dish.price}');
    // } else {
    //   ttsService.stop();
    // }
  }

  @override
  Widget build(BuildContext context) {
    final dishes = widget.dishes ?? mockDishes;
    final vegCount = dishes.where((d) => d.isVeg).length;
    final nonVegCount = dishes.length - vegCount;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Menu Results'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.only(left: 12, right: 12, top: 8, bottom: 60),
            itemCount: dishes.length,
            itemBuilder: (context, index) {
              final dish = dishes[index];
              return MenuCard(
                dish: dish,
                isSpeaking: _speakingDishName == dish.name,
                onSpeakerTap: () => _handleSpeakerTap(dish),
              );
            },
          ),
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.secondaryLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Summary: $nonVegCount Non-Veg • $vegCount Veg',
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}