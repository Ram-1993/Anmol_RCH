import 'package:flutter/material.dart';

class ChildrenBornWidget extends StatelessWidget {
  final String title;
  final int maleValue;
  final int femaleValue;
  final ValueChanged<int> onMaleChanged;
  final ValueChanged<int> onFemaleChanged;

  const ChildrenBornWidget({
    super.key,
    required this.title,
    required this.maleValue,
    required this.femaleValue,
    required this.onMaleChanged,
    required this.onFemaleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          /// ---------- ONE LINE ROW ----------
          Row(
            children: [
              Expanded(
                child: _singleItem(
                  label: "Male",
                  selectedValue: maleValue,
                  onChanged: onMaleChanged,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _singleItem(
                  label: "Female",
                  selectedValue: femaleValue,
                  onChanged: onFemaleChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Dropdown + Text in One Horizontal Line
  Widget _singleItem({
    required String label,
    required int selectedValue,
    required ValueChanged<int> onChanged,
  }) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.grey.shade500),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                value: selectedValue,
                isExpanded: true,
                items: List.generate(
                  16,
                      (i) => DropdownMenuItem(
                    value: i,
                    child: Text(i.toString()),
                  ),
                ),
                onChanged: (val) => onChanged(val!),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
