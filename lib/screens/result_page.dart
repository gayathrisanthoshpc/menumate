import 'package:flutter/material.dart';
import '../models/dish.dart';
import '../widgets/menu_card.dart';
import '../widgets/animated_entrance.dart';
import '../utils/mock_data.dart';
import '../utils/colors.dart';

enum DishFilter { all, veg, nonVeg }

class ResultPage extends StatefulWidget {
  final List<Dish>? dishes;

  const ResultPage({super.key, this.dishes});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  String? _speakingDishName;
  DishFilter _filter = DishFilter.all;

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

  List<Dish> _applyFilter(List<Dish> dishes) {
    switch (_filter) {
      case DishFilter.veg:
        return dishes.where((d) => d.isVeg).toList();
      case DishFilter.nonVeg:
        return dishes.where((d) => !d.isVeg).toList();
      case DishFilter.all:
        return dishes;
    }
  }

  Widget _buildChip(String label, DishFilter value) {
    final selected = _filter == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => setState(() => _filter = value),
        selectedColor: AppColors.secondaryLight,
        backgroundColor: AppColors.background,
        labelStyle: TextStyle(
          color: selected ? AppColors.secondary : AppColors.mutedText,
          fontWeight: FontWeight.w500,
          fontSize: 13,
        ),
        side: BorderSide(color: AppColors.mutedText.withOpacity(0.2)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allDishes = widget.dishes ?? mockDishes;
    final dishes = _applyFilter(allDishes);
    final vegCount = allDishes.where((d) => d.isVeg).length;
    final nonVegCount = allDishes.length - vegCount;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Menu Results'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
                child: Row(
                  children: [
                    _buildChip('All', DishFilter.all),
                    _buildChip('Veg', DishFilter.veg),
                    _buildChip('Non-veg', DishFilter.nonVeg),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(top: 4, bottom: 60),
                  itemCount: dishes.length,
                  itemBuilder: (context, index) {
                    final dish = dishes[index];
                    return AnimatedEntrance(
                      key: ValueKey('${_filter.name}-${dish.name}'),
                      index: index,
                      child: MenuCard(
                        dish: dish,
                        isSpeaking: _speakingDishName == dish.name,
                        onSpeakerTap: () => _handleSpeakerTap(dish),
                      ),
                    );
                  },
                ),
              ),
            ],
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