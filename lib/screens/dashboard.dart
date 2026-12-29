import 'package:anmol/screens/drawer.dart';
import 'package:anmol/screens/pw_due_list.dart';
import 'package:anmol/screens/tracking_due.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/ec_registration_response.dart';
import '../provider/ecs_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';
import 'ec_registration.dart';
import 'ect_due_list.dart';

final languageProvider = StateProvider<Locale>((ref) {
  return const Locale('en');
});

class Dashboard extends ConsumerStatefulWidget {
  const Dashboard({super.key});

  @override
  ConsumerState<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends ConsumerState<Dashboard> {
  String? stateCode, stateName, districtCode, distName, healthBlockCode, blockName, healthFacilityType, healthFacilityCode, phcName,
      healthSubFacilityCode, subPhcName, villageCode, villageName, name, talukaCode, talukaName, contactNo, ashaName, ashaId, ruralUrban,
      districtMddsCode, anmId, hprId, gender, healthSubFacilityMapped, totalVillageMapped;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(ecsProviderProvider).loadCounts(); // 👈 load data once
    });
  }

  @override
  Widget build(BuildContext context) {
    // final locale = ref.watch(languageProvider);
    final ecsProvider = ref.watch(ecsProviderProvider);
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    if(ecsProvider.anmDetails.isNotEmpty) {
      stateCode = ecsProvider.anmDetails.first.stateCode;
      stateName = ecsProvider.anmDetails.first.stateName;
      districtCode = ecsProvider.anmDetails.first.districtCode;
      distName = ecsProvider.anmDetails.first.districtName;
      healthBlockCode = ecsProvider.anmDetails.first.healthBlockCode;
      blockName = ecsProvider.anmDetails.first.blockName;
      healthFacilityType = ecsProvider.anmDetails.first.healthFacilityType;
      healthFacilityCode = ecsProvider.anmDetails.first.healthFacilityCode;
      phcName = ecsProvider.anmDetails.first.phcName;
      healthSubFacilityCode = ecsProvider.anmDetails.first.healthSubFacilityCode;
      subPhcName = ecsProvider.anmDetails.first.subPhcName;
      villageCode = ecsProvider.anmDetails.first.villageCode;
      villageName = ecsProvider.anmDetails.first.villageName;
      name = ecsProvider.anmDetails.first.name;
      talukaCode = ecsProvider.anmDetails.first.talukaCode;
      talukaName = ecsProvider.anmDetails.first.talukaName;
      contactNo = ecsProvider.anmDetails.first.contactNo;
      ashaName = ecsProvider.anmDetails.first.ashaName;
      ashaId = ecsProvider.anmDetails.first.ashaId;
      ruralUrban = ecsProvider.anmDetails.first.ruralUrban;
      districtMddsCode = ecsProvider.anmDetails.first.districtMddsCode;
      anmId = ecsProvider.anmDetails.first.ANM_ID;
      hprId = ecsProvider.anmDetails.first.hprId;
      gender = ecsProvider.anmDetails.first.gender;
      healthSubFacilityMapped = ecsProvider.anmDetails.first.healthSubFacilityMapped;
      totalVillageMapped = ecsProvider.anmDetails.first.totalVillageMapped;
    }

    return MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(isTablet ? 1.2 : 1.0)), // font scaling
      child: Scaffold(
        backgroundColor: Colors.grey.shade200,
        appBar: AppBar(
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          flexibleSpace: Container(
            decoration: const BoxDecoration(gradient: LinearGradient(
                colors: [Color(0xFF007EA7), Color(0xFF003757)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight),
            ),
          ),
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      (ecsProvider.anmDetails.isNotEmpty
                          ? ecsProvider.anmDetails.first.name
                          : null) ??
                          "N/A",
                      style: AppStyles.drawerTextStyle.copyWith(
                        fontSize: isTablet ? 18 : 16,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      ecsProvider.anmDetails.isNotEmpty &&
                          (ecsProvider.anmDetails.first.ANM_ID.isNotEmpty)
                          ? "${ecsProvider.anmDetails.first.ANM_ID} | v5.0.20"
                          : "No ANM ID | v5.0.20",
                      style: AppStyles.drawerTextStyle.copyWith(
                        fontSize: isTablet ? 15 : 14,
                        color: Colors.white70,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications,
                        color: Colors.deepOrangeAccent),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.camera_alt_outlined,
                        color: Colors.white),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon:
                    const Icon(Icons.circle_rounded, color: Colors.green),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        drawer: const MyDrawer(),

        // Responsive body
        body: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isTablet ? 800 : double.infinity, // center cards
            ),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        EligibleCoupleCard(stateCode, stateName, districtCode, distName, healthBlockCode, blockName, healthFacilityType, healthFacilityCode, phcName,
                            healthSubFacilityCode, subPhcName, villageCode, villageName, name, talukaCode, talukaName, contactNo, ashaName, ashaId, ruralUrban,
                            districtMddsCode, anmId, hprId, gender, healthSubFacilityMapped, totalVillageMapped),
                        PregnantWomanCard(stateCode, stateName, districtCode, distName, healthBlockCode, blockName, healthFacilityType, healthFacilityCode, phcName,
                            healthSubFacilityCode, subPhcName, villageCode, villageName, name, talukaCode, talukaName, contactNo, ashaName, ashaId, ruralUrban,
                            districtMddsCode, anmId, hprId, gender, healthSubFacilityMapped, totalVillageMapped),
                        const ChildCard(),
                        const HomeMenuScreen(),
                      ],
                    ),
                  ),
                ),
                const DataSyncCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

}

