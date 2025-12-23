import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/ecs_provider.dart';
import '../utils/app_styles.dart';
import '../utils/show_toast_over_dialog.dart';

/// Created By Nawab Singh Koli
/// ----------------- HEADER -----------------
class HeaderEc extends ConsumerStatefulWidget implements PreferredSizeWidget {
  final String label;

  const HeaderEc({super.key, required this.label});

  @override
  ConsumerState<HeaderEc> createState() => _HeaderState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _HeaderState extends ConsumerState<HeaderEc> {
  @override
  Widget build(BuildContext context) {
    final ecsProvider = ref.watch(ecsProviderProvider);

    return AppBar(
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF007EA7), Color(0xFF003757)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      leadingWidth: 350,
      leading: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BackButton(color: Colors.white),
            const SizedBox(width: 4),
            Image.asset(
              'assets/images/ic_pregnant_woman.png',
              width: 40,
              height: 40,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.label,
                    style: AppStyles.drawerTextStyle.copyWith(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    ecsProvider.anmDetails.isNotEmpty &&
                        (ecsProvider.anmDetails.first.ANM_ID.isNotEmpty ??
                            false)
                        ? "${ecsProvider.anmDetails.first.ANM_ID} | v5.0.20"
                        : "No ANM ID | v5.0.20",
                    style: AppStyles.drawerTextStyle.copyWith(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.circle_rounded, color: Colors.green),
          onPressed: () {},
        ),
      ],
    );
  }
}

/// ----------------- DROPDOWNS -----------------

class DropdownFormLeftLabels extends ConsumerStatefulWidget {
  final String subCenter;
  final String village;
  final String asha;
  final List<Map<String, String>> villageListWithCode; // ✅ villages with codes

  const DropdownFormLeftLabels({
    super.key,
    required this.subCenter,
    required this.village,
    required this.asha,
    required this.villageListWithCode,
  });

  @override
  ConsumerState<DropdownFormLeftLabels> createState() =>
      _DropdownFormLeftLabelsState();
}

class _DropdownFormLeftLabelsState extends ConsumerState<DropdownFormLeftLabels> {
  String? firstValue; // SubCenter
  String? secondValue; // Village
  String? thirdValue; // ASHA

  @override
  Widget build(BuildContext context) {
    final ecsProvider = ref.watch(ecsProviderProvider);

    // 🔹 Extract SubCenter list (unique values only)
    final subCenterList = widget.villageListWithCode
        .map((v) => v['subCenterName'] ?? '')
        .where((s) => s.isNotEmpty)
        .toSet()
        .toList();

    // 🔹 Filter villages based on selected SubCenter
    final filteredVillageList = firstValue == null
        ? widget.villageListWithCode
        : widget.villageListWithCode
        .where((v) => v['subCenterName'] == firstValue)
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          /// -------- SubCenter + Village Row --------
          Row(
            children: [
              /// SubCenter Dropdown
              Expanded(
                child: Row(
                  children: [
                    SizedBox(
                      width: 80,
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
                        value: firstValue,
                        hint: const Text("Select SubCenter"),
                        isExpanded: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                        ),
                        onChanged: (val) {
                          setState(() {
                            firstValue = val;
                            secondValue =
                            null; // reset village when subCenter changes
                          });
                        },
                        items: subCenterList
                            .map(
                              (e) => DropdownMenuItem(
                            value: e,
                            child: Text(
                              e,
                              style: AppStyles.normalTextStyle.copyWith(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              /// Village Dropdown (depends on SubCenter)
              Expanded(
                child: Row(
                  children: [
                    SizedBox(
                      width: 80,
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
                        value: secondValue,
                        hint: const Text("Select Village"),
                        isExpanded: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                        ),
                        onChanged: (val) {
                          setState(() {
                            secondValue = val;
                            thirdValue = null; // ✅ Reset ASHA dropdown when village changes
                          });

                          if (val != null) {
                            final selectedVillage = filteredVillageList
                                .firstWhere(
                                  (v) => v['villageName'] == val,
                              orElse: () =>
                              {}, // returns empty map if not found
                            );

                            if (selectedVillage.isNotEmpty) {
                              final villageCode =
                                  selectedVillage['villageCode'] ?? '';
                              // showToastOverDialog(context, "Selected VillageCode: $villageCode");
                              _fetchAshaDetails(
                                villageCode,
                              ); // ✅ fetch from provider
                            } else {
                              debugPrint("⚠️ No village found for $val");
                            }
                          }
                        },

                        items: filteredVillageList
                            .map(
                              (v) => DropdownMenuItem(
                            value: v['villageName'],
                            child: Text(
                              v['villageName'] ?? '',
                              style: AppStyles.normalTextStyle.copyWith(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          /// -------- ASHA Dropdown --------
          Row(
            children: [
              SizedBox(
                width: 80,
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
                  value: thirdValue,
                  hint: const Text("Select ASHA"),
                  isExpanded: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                  ),
                  onChanged: (val) {
                    setState(() => thirdValue = val);
                    if (val != null) {
                      final selectedAsha = ecsProvider.ashaList.firstWhere(
                            (e) => e['ashaCode'] == val,
                        orElse: () => <String, dynamic>{}, // ✅ empty map
                      );
                      if (selectedAsha.isNotEmpty) {
                        final name = selectedAsha['ashaName'] ?? '';
                        showToastOverDialog(
                          context,
                          "Selected: $name with Code $val",
                        );

                      }
                    }
                  },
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
                ),
              ),
            ],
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
