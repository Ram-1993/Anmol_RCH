import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../db_helper/app_database.dart';
import '../models/village_data_result.dart';

Future<VillageDataResult> getAllVillageList(AppDatabase db) async {
  List<String> lables = [];
  List<String> allSubCenterCodeListWithZero = [];
  List<String> allVillageHealthFacilityCode = [];
  final result = await db.getSelectVillage();
  // Equivalent of village_code list
  // print('Index:result $result');
  for (final row in result) {
    // final data = row;
    if (kDebugMode) {
      print('Index:: ${const JsonEncoder.withIndent('  ').convert(row)}');
    }
    // Assuming column names in DB are same as in your Java code
    lables.add(row['village_code']?.toString() ?? '');
    final subCode = row['sub_center_code']?.toString() ?? '0';
    allSubCenterCodeListWithZero.add(subCode);
    final healthCode = row['HealthFacilty_Code']?.toString() ?? '0';
    allVillageHealthFacilityCode.add(healthCode);
  }

  return VillageDataResult(
    villageCodes: lables,
    subCenterCodes: allSubCenterCodeListWithZero,
    healthFacilityCodes: allVillageHealthFacilityCode,
  );
}