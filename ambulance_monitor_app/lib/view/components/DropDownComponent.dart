import 'package:flutter/material.dart';

class DropDownComponent extends StatelessWidget {
  final String label;
  final List<String> items;
  const DropDownComponent({
    super.key,
    required this.label,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 4),

          DropdownButtonFormField<String>(
            items:
                items
                    .map(
                      (item) => DropdownMenuItem(
                        value: item,
                        child: Text(item, style: const TextStyle(fontSize: 11)),
                      ),
                    )
                    .toList(),
            onChanged: (_) {},

            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 8,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              isDense: true,
            ),
          ),
        ],
      ),
    );
  }
}
