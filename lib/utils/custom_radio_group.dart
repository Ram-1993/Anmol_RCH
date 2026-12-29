import 'package:flutter/material.dart';

class CustomRadioGroup extends StatefulWidget {
  final String label; // Title like "Caste" or "Gender"
  final List<String> options; // Options like ["SC", "ST", "Other"]
  final String? selectedValue; // Current selected option
  final ValueChanged<String> onChanged; // Callback when selection changes
  final bool showOtherField; // If true, shows TextField when "Other" selected

  const CustomRadioGroup({
    super.key,
    required this.label,
    required this.options,
    required this.onChanged,
    this.selectedValue,
    this.showOtherField = false,
  });

  @override
  State<CustomRadioGroup> createState() => _CustomRadioGroupState();
}

class _CustomRadioGroupState extends State<CustomRadioGroup> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedValue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // 👈 ensures full width
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label (title)
          Text(
            widget.label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          // Radio buttons
          Wrap(
            spacing: 12,
            children: widget.options.map((option) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Radio<String>(
                    value: option,
                    groupValue: _selected,
                    activeColor: Colors.blue,
                    onChanged: (val) {
                      setState(() {
                        _selected = val;
                      });
                      widget.onChanged(val!);
                    },
                  ),
                  Text(option, style: const TextStyle(fontSize: 14)),
                ],
              );
            }).toList(),
          ),

          // Optional: show text field when “Other” selected
/*          if (widget.showOtherField && _selected == "Other") ...[
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: "Enter ${widget.label.toLowerCase()} name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (val) {
                // Optionally pass custom value
                widget.onChanged(val);
              },
            ),
          ],*/
        ],
      ),
    );
  }
}
