import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/ecs_provider.dart';
import '../utils/app_styles.dart';

class SubHeaderAshaScreen extends ConsumerStatefulWidget {
  final String subCenter;
  final String village;
  final String asha;
  final List<Map<String, String>> villageListWithCode;
  final void Function(String, String, String)
  callbackFunction; // 👈 typed callback

  const SubHeaderAshaScreen({
    super.key,
    required this.subCenter,
    required this.village,
    required this.asha,
    required this.villageListWithCode,
    required this.callbackFunction,
  });

  @override
  ConsumerState<SubHeaderAshaScreen> createState() =>
      _SubHeaderAshaScreenState();
}

class _SubHeaderAshaScreenState extends ConsumerState<SubHeaderAshaScreen> {
  String? selectedSubCenter;
  String? selectedVillage;
  String? selectedAsha;

  void _onSelectionChange() {
    if (selectedSubCenter != null &&
        selectedVillage != null &&
        selectedAsha != null) {
      widget.callbackFunction(
        selectedSubCenter!,
        selectedVillage!,
        selectedAsha!,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ecsProvider = ref.watch(ecsProviderProvider);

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
                          widget.subCenter,
                          style: AppStyles.drawerTextStyle.copyWith(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: selectedSubCenter,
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
                          items: ecsProvider.subCenter.map((e) {
                            final subCenterName = e['subCenterName'] ?? '';
                            final subCenterCode = e['subCenterCode'] ?? '';

                            print("subCenterCode_Ram $subCenterCode");
                            return DropdownMenuItem<String>(
                              value: subCenterCode,
                              child: Text(
                                subCenterName,
                                style: AppStyles.normalTextStyle.copyWith(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedSubCenter = value;
                                selectedVillage = null;
                                selectedAsha =
                                    null; // ✅ Reset ASHA dropdown when village changes
                              });
                              _onSelectionChange();
                              print('🏡 Selected subCenterCode: $value');
                            }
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
                          widget.village,
                          style: AppStyles.drawerTextStyle.copyWith(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: selectedVillage,
                          hint: Text(
                            'lb_wp_svl'.tr(),
                            style: TextStyle(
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
                            final villageName = e['villageName'] ?? '';
                            final villageCode = e['villageCode'] ?? '';
                            print("VillageCode_Ram $villageCode");
                            return DropdownMenuItem<String>(
                              value: villageCode,
                              child: Text(
                                villageName,
                                style: AppStyles.normalTextStyle.copyWith(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedVillage = value;
                                selectedAsha =
                                    null; // ✅ Reset ASHA dropdown when village changes
                              });
                              _onSelectionChange();
                              print('🏡 Selected Village Code: $value');
                              _fetchAshaDetails(
                                value,
                              ); // ✅ call once when user selects
                            }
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
                          widget.asha,
                          style: AppStyles.drawerTextStyle.copyWith(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      // Expanded so dropdown takes remaining space
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: selectedAsha,
                          hint: Text(
                            'lb_wp_sas'.tr(),
                            style: TextStyle(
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
                            final name = e['ashaName'] ?? '';
                            final code = e['ashaCode'] ?? '';
                            return DropdownMenuItem<String>(
                              value: code, // ✅ store only code
                              child: Text(
                                "$name ($code)", // ✅ show name + code
                                style: AppStyles.normalTextStyle.copyWith(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (val) {
                            setState(() => selectedAsha = val);
                            _onSelectionChange();
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 10),

                Expanded(flex: 1, child: Container()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _fetchAshaDetails(String villageCode) async {
    await ref.read(ecsProviderProvider).fetchAshaDetails(villageCode);
    // No setState needed → ref.watch auto refreshes ASHA dropdown
  }
}
