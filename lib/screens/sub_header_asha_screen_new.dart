import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/ecs_provider.dart';
import '../utils/app_styles.dart';

class SubHeaderAshaScreenNew extends ConsumerStatefulWidget {
  final String subCenter;
  final String village;
  final String asha;
  final List<Map<String, String>> villageListWithCode;
  final void Function(String?, String?, String?) callbackFunction;

  const SubHeaderAshaScreenNew({
    super.key,
    required this.subCenter,
    required this.village,
    required this.asha,
    required this.villageListWithCode,
    required this.callbackFunction,
  });

  @override
  ConsumerState<SubHeaderAshaScreenNew> createState() =>
      _SubHeaderAshaScreenNewState();
}

class _SubHeaderAshaScreenNewState
    extends ConsumerState<SubHeaderAshaScreenNew> {

  String? selectedSubCenter;
  String? selectedVillage;
  String? selectedAsha;

  void _onSelectionChange() {
    widget.callbackFunction(
      selectedSubCenter,
      selectedVillage,
      selectedAsha,
    );
  }

  @override
  void initState() {
    super.initState();

    selectedSubCenter = widget.subCenter;
    selectedVillage = widget.village;
    selectedAsha = widget.asha;

    WidgetsBinding.instance.addPostFrameCallback((_) async {

      final ecsProvider = ref.read(ecsProviderProvider);

      await ecsProvider.getSubCentersWithoutAll();

      if (selectedSubCenter != null && selectedSubCenter!.isNotEmpty) {
        await ecsProvider.getAllVillageNames(selectedSubCenter!, false);

        if (selectedVillage != null && selectedVillage!.isNotEmpty) {
          await ecsProvider.fetchAshaDetails(selectedVillage!);
        }
      }

      if (mounted) {
        setState(() {});
      }

      _onSelectionChange();
    });
  }

  @override
  Widget build(BuildContext context) {

    final ecsProvider = ref.watch(ecsProviderProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(4.0),
      child: Column(
        children: [

          /// ---------------- SUBCENTER + VILLAGE ----------------

          SizedBox(
            height: 40,
            child: Row(
              children: [

                /// SUBCENTER
                Expanded(
                  child: Row(
                    children: [

                      SizedBox(
                        width: 55,
                        child: Text(
                          'subcenter'.tr(),
                          style: AppStyles.drawerTextStyle.copyWith(
                              fontSize: 14, color: Colors.black),
                        ),
                      ),

                      Expanded(
                        child: DropdownButtonFormField<String>(

                          /// 🔹 SAFE VALUE CHECK
                          value: ecsProvider.subCenterWithoutAll.any(
                                  (e) =>
                              e['subCenterCode'] == selectedSubCenter)
                              ? selectedSubCenter
                              : null,

                          hint: Text('lb_dd_ssc'.tr()),

                          isExpanded: true,

                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8)),
                            contentPadding:
                            const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                          ),

                          items: ecsProvider.subCenterWithoutAll.map((e) {
                            return DropdownMenuItem<String>(
                              value: e['subCenterCode'],
                              child: Text(
                                e['subCenterName'] ?? '',
                                style: AppStyles.normalTextStyle
                                    .copyWith(fontSize: 14),
                              ),
                            );
                          }).toList(),

                          onChanged: (value) async {

                            setState(() {
                              selectedSubCenter = value;
                              selectedVillage = null;
                              selectedAsha = null;
                            });

                            if (value != null) {
                              await ecsProvider.getAllVillageNames(value, false);
                            }

                            _onSelectionChange();
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                /// ---------------- VILLAGE ----------------

                Expanded(
                  child: Row(
                    children: [

                      SizedBox(
                        width: 55,
                        child: Text(
                          'village'.tr(),
                          style: AppStyles.drawerTextStyle.copyWith(
                              fontSize: 14, color: Colors.black),
                        ),
                      ),

                      Expanded(
                        child: DropdownButtonFormField<String>(

                          /// 🔹 SAFE VALUE CHECK
                          value: ecsProvider.villagesList.any(
                                  (e) => e['villageCode'] == selectedVillage)
                              ? selectedVillage
                              : null,

                          hint: Text('lb_wp_svl'.tr()),

                          isExpanded: true,

                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8)),
                            contentPadding:
                            const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                          ),

                          items: ecsProvider.villagesList.map((e) {
                            return DropdownMenuItem<String>(
                              value: e['villageCode'],
                              child: Text(
                                e['villageName'] ?? '',
                                style: AppStyles.normalTextStyle
                                    .copyWith(fontSize: 14),
                              ),
                            );
                          }).toList(),

                          onChanged: (value) async {

                            setState(() {
                              selectedVillage = value;
                              selectedAsha = null;
                            });

                            if (value != null) {
                              await ecsProvider.fetchAshaDetails(value);
                            }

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

          /// ---------------- ASHA ----------------

          SizedBox(
            height: 40,
            child: Row(
              children: [

                Expanded(
                  child: Row(
                    children: [

                      SizedBox(
                        width: 55,
                        child: Text(
                          'lb_ad_asha'.tr(),
                          style: AppStyles.drawerTextStyle.copyWith(
                              fontSize: 14, color: Colors.black),
                        ),
                      ),

                      Expanded(
                        child: DropdownButtonFormField<String>(

                          value: ecsProvider.ashaList.any(
                                  (e) => e['ashaCode'] == selectedAsha)
                              ? selectedAsha
                              : null,

                          hint: Text('lb_wp_sas'.tr()),

                          isExpanded: true,

                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8)),
                            contentPadding:
                            const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                          ),

                          items: ecsProvider.ashaList.map((e) {
                            return DropdownMenuItem<String>(
                              value: e['ashaCode'],
                              child: Text(
                                "${e['ashaName']} (${e['ashaCode']})",
                                style: AppStyles.normalTextStyle
                                    .copyWith(fontSize: 14),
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
                const Expanded(child: SizedBox()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}