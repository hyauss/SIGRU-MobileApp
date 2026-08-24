import 'package:flutter/material.dart';

class TextfFieldComponent extends StatelessWidget {
    final String label;
    final int maxLines;
    
    const TextfFieldComponent({
    super.key,
    required this.label,
    this.maxLines = 1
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
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          TextField(
            maxLines: maxLines,
            style: const TextStyle(
              fontSize: 11,
            ),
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