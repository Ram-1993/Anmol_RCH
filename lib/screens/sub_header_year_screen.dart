import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/ecs_provider.dart';
import '../utils/app_styles.dart';
import '../utils/app_utils.dart';

/// Created By Nawab Singh Koli
class SubHeaderYearScreen extends ConsumerStatefulWidget {
  final String subCenter;
  final String village;
  final String years;
  final int mode;
  // final List<Map<String, String>> villageListWithCode; // ✅ villages with codes
  final void Function(String?, String?, String?, List<QueryRow>) callbackFunction; // 👈 typed callback

  const SubHeaderYearScreen({
    super.key,
    required this.subCenter,
    required this.village,
    required this.years,
    required this.mode,
    // required this.villageListWithCode,
    required this.callbackFunction,
  });

  @override
  ConsumerState<SubHeaderYearScreen> createState() => _SubHeaderYearScreenState();
}

class _SubHeaderYearScreenState extends ConsumerState<SubHeaderYearScreen> {
  String? selectedSubCenter;     // SubCenter
  String? selectedVillage;    // Village
  String? selectedYears;     // YEAR
  late EcsProvider ecsProvider;
  late int mode;

  List<QueryRow> dueList = [];

  void _onSelectionChange() {
    debugPrint("Header:- SubCenter: $selectedSubCenter | Village: $selectedVillage | Year: $selectedYears",);
    /*if (selectedSubCenter != null && selectedVillage != null && selectedYears != null) {
      widget.callbackFunction(selectedSubCenter!, selectedVillage!, selectedYears!, dueList!);
    }*/
    widget.callbackFunction(selectedSubCenter, selectedVillage, selectedYears, dueList);
  }

  @override
  void initState() {
    super.initState();
    ecsProvider = ref.read(ecsProviderProvider);
    mode = widget.mode;

    /*WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ecsProvider.getSubCentersWithAll();
      await ecsProvider.getAllVillageNames('0', true);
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
                        hint: Text('All',
                          style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 14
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
                        items: ecsProvider.subCenterWithAll.map((e) {
                          final subCenterName = e['subCenterName'] ?? '';
                          final subCenterCode = e['subCenterCode'] ?? '';
                          debugPrint("subCenterCode $subCenterCode");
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
                        onChanged: (value) async {
                          if (value != null) {
                            setState(() {
                              selectedSubCenter = value;
                              selectedVillage = null;
                              // selectedYears = null; // ✅ Reset ASHA dropdown when village changes
                              debugPrint('🏡 SelectedSubCenterCodeRam: $selectedSubCenter');

                              ecsProvider.getAllVillageNames(selectedSubCenter, true);
                            });

                            if(mode == 2) {
                              dueList = await ecsProvider.getEctDueList(selectedSubCenter, selectedVillage, selectedYears);
                            }
                            else if(mode == 3) {
                              dueList = await ecsProvider.getPwDueList(selectedVillage, selectedYears);
                            }

                            debugPrint('🏡 Selected subCenterCode: $selectedSubCenter');
                            _onSelectionChange();
                          }
                        },
                      )
                    )
                  ],
                  )
                ),

                SizedBox(width: 10,),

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
                          value: selectedVillage,
                          hint: Text('All',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                                fontSize: 14
                            ),),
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
                            debugPrint("VillageCode $villageCode");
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
                          onChanged: (value) async {
                            if (value != null) {
                              setState(() {
                                selectedVillage = value;
                                // selectedYears = null; // ✅ Reset ASHA dropdown when village changes
                              });

                              if(mode == 2) {
                                dueList = await ecsProvider.getEctDueList(selectedSubCenter, selectedVillage, selectedYears);
                              }
                              else if(mode == 3) {
                                dueList = await ecsProvider.getPwDueList(selectedVillage, selectedYears);
                              }

                              debugPrint('🏡 Selected Village Code: $selectedVillage');
                              // _fetchAshaDetails(value,); // ✅ call once when user selects
                              _onSelectionChange();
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
                            widget.years,
                            style: AppStyles.drawerTextStyle.copyWith(
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        // Expanded so dropdown takes remaining space
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: selectedYears,
                            hint: Text('All',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14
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
                            // 🔹 Generate dropdown items from AppUtils
                            items: AppUtils()
                                .getFinancialYearFromCurrentYear()
                                .map(
                                  (year) => DropdownMenuItem<String>(
                                value: year,
                                child: Text(
                                  year,
                                  style: AppStyles.normalTextStyle.copyWith(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ).toList(),
                            onChanged: (value) async {
                              if (value != null) {
                                setState(() {
                                  selectedYears = value;
                                });

                                if(mode == 2) {
                                  dueList = await ecsProvider.getEctDueList(selectedSubCenter, selectedVillage, selectedYears);
                                }
                                else if(mode == 3) {
                                  dueList = await ecsProvider.getPwDueList(selectedVillage, selectedYears);
                                }

                                debugPrint('🏡 Selected Year: $selectedYears');
                                _onSelectionChange();
                              }
                            },
                          ),
                        ),
                      ],
                    )
                ),

                SizedBox(width: 10,),

                Expanded(
                    flex: 1,
                    child: Container()
                )
              ],
            ),
          )
        ],
      ),
    );
  }

/*  Future<void> _fetchAshaDetails(String villageCode) async {
    await ref.read(ecsProviderProvider).fetchAshaDetails(villageCode);
    // No setState needed → ref.watch auto refreshes ASHA dropdown
  }*/
}
