// colour_swatches.dart

import 'package:flutter/material.dart';

class ColourSwatches extends StatelessWidget {
  final Color selectedColour;
  final ValueChanged<Color> onColourSelected;

  const ColourSwatches({
    super.key,
    required this.selectedColour,
    required this.onColourSelected,
  });

  static const List<Color> colours = [
    Color(0xFFFCA5A5),
    Color(0xFFFDBA74),
    Color(0xFFFCD34D),
    Color(0xFF86EFAC),
    Color(0xFF6EE7B7),
    Color(0xFF67E8F9),
    Color(0xFF93C5FD),
    Color(0xFFC4B5FD),
    Color(0xFFF0ABFC),
    Color(0xFFF9A8D4),
    Color(0xFFD1D5DB),
    Color(0xFFF5F0EA),
    Color(0xFFF87171),
    Color(0xFFFB923C),
    Color(0xFFFBBF24),
    Color(0xFF4ADE80),
    Color(0xFF34D399),
    Color(0xFF22D3EE),
    Color(0xFF60A5FA),
    Color(0xFFA78BFA),
    Color(0xFFE879F9),
    Color(0xFFF472B6),
    Color(0xFF9CA3AF),
    Color(0xFFE8E0F0),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: colours.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 6,
        mainAxisSpacing: 12,
        crossAxisSpacing: 10,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final colour = colours[index];
        final isSelected = selectedColour.toARGB32() == colour.toARGB32();

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onColourSelected(colour),
            customBorder: const CircleBorder(),
            child: Center(
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colour,
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.07),
                    width: 1,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: const Color(
                              0xFF2C2C2A,
                            ).withValues(alpha: 0.9),
                            spreadRadius: 2,
                            blurRadius: 0,
                          ),
                        ]
                      : null,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
