import 'package:artik/ui/common/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class ArtisanCustomNavigationBar extends StatelessWidget {
  ArtisanCustomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onSelected,
  });

  final int currentIndex;
  final void Function(int) onSelected;

  final iconsFilled = [
    Icons.home,
    Icons.event,
    Icons.person,
  ];

  final iconsOutlined = [
    Icons.home_outlined,
    Icons.event_outlined,
    Icons.person_outline,
  ];

  final labels = [
    'Accueil',
    'Réservation',
    'Profil',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(iconsFilled.length, (index) {
          bool isSelected = currentIndex == index;

          return Expanded(
            child: GestureDetector(
              onTap: () => onSelected(index),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isSelected ? iconsFilled[index] : iconsOutlined[index],
                    color: isSelected ? blue : const Color(0xFF6B7280),
                    size: 24,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    labels[index],
                    style: TextStyle(
                      color: isSelected ? blue : const Color(0xFF6B7280),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ).safeArea(),
    );
  }
}


class ClientCustomNavigationBar extends StatelessWidget {
  ClientCustomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onSelected,
  });

  final int currentIndex;
  final void Function(int) onSelected;

  final iconsFilled = [
    Icons.home,
    Icons.favorite,
    Icons.person,
  ];

  final iconsOutlined = [
    Icons.home_outlined,
    Icons.favorite_border,
    Icons.person_outline,
  ];

  final labels = [
    'Accueil',
    'Favoris',
    'Profil',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(iconsFilled.length, (index) {
          bool isSelected = currentIndex == index;

          return Expanded(
            child: GestureDetector(
              onTap: () => onSelected(index),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isSelected ? iconsFilled[index] : iconsOutlined[index],
                    color: isSelected ? blue : const Color(0xFF6B7280),
                    size: 24,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    labels[index],
                    style: TextStyle(
                      color: isSelected ? blue : const Color(0xFF6B7280),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ).safeArea(),
    );
  }
}
