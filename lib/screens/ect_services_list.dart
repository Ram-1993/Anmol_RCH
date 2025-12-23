import 'package:anmol/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Created By Nawab Singh Koli
class EctServicesList extends StatelessWidget {

  final String? visitNo;
  final String? visitDate;
  final String? method;
  final String? pregnancy;
  final String? pregTestResult;

  const EctServicesList({
    super.key,
    required this.visitNo,
    required this.visitDate,
    required this.method,
    required this.pregnancy,
    required this.pregTestResult
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.whiteColor,
      width: double.infinity,
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _divider(),
          // Visit No
          _buildCell(visitNo as String, flex: 10),
          _divider(),

          // Date of Visit
          _buildCell(visitDate, flex: 24),
          _divider(),

          // Type of Contraceptive Method
          _buildCell(method, flex: 20),
          _divider(),

          // Pregnancy Test Status
          _buildCell(pregnancy, flex: 23),
          _divider(),

          // Pregnancy Test Result
          _buildCell(pregTestResult, flex: 23),
          _divider(),
        ],
      ),
    );

    /*return Container(
      width: double.infinity,
      height: 100,
      color: AppColors.groupButtonDialogFocused,
      child: Card(
        // margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
        elevation: 0,
        // color: AppColors.groupButtonDialogFocused,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)
        ),
        child: Row(
          spacing: 5,
          children: [
            Text('Visit No.', style: TextStyle(fontSize: 16),),
            Text('Date of Visit'),
            Text('Type of Contraceptive Method'),
            Text('Pregnancy'),
            Text('Pregnancy Test Result')
          ],
        ),
      ),
    );*/

    /*return Card(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      elevation: 4,
      color: AppColors.groupButtonDialogFocused,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12)
      ),
      child: Row(
        spacing: 10,
        children: [
          Text('visitNo', style: TextStyle(fontSize: 16),),
          Text('visitDate'),
          Text('method'),
          Text('pregnancy'),
          Text('pregTestResult')
        ],
      ),
    );*/
  }

  Widget _buildCell(String? text, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            text!,
            style: const TextStyle(fontSize: 12, color: Colors.black),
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