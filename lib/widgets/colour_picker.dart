// colour_picker.dart

import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import './colour_swatches.dart';

Future<Color?> showColourPickerSheet({
  required BuildContext context,
  required Color? initialColour,
}) {
  return showModalBottomSheet<Color>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return ColourPickerSheet(initialColour: initialColour);
    },
  );
}

class ColourPickerSheet extends StatefulWidget {
  final Color? initialColour;

  const ColourPickerSheet({super.key, required this.initialColour});

  @override
  ColourPickerSheetState createState() => ColourPickerSheetState();
}

class ColourPickerSheetState extends State<ColourPickerSheet> {
  late Color selectedColour;
  bool isCustomTab = false;

  @override
  void initState() {
    super.initState();
    selectedColour = widget.initialColour ?? const Color(0xFFC4B5FD);
  }

  void selectColour(Color colour) {
    Navigator.of(context).pop(colour);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      top: false,
      child: Container(
        padding: EdgeInsets.fromLTRB(22, 12, 22, 24 + bottomInset),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFDDD6CB),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'pick a colour',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2C2C2A),
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F0EA),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: tabButton(
                      label: 'Palette',
                      selected: !isCustomTab,
                      onTap: () {
                        setState(() {
                          isCustomTab = false;
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: tabButton(
                      label: 'Custom',
                      selected: isCustomTab,
                      onTap: () {
                        setState(() {
                          isCustomTab = true;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (!isCustomTab)
              ColourSwatches(
                selectedColour: selectedColour,
                onColourSelected: selectColour,
              )
            else
              Column(
                children: [
                  ColorPicker(
                    pickerColor: selectedColour,
                    onColorChanged: (colour) {
                      setState(() {
                        selectedColour = colour;
                      });
                    },
                    enableAlpha: false,
                    displayThumbColor: true,
                    portraitOnly: true,
                    pickerAreaHeightPercent: 0.65,
                    labelTypes: const [],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => selectColour(selectedColour),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2C2C2A),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      child: const Text(
                        'save colour',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget tabButton({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? const Color(0xFF2C2C2A) : const Color(0xFFA0998E),
          ),
        ),
      ),
    );
  }
}
