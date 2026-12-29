import 'package:anmol/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Created By Nawab Singh Koli
class EctServicesListHeader extends StatelessWidget {

  const EctServicesListHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.groupButtonDialogFocused,
      width: double.infinity,
      height: 80,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _divider(),
          // Visit No
          _buildCell("Visit No", flex: 10),
          _divider(),

          // Date of Visit
          _buildCell("Date of Visit", flex: 24),
          _divider(),

          // Type of Contraceptive Method
          _buildCell("Type of Contraceptive Method", flex: 20),
          _divider(),

          // Pregnancy Test Status
          _buildCell("Pregnancy", flex: 23),
          _divider(),

          // Pregnancy Test Result
          _buildCell("Pregnancy Test Result", flex: 23),
          _divider(),
        ],
      ),
    );
  }

  Widget _buildCell(String text, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Text(
            text,
            style: const TextStyle(fontSize: 12, color: Colors.black, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  /// Divider equivalent to `<View ... android:background="@android:color/darker_gray"/>`
  Widget _divider() {
    return Container(
      width: 1,
      color: Colors.grey.shade700,
    );
  }
}