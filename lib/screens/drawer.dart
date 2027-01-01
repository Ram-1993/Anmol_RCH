import 'dart:convert';

import 'package:anmol/screens/splash_screen.dart';
import 'package:anmol/utils/request_type.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../db_helper/app_database.dart';
import '../db_helper/database_instance.dart';
import '../models/logout_request_model.dart';
import '../models/request_pojo.dart';
import '../provider/ecs_provider.dart';

import '../repository/user_repository.dart';

import '../utils/aes_util.dart';
import '../utils/app_styles.dart';
import '../utils/app_utils.dart';
import '../utils/custom_progress_dialog.dart';
import '../utils/profile_images.dart';


class MyDrawer extends ConsumerStatefulWidget {
  const MyDrawer({super.key});

  @override
  ConsumerState<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends ConsumerState<MyDrawer> {

  late UserRepository userRepo;

  @override
  void initState() {
    super.initState();
    userRepo = ref.read(userRepositoryProvider);
  }

  @override
  Widget build(BuildContext context) {
    final ecsProvider = ref.watch(ecsProviderProvider);
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF007EA7), Color(0xFF003757)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                // SvgPicture.asset('assets/doctor.svg', height: 160, width: 160),
                // Profile Image
                ProfileImage(
                  imageFile: null,
                  imageBytes: null,
                  radius: 40,
                  placeholderSvgPath: 'assets/images/user.svg',
                ),

                const SizedBox(width: 20),

                // User details: Name, ANM ID, Mobile
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        (ecsProvider.anmDetails.isNotEmpty ? ecsProvider
                            .anmDetails.first.name : null) ?? "N/A",
                        style: AppStyles.drawerTextStyle.copyWith(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        (ecsProvider.anmDetails.isNotEmpty ? ecsProvider
                            .anmDetails.first.contactNo : null) ?? "N/A",
                        style: AppStyles.drawerTextStyle.copyWith(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        (ecsProvider.anmDetails.isNotEmpty ? ecsProvider
                            .anmDetails.first.ANM_ID : null) ?? "N/A",
                        style: AppStyles.drawerTextStyle.copyWith(
                          fontSize: 16,
                          color: Colors.white,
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

          // Drawer items
          Expanded(
            child: ListView(
              children: [
                _buildDrawerItem(Icons.home, "Home"),
                _buildDrawerItem(Icons.location_city, "Location"),
                _buildDrawerItem(
                    Icons.holiday_village, "Village Profile", onTap: () {
                  //Navigator.pushNamed(context, 'Data Entry');
                }),
                _buildDrawerItem(Icons.file_copy_rounded, "Data Entry"),
                _buildDrawerItem(Icons.local_hospital, "RCH Register"),
                _buildDrawerItem(Icons.history, "Counselling"),
                _buildDrawerItem(Icons.medication, "Work Plan"),
                _buildDrawerItem(Icons.science, "VHND"),
                _buildDrawerItem(Icons.dashboard, "Dashboard"),
                _buildDrawerItem(Icons.language, "Choose Language", onTap: () {
                  //Navigator.pop(context);
                  Navigator.pop(context); // Close drawer
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    CustomProgressDialog().showLanguageDialog(context, ref);
                  });
                  // Future.delayed(const Duration(milliseconds: 250), () {
                  //   CustomProgressDialog().showLanguageDialog(context); // ⚠️ still unsafe
                  // });
                }),
                _buildDrawerItem(Icons.search, "Advance Search"),
                _buildDrawerItem(Icons.feedback, "Feedback"),
                _buildDrawerItem(Icons.help, "Help"),
                _buildDrawerItem(Icons.add_alert, "Alert"),
                _buildDrawerItem(Icons.notification_add, "Notifications"),
                _buildDrawerItem(Icons.restore, "Restore"),
                _buildDrawerItem(Icons.backup, "Backup Data"),
                _buildDrawerItem(Icons.sync, "Sync Status"),
                _buildDrawerItem(Icons.abc_outlined, "About"),
                _buildDrawerItem(Icons.password, "Change PIN"),
                _buildDrawerItem(Icons.logout, "Logout", onTap: () {
                  _confirmLogout(context); // 🔒 Confirm logout here
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title, style: AppStyles.headingTextStyle),
      trailing: Icon(Icons.chevron_right),
      onTap: onTap, // ✅ Add this line
    );
  }


  Future<void> _confirmLogout(BuildContext context) async {
    showDialog(
      context: context,
      builder: (ctx) =>
          AlertDialog(
            content: const Text(
              "Are you sure you want to logout? All local data will be deleted.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.pop(ctx);
                  // 6. Clear local Drift database.
                  final db = DatabaseInstance.instance.db;
                  try {
                    // 1. Check pending records.
                    final pendingRaw = await db.getTotalPendingCount();

                    final pendingCount = int.tryParse(pendingRaw);

                    // Never allow logout if pending count cannot be checked.
                    if (pendingCount == null) {
                      throw Exception(
                        'Unable to verify pending records.',
                      );
                    }

                    debugPrint('Pending Records: $pendingCount');

                    // 2. Stop logout if pending records exist.
                    if (pendingCount > 0) {
                      if (!context.mounted) return;

                      final isOnline = await AppUtils.isNetworkAvailable();

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isOnline
                                ? 'Please complete manual sync or wait.'
                                : 'You have $pendingCount pending records.',
                          ),
                        ),
                      );
                      return;
                    }

                    // 3. Check internet.
                    final isOnline =
                    await AppUtils.isNetworkAvailable();

                    if (!context.mounted) return;

                    if (!isOnline) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Connect internet to logout.'),
                        ),
                      );
                      return;
                    }

                    final villageDetails = await db.getDistrictCodeAndHealthBlockCode();

                    final stateCode = villageDetails['StateCode'] ?? 0;
                    final districtCode = villageDetails['DistrictCode'] ?? 0;
                    final talukaCode = villageDetails['talukaCode'] ?? 0;

                    final healthBlockCode = villageDetails['HealthBlockCode'] ?? 0;
                    final healthFacilityCode = villageDetails['HealthFacilityCode'] ?? 0;
                    final healthSubFacilityCode =
                        villageDetails['HealthSubFacilityCode'] ?? 0;

                    final villageCode = villageDetails['VillageCode'] ?? 0;
                    final mobileNo = villageDetails['ContactNo'] ?? 0;

                    final healthFacilityType = villageDetails['HealthFacilityType'] ?? 0;
                    final typeId = villageDetails['TypeId'] ?? 0;

// Debug logs
                    debugPrint('State Code: $stateCode');
                    debugPrint('District Code: $districtCode');
                    debugPrint('Taluka Code: $talukaCode');
                    debugPrint('Health Block Code: $healthBlockCode');
                    debugPrint('Health Facility Code: $healthFacilityCode');
                    debugPrint('Health Sub Facility Code: $healthSubFacilityCode');
                    debugPrint('Village Code: $villageCode');
                    debugPrint('Mobile No: $mobileNo');
                    debugPrint('Health Facility Type: $healthFacilityType');
                    debugPrint('Type ID: $typeId');

                    // Device information
                    final imeiCode = await AppUtils.getImeiNumberSim1();

                    final macAddress = await AppUtils.getMacAddress();

                    final ipAddress = await AppUtils.getIPAddress(useIPv4: true);

                    final appVersion = await AppUtils.getVersionName();

                    // Secure preferences
                    // final healthProviderId = await _storage.read(key: 'SUBID1') ?? '';
                    //
                    // final healthProviderType = await _storage.read(key: 'TYPE_ID') ?? '';
                    //
                    final lastLogin = await _storage.read(key: 'LastLogin') ?? '';
                    //
                    // if (healthProviderId.isEmpty || healthProviderType.isEmpty) {
                    //   throw Exception('ANM login information not found.');
                    // }

                    // Convert dd-MM-yyyy HH:mm:ss to yyyy-MM-dd HH:mm:ss
                    String loginDate = '';

                    if (lastLogin.isNotEmpty) {
                      final parts = lastLogin.split(' ');

                      if (parts.length == 2) {
                        final dateParts = parts[0].split('-');

                        if (dateParts.length == 3) {
                          loginDate = '${dateParts[2]}-${dateParts[1]}-${dateParts[0]} ${parts[1]}';
                        }
                      }
                    }

                    final now = DateTime.now();

                    final logoutDate = '${now.year.toString().padLeft(4, '0')}-'
                        '${now.month.toString().padLeft(2, '0')}-'
                        '${now.day.toString().padLeft(2, '0')} '
                        '${now.hour.toString().padLeft(2, '0')}:'
                        '${now.minute.toString().padLeft(2, '0')}:'
                        '${now.second.toString().padLeft(2, '0')}';

                    final logoutRequestModel = LogoutRequestModel(
                      healthproviderid: '',
                      healthprovidertype: '',
                      mobileNo: mobileNo.toString(),
                      stateCode: stateCode.toString(),
                      districtCode: districtCode.toString(),
                      talukaCode: talukaCode.toString(),
                      healthBlockCode: healthBlockCode.toString(),
                      healthFacilityCode: healthFacilityCode.toString(),
                      healthSubFacilityCode: healthSubFacilityCode.toString(),
                      villageCode: villageCode.toString(),
                      imeiCode: imeiCode,
                      macAddress: macAddress,
                      ipAddress: ipAddress,
                      appVersion: appVersion,
                      loginDate: loginDate,
                      logoutDate: logoutDate,
                      apkVersionUpdateDate: '1900-01-01 12:01:01',
                    );

                    if (kDebugMode) {
                      print('Logout:: $logoutRequestModel');
                    }
                    final int timeMillis = DateTime.now().millisecondsSinceEpoch;

                    final requestPojo = RequestPojo(
                      keel: AESUtil.generateInput(
                        timeMillis.toString(),
                        jsonEncode(
                          logoutRequestModel.toJson(),
                        ),
                      ),
                      deel: AESUtil.getDeelHashKey(timeMillis.toString()),
                    );

                    final response = await userRepo.performServerLogout(
                      requestPojo,
                      RequestType.SetHealthProviderLogin,
                    );

                    if (response == null) {
                      throw Exception('Server logout failed.');
                    }

                    // 5. Close drawer.
                    if (!context.mounted) return;
                    Navigator.pop(context);

                    await clearAllLocalDatabaseData(db);

                    // 7. Clear secure preferences once.
                    await clearAllSecurePreferences();

                    // 8. Navigate to SplashScreen.
                    if (!context.mounted) return;

                    Navigator.of(context, rootNavigator: true)
                        .pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (_) => const SplashScreen(),
                      ),
                          (route) => false,
                    );
                  } catch (e, stackTrace) {
                    debugPrint('Logout error: $e');
                    debugPrintStack(stackTrace: stackTrace);

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Logout failed: $e'),
                        ),
                      );
                    }
                  }
                },
                child: const Text(
                  "Logout",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );
  }


  Future<void> clearAllLocalDatabaseData(AppDatabase db) async {
    await db.transaction(() async {
      for (final table in db.allTables) {
        await db.delete(table).go();
      }
    });
  }

  static const FlutterSecureStorage _storage =
  FlutterSecureStorage();

  static Future<void> clearAllSecurePreferences() async {
    await _storage.deleteAll();
  }
}
