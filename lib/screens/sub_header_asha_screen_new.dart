import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/ecs_provider.dart';
import '../utils/app_styles.dart';

/// Created By Nawab Singh Koli
class SubHeaderAshaScreenNew extends ConsumerStatefulWidget {
  final String subCenter;
  final String village;
  final String asha;
  final List<Map<String, String>> villageListWithCode; // ✅ villages with codes
  final void Function(String?, String?, String?) callbackFunction; // 👈 typed callback

  const SubHeaderAshaScreenNew({
    super.key,
    required this.subCenter,
    required this.village,
    required this.asha,
    required this.villageListWithCode,
    required this.callbackFunction,
  });

  @override
  ConsumerState<SubHeaderAshaScreenNew> createState() => _SubHeaderAshaScreenNewState();
}

class _SubHeaderAshaScreenNewState extends ConsumerState<SubHeaderAshaScreenNew> {
  String? selectedSubCenter;     // SubCenter
  String? selectedVillage;    // Village
  String? selectedAsha;     // ASHA

  late EcsProvider ecsProvider;

  void _onSelectionChange() {
    debugPrint("Header:- SubCenter: $selectedSubCenter | Village: $selectedVillage | Asha: $selectedAsha",);
    /*if (selectedSubCenter != null && selectedVillage != null && selectedAsha != null) {
      widget.callbackFunction(selectedSubCenter!, selectedVillage!, selectedAsha!,);
    }*/
    widget.callbackFunction(selectedSubCenter, selectedVillage, selectedAsha,);
  }

  @override
  void initState() {
    super.initState();
    ecsProvider = ref.read(ecsProviderProvider);

    /*debugPrint("widget.subCenter: ${widget.subCenter}");
    debugPrint("widget.village: ${widget.village}");
    debugPrint("widget.asha: ${widget.asha}");

    selectedSubCenter = widget.subCenter;*/

    /*WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ecsProvider.getSubCentersWithoutAll();
      await ecsProvider.getAllVillageNames('0', false);
    });*/
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(4.0),
      child: Column(
        children: [
          /// -------- SubCenter + Village Row --------
          SizedBox(
            height: 40,
            child: Row(
              children: [
                /// SubCenter Dropdown
                Expanded(
                  flex: 1,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 55,
                        child: Text(
                          'subcenter'.tr(),
                          style: AppStyles.drawerTextStyle.copyWith(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      /// Dropdown
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedSubCenter,
                          hint: Text(
                            'lb_dd_ssc'.tr(),
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          isExpanded: true,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 5,
                            ),
                          ),
                          items: ecsProvider.subCenterWithoutAll.map((e) {
                            return DropdownMenuItem<String>(
                              value: e['subCenterCode'],
                              child: Text(
                                e['subCenterName'] ?? '',
                                style: AppStyles.normalTextStyle.copyWith(
                                  fontSize: 14,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedSubCenter = value;
                              selectedVillage = null;
                              selectedAsha = null;
                            });

                            if (value != null) {
                              ecsProvider.getAllVillageNames(value, false);
                            }

                            debugPrint('🏡 Selected subCenterCode: $value');
                            _onSelectionChange();
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                /// Village Dropdown (depends on SubCenter)
                Expanded(
                  flex: 1,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 55,
                        child: Text(
                          'village'.tr(),
                          style: AppStyles.drawerTextStyle.copyWith(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedVillage,
                          hint: Text(
                            'lb_wp_svl'.tr(),
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          isExpanded: true,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 5,
                            ),
                          ),
                          items: ecsProvider.villagesList.map((e) {
                            return DropdownMenuItem<String>(
                              value: e['villageCode'],
                              child: Text(
                                e['villageName'] ?? '',
                                style: AppStyles.normalTextStyle.copyWith(
                                  fontSize: 14,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedVillage = value;
                              selectedAsha = null; // ✅ Reset ASHA dropdown when village changes
                            });

                            if (value != null) {
                              _fetchAshaDetails(value); // ✅ call once when user selects
                            }

                            debugPrint('🏡 Selected Village Code: $value');
                            _onSelectionChange();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          /// -------- ASHA Dropdown --------
          SizedBox(
            height: 40,
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 55,
                        child: Text(
                          'lb_ad_asha'.tr(),
                          style: AppStyles.drawerTextStyle.copyWith(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      // Expanded so dropdown takes remaining space
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedAsha,
                          hint: Text(
                            'lb_wp_sas'.tr(),
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          isExpanded: true,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 5,
                            ),
                          ),
                          items: ecsProvider.ashaList.map((e) {
                            return DropdownMenuItem<String>(
                              value: e['ashaCode'], // ✅ store only code
                              child: Text(
                                "${e['ashaName']} (${e['ashaCode']})", // ✅ show name + code
                                style: AppStyles.normalTextStyle.copyWith(
                                  fontSize: 14,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedAsha = value;
                            });
                            _onSelectionChange();
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),
                const Expanded(flex: 1, child: SizedBox()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _fetchAshaDetails(String villageCode) async {
    await ref.read(ecsProviderProvider).fetchAshaDetails(villageCode);
  }
}
