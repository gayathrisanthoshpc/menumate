import 'package:flutter/material.dart';
import '../models/dish.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';

class MenuCard extends StatefulWidget {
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
  State<MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<MenuCard> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
      lowerBound: 1.0,
      upperBound: 1.15,
    );
    if (widget.isSpeaking) _pulseController.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(MenuCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSpeaking && !oldWidget.isSpeaking) {
      _pulseController.repeat(reverse: true);
    } else if (!widget.isSpeaking && oldWidget.isSpeaking) {
      _pulseController.stop();
      _pulseController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dish = widget.dish;
    final badgeColor = dish.isVeg ? AppColors.veg : AppColors.nonVeg;
    final badgeBg = dish.isVeg
        ? AppColors.veg.withOpacity(0.12)
        : AppColors.nonVeg.withOpacity(0.12);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(color: AppColors.mutedText.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      dish.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        dish.isVeg ? 'VEG' : 'NON-VEG',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: badgeColor,
                        ),
                      ),
                    ),
                  ],
                ),
                if (dish.description.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    dish.description,
                    style: const TextStyle(fontSize: 13, color: AppColors.mutedText),
                  ),
                ],
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    dish.price,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ScaleTransition(
            scale: _pulseController,
            child: IconButton(
              onPressed: widget.onSpeakerTap,
              icon: Icon(
                widget.isSpeaking ? Icons.volume_up : Icons.volume_up_outlined,
                color: widget.isSpeaking ? AppColors.secondary : AppColors.mutedText,
              ),
              tooltip: 'Read dish aloud',
            ),
          ),
        ],
      ),
    );
  }
}