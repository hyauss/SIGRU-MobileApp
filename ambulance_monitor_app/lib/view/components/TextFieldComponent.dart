import 'package:flutter/material.dart';

class TextfFieldComponent extends StatelessWidget {
    final String label;
    final int maxLines;
    final TextEditingController? controller;
    final ValueChanged<String?>? onChanged;
    final TextInputType keyboardType;
    final String? hintText;
    
    const TextfFieldComponent({
    super.key,
    required this.label,
    this.maxLines = 1,
    this.controller,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.hintText,
    });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            maxLines: maxLines,
            onChanged: onChanged,
            style: const TextStyle(
              fontSize: 14,
            ),
            decoration: InputDecoration(
              hintText: hintText,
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