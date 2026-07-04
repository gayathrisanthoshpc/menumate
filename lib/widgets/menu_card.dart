import 'package:flutter/material.dart';
import '../models/dish.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';

class MenuCard extends StatelessWidget {
  final Dish dish;
  final bool isSpeaking;
  final VoidCallback onSpeakerTap;

  const MenuCard({
    super.key,
    required this.dish,
    required this.onSpeakerTap,
    this.isSpeaking = false,
  });

  @override
  Widget build(BuildContext context) {
    final vegColor = dish.isVeg ? AppColors.veg : AppColors.nonVeg;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(color: AppColors.mutedText.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 14,
            height: 14,
            margin: const EdgeInsets.only(top: 4, right: 10),
            decoration: BoxDecoration(
              border: Border.all(color: vegColor, width: 1.5),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Center(
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: vegColor, shape: BoxShape.circle),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dish.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                if (dish.description.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    dish.description,
                    style: const TextStyle(fontSize: 13, color: AppColors.mutedText),
                  ),
                ],
                const SizedBox(height: 6),
                Text(
                  dish.price,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onSpeakerTap,
            iconSize: 20,
            padding: const EdgeInsets.all(12),
            constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
            icon: Icon(
              isSpeaking ? Icons.volume_up : Icons.volume_up_outlined,
            ),
            color: isSpeaking ? AppColors.secondary : AppColors.mutedText,
            tooltip: 'Read dish aloud',
          ),
        ],
      ),
    );
  }
}