class EligibleCoupleCard extends ConsumerWidget {
  final String? stateCode, stateName, districtCode, distName, healthBlockCode, blockName, healthFacilityType, healthFacilityCode, phcName,
      healthSubFacilityCode, subPhcName, villageCode, villageName, name, talukaCode, talukaName, contactNo, ashaName, ashaId, ruralUrban,
      districtMddsCode, anmId, hprId, gender, healthSubFacilityMapped, totalVillageMapped;

  const EligibleCoupleCard(this.stateCode, this.stateName, this.districtCode, this.distName, this.healthBlockCode, this.blockName, this.healthFacilityType, this.healthFacilityCode, this.phcName, this.healthSubFacilityCode, this.subPhcName, this.villageCode, this.villageName, this.name, this.talukaCode, this.talukaName, this.contactNo, this.ashaName, this.ashaId, this.ruralUrban, this.districtMddsCode, this.anmId, this.hprId, this.gender, this.healthSubFacilityMapped, this.totalVillageMapped, {super.key});

  /*String? get stateCodeGet => stateCode;
  String? get stateNameGet => stateName;
  String? get districtCodeGet => districtCode;
  String? get distNameGet => distName;
  String? get healthBlockCodeGet => healthBlockCode;
  String? get blockNameGet => blockName;
  String? get healthFacilityTypeGet => healthFacilityType;
  String? get healthFacilityCodeGet => healthFacilityCode;
  String? get phcNameGet => phcName;
  String? get healthSubFacilityCodeGet => healthSubFacilityCode;
  String? get subPhcNameGet => subPhcName;
  String? get villageCodeGet => villageCode;
  String? get villageNameGet => villageName;
  String? get nameGet => name;
  String? get talukaCodeGet => talukaCode;
  String? get talukaNameGet => talukaName;
  String? get contactNov => contactNo;
  String? get ashaNameGet => ashaName;
  String? get ashaIdGet => ashaId;
  String? get ruralUrbanGet => ruralUrban;
  String? get districtMddsCodeGet => districtMddsCode;
  String? get anmIdv => anmId;
  String? get hprIdv => hprId;
  String? get genderGet => gender;
  String? get healthSubFacilityMappedGet => healthSubFacilityMapped;
  String? get totalVillageMappedv => totalVillageMapped;*/

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ecsProvider = ref.watch(ecsProviderProvider);
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Container(
      margin: const EdgeInsets.all(6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 100 : 80,
                    vertical: 10,
                  ),
                  decoration: const BoxDecoration(
                    borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(8)),
                    color: AppColors.greenForDashboard,
                  ),
                  child: Text(
                    "eligible_couple".tr(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isTablet ? 18 : 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Container(
                width: isTablet ? 50 : 40,
                height: isTablet ? 50 : 43,
                decoration: const BoxDecoration(
                  color: AppColors.newGreenForDashboard,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(8),
                  ),
                ),
                child: const Icon(Icons.people, color: Colors.white, size: 25),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.newGreenForDashboard,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            padding: const EdgeInsets.all(4),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const EcRegistration()
                      ),
                    ),
                    child: buildStatBox("${ecsProvider.totalEC}",
                        'lb_registration_registered'.tr(), isTablet),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        // builder: (context) => const TrackingDue()
                        builder: (context) => EctDueList(stateCode, stateName, districtCode, distName, healthBlockCode, blockName, healthFacilityType, healthFacilityCode, phcName,
                        healthSubFacilityCode, subPhcName, villageCode, villageName, name, talukaCode, talukaName, contactNo, ashaName, ashaId, ruralUrban,
                        districtMddsCode, anmId, hprId, gender, healthSubFacilityMapped, totalVillageMapped),
                      ),
                    ),
                    child: buildStatBox(
                        "${ecsProvider.alphaCount}",
                        'str_tracking_due'.tr(),
                        isTablet),
                  ),
                ),
                Expanded(
                  child: buildStatBox("${ecsProvider.reRegCount}",
                      'lb_registration_rereg'.tr(), isTablet),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PregnantWomanCard extends ConsumerWidget {
  final String? stateCode, stateName, districtCode, distName, healthBlockCode, blockName, healthFacilityType, healthFacilityCode, phcName,
      healthSubFacilityCode, subPhcName, villageCode, villageName, name, talukaCode, talukaName, contactNo, ashaName, ashaId, ruralUrban,
      districtMddsCode, anmId, hprId, gender, healthSubFacilityMapped, totalVillageMapped;

  const PregnantWomanCard(this.stateCode, this.stateName, this.districtCode, this.distName, this.healthBlockCode, this.blockName, this.healthFacilityType, this.healthFacilityCode, this.phcName, this.healthSubFacilityCode, this.subPhcName, this.villageCode, this.villageName, this.name, this.talukaCode, this.talukaName, this.contactNo, this.ashaName, this.ashaId, this.ruralUrban, this.districtMddsCode, this.anmId, this.hprId, this.gender, this.healthSubFacilityMapped, this.totalVillageMapped, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ecsProvider = ref.watch(ecsProviderProvider);
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Container(
      margin: const EdgeInsets.all(5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 100 : 80,
                    vertical: 10,
                  ),
                  decoration: const BoxDecoration(
                    borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(8)),
                    color: AppColors.darkPurple,
                  ),
                  child: Text(
                    "pregnant_woman".tr(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isTablet ? 18 : 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              Container(
                width: isTablet ? 50 : 40,
                height: isTablet ? 50 : 43,
                decoration: const BoxDecoration(
                  color: AppColors.lightPurple,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(8),
                  ),
                ),
                child: const Icon(Icons.pregnant_woman_sharp, color: Colors.white, size: 25),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.lightPurple,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            padding: const EdgeInsets.all(6),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PwDueList(stateCode, stateName, districtCode, distName, healthBlockCode, blockName, healthFacilityType, healthFacilityCode, phcName,
                                healthSubFacilityCode, subPhcName, villageCode, villageName, name, talukaCode, talukaName, contactNo, ashaName, ashaId, ruralUrban,
                                districtMddsCode, anmId, hprId, gender, healthSubFacilityMapped, totalVillageMapped),
                          ),
                        ),
                        child: buildStatBox(
                            "${ecsProvider.pregCount}",
                            'str_reg_due'.tr(),
                            isTablet),
                      ),
                    ),
                    Expanded(
                      child: buildStatBox("${ecsProvider.ancCount}",
                          'str_anc_due'.tr(), isTablet),
                    ),
                    Expanded(
                      child: buildStatBox("${ecsProvider.deliveryCount}",
                          'delivery_outcomes'.tr(), isTablet),
                    ),
                    Expanded(
                      child: buildStatBox("${ecsProvider.motherPncCount}",
                          'mother_pnc_label'.tr(), isTablet),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: buildStatBox("${ecsProvider.infantDetailsCount}",
                          'infant_details'.tr(), isTablet),
                    ),
                    Expanded(
                      child: buildStatBox("${ecsProvider.infantPncCount}",
                          'str_infant_pnc'.tr(), isTablet),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ChildCard extends ConsumerWidget {
  const ChildCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ecsProvider = ref.watch(ecsProviderProvider);
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Container(
      margin: const EdgeInsets.all(5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 100 : 80,
                    vertical: 10,
                  ),
                  decoration: const BoxDecoration(
                    borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(8)),
                    color: AppColors.darkSky,
                  ),
                  child: Text(
                    "lb_adi_child".tr(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isTablet ? 18 : 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Container(
                width: isTablet ? 50 : 40,
                height: isTablet ? 50 : 43,
                decoration: const BoxDecoration(
                  color: AppColors.lightSky,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(8),
                  ),
                ),
                child: const Icon(Icons.child_care_rounded, color: Colors.white, size: 25),
              ),

            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.lightSky,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            padding: const EdgeInsets.all(2),
            child: Row(
              children: [
                Expanded(
                  child: buildStatBox("${ecsProvider.totalChildCount}",
                      'lb_registration_registered'.tr(), isTablet),
                ),
                Expanded(
                  child: buildStatBox("${ecsProvider.registrationsDueCount}",
                      'str_reg_due'.tr(), isTablet),
                ),
                Expanded(
                  child: buildStatBox("${ecsProvider.registrationsDueCount}",
                      'str_tracking_due'.tr(), isTablet),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HomeMenuScreen extends StatelessWidget {
  const HomeMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {"icon": Icons.dashboard, "label": "lb_dashboard_db".tr(), "color": Colors.blue},
      {"icon": Icons.book, "label": "lb_mnact_rchregister".tr(), "color": Colors.green},
      {"icon": Icons.edit_note, "label": "lb_mnact_dataentry".tr(), "color": Colors.orange},
      {"icon": Icons.search, "label": "search_label".tr(), "color": Colors.purple},
      {"icon": Icons.local_dining, "label": "poshan".tr(), "color": Colors.teal},
      {"icon": Icons.account_balance_wallet, "label": "ndhm_label".tr(), "color": Colors.red},
      {"icon": Icons.person, "label": "lb_hpr_id".tr(), "color": Colors.indigo},
      {"icon": Icons.feedback, "label": "lb_mnact_feedback".tr(), "color": Colors.cyan},
      {"icon": Icons.group, "label": "vhnd".tr(), "color": Colors.pink},
      {"icon": Icons.assignment, "label": "work_plan".tr(), "color": Colors.deepOrange},
      {"icon": Icons.people_alt, "label": "lb_com_counselling".tr(), "color": Colors.brown},
      {"icon": Icons.update, "label": "lb_ma_update".tr(), "color": Colors.blueGrey},
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth > 900
        ? 6
        : screenWidth > 600
        ? 4
        : 4;

    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: menuItems.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: screenWidth > 600 ? 1.1 : 0.9,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${menuItems[index]['label']} clicked")),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(screenWidth > 600 ? 10 : 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    menuItems[index]['icon'],
                    size: screenWidth > 600 ? 40 : 30,
                    color: menuItems[index]['color'],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    menuItems[index]['label'],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: screenWidth > 600 ? 14 : 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DataSyncCard extends StatelessWidget {
  const DataSyncCard({super.key});
  Widget _buildSyncStat(String value, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(value,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold)),
        Text(label,
            style: const TextStyle(color: Colors.black, fontSize: 10)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 0),
        child: ClipRRect(
          child: Stack(
            children: [
              Container(
                height: isTablet ? 60 : 50,
                width: double.infinity,
                color: const Color(0xFFBDBDBD),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const SizedBox(width: 170),
                    _buildSyncStat('0', 'Total Record'),
                    _buildSyncStat('0', 'Record Updated'),
                    _buildSyncStat('0', 'Pending'),
                  ],
                ),
              ),
              ClipPath(
                clipper: _DataSyncClipper(),
                child: Container(
                  height: isTablet ? 60 : 50,
                  width: isTablet ? 250 : 200,
                  color: const Color(0xFF43A047),
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 20),
                  child: const Text(
                    'Data SYNC Status',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DataSyncClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height);
    path.lineTo(size.width * 0.8, size.height);
    path.lineTo(size.width, 0);
    path.lineTo(0, 0);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

Widget buildStatBox(String value, String label, bool isTablet) {
  return Container(
    margin: const EdgeInsets.all(2),
    padding: EdgeInsets.all(isTablet ? 8 : 5),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: AppStyles.headingTextStyle.copyWith(
            fontSize: isTablet ? 18 : 14,
            fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        // Scrollable horizontal label
        SizedBox(
          height: isTablet ? 20 : 16,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              label,
              style: AppStyles.mediumTextStyle.copyWith(
                fontSize: isTablet ? 14 : 12,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

