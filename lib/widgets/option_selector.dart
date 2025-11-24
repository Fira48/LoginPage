import 'package:flutter/material.dart';

class OptionSelector<T> extends StatelessWidget {
  final String label;
  final List<SelectorOption<T>> options;
  final T? selectedValue;
  final ValueChanged<T>? onChanged;

  const OptionSelector({
    Key? key,
    required this.label,
    required this.options,
    this.selectedValue,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(label, textAlign: TextAlign.left),
        ),
        const SizedBox(width: 40),
        Expanded(
          child: Wrap(
            spacing: 20,
            runSpacing: 10,
            children: options.map((option) {
              final isSelected = selectedValue == option.value;
              return InkWell(
                onTap: () => onChanged?.call(option.value),
                borderRadius: BorderRadius.circular(20),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      backgroundColor: isSelected 
                          ? Colors.blue[200] 
                          : Colors.blue[50],
                      child: Icon(
                        option.icon,
                        color: isSelected ? Colors.blue[900] : Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      option.label,
                      style: TextStyle(
                        fontWeight: isSelected 
                            ? FontWeight.bold 
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class SelectorOption<T> {
  final String label;
  final IconData icon;
  final T value;

  const SelectorOption({
    required this.label,
    required this.icon,
    required this.value,
  });
}
