import 'package:flutter/material.dart';

class DatePickerComponent extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final DateTime? initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime>? onDateChanged;
  final String? hintText;

  const DatePickerComponent({
    super.key,
    required this.label,
    required this.controller,
    this.initialDate,
    required this.firstDate,
    required this.lastDate,
    this.onDateChanged,
    this.hintText
  });

  @override
  Widget build(BuildContext context) {
    return
    Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 8),
    TextField(
      controller: controller,
      readOnly: true,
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
      onTap: () async {
        final selectedDate = await showDatePicker(
          context: context,
          initialDate: initialDate ?? DateTime.now(),
          firstDate: firstDate,
          lastDate: lastDate,
        );

        if (selectedDate != null) {
          controller.text =
              "${selectedDate.day.toString().padLeft(2, '0')}/"
              "${selectedDate.month.toString().padLeft(2, '0')}/"
              "${selectedDate.year}";

          onDateChanged?.call(selectedDate);
        }
     },
          ),
        ],
      ),
    );
  }
}