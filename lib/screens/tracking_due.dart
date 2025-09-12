import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/ecs_provider.dart';
import '../utils/header.dart';


class TrackingDue extends ConsumerStatefulWidget {
  const TrackingDue({super.key});

  @override
  ConsumerState<TrackingDue> createState() => _TrackingDueState();
}

class _TrackingDueState extends ConsumerState<TrackingDue> {
  List<Map<String, String>> villageListWithCode = [];
  @override
  void initState() {
    super.initState();
    _loadVillageData();
  }

  Future<void> _loadVillageData() async {
    try {
      final ecsProvider = ref.read(ecsProviderProvider);
      await ecsProvider.loadCounts();

      final villages = ecsProvider.villagesList.map<Map<String, String>>((v) => {
        "villageName": v['villageName']?.toString() ?? '',
        "villageCode": v['villageCode']?.toString() ?? '',
        "subCenterCode": v['subCenterCode']?.toString() ?? '',
        "subCenterName": v['subCenterName']?.toString() ?? '',
      }).toList();

      if (mounted) {
        setState(() => villageListWithCode = villages);
      }
    } catch (e, st) {
      debugPrint("⚠️ Error loading village data: $e\n$st");
    }
  }

  @override
  Widget build(BuildContext context) {
    const loader = Center(child: CircularProgressIndicator());
    final title = 'str_tracking_due'.tr();
    final lblSubCenter = 'subcenter'.tr();
    final lblVillage = 'village'.tr();
    final lblYears = 'lb_sbhdr_year'.tr();

    return Scaffold(
      appBar: Header(label: title),
      body: villageListWithCode.isEmpty
          ? loader
          : DropdownFormLeftLabels(
        subCenter: lblSubCenter,
        village: lblVillage,
        villageListWithCode: villageListWithCode,
        years: lblYears,
      ),
    );
  }
}
