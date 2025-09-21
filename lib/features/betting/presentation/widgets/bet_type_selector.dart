import 'package:flutter/material.dart';
import '../../domain/entities/bet_entity.dart';

class BetTypeSelector extends StatelessWidget {
  final BetType? selectedType;
  final Function(BetType) onTypeSelected;

  const BetTypeSelector({
    super.key,
    required this.selectedType,
    required this.onTypeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: BetType.values.map((type) {
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: RadioListTile<BetType>(
            title: Text(
              type.displayName,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: Text(
              type.description,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            value: type,
            groupValue: selectedType,
            onChanged: (BetType? value) {
              if (value != null) {
                onTypeSelected(value);
              }
            },
            activeColor: Colors.blue,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          ),
        );
      }).toList(),
    );
  }
}
