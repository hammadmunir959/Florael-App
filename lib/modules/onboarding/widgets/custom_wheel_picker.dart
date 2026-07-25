import 'package:flutter/material.dart';


class CustomWheelPicker extends StatelessWidget {
  final int minValue;
  final int maxValue;
  final int initialValue;
  final String? suffix;
  final ValueChanged<int> onChanged;

  const CustomWheelPicker({
    super.key,
    required this.minValue,
    required this.maxValue,
    required this.initialValue,
    this.suffix,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final itemCount = maxValue - minValue + 1;
    final initialIndex = initialValue - minValue;

    return SizedBox(
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Selection highlight bars
          Container(
            height: 56,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.symmetric(
                horizontal: BorderSide(
                  color: theme.colorScheme.primary.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
            ),
          ),
          ListWheelScrollView.useDelegate(
            itemExtent: 56,
            physics: const FixedExtentScrollPhysics(),
            diameterRatio: 1.5,
            controller: FixedExtentScrollController(initialItem: initialIndex),
            onSelectedItemChanged: (index) {
              onChanged(minValue + index);
            },
            childDelegate: ListWheelChildBuilderDelegate(
              builder: (context, index) {
                if (index < 0 || index >= itemCount) return null;
                final value = minValue + index;
                return Center(
                  child: Text(
                    suffix != null ? '$value $suffix' : '$value',
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface,
                      fontSize: 24,
                    ),
                  ),
                );
              },
              childCount: itemCount,
            ),
          ),
        ],
      ),
    );
  }
}
