import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/ecs_provider.dart';
import '../utils/app_styles.dart';
import '../utils/custom_progress_dialog.dart';
import '../utils/profile_images.dart';

class MyDrawer extends ConsumerStatefulWidget {
  const MyDrawer({super.key});

  @override
  ConsumerState<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends ConsumerState<MyDrawer> {
  @override
  void initState() {
    super.initState();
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
                        (ecsProvider.anmDetails.isNotEmpty ? ecsProvider.anmDetails.first.name : null) ?? "N/A",
                        style: AppStyles.drawerTextStyle.copyWith(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        (ecsProvider.anmDetails.isNotEmpty ? ecsProvider.anmDetails.first.contactNo : null) ?? "N/A",
                        style: AppStyles.drawerTextStyle.copyWith(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        (ecsProvider.anmDetails.isNotEmpty ? ecsProvider.anmDetails.first.ANM_ID : null) ?? "N/A",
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
                _buildDrawerItem(Icons.holiday_village, "Village Profile",onTap: (){
                  //Navigator.pushNamed(context, 'Data Entry');
                }),
                _buildDrawerItem(Icons.file_copy_rounded, "Data Entry"),
                _buildDrawerItem(Icons.local_hospital, "RCH Register"),
                _buildDrawerItem(Icons.history, "Counselling"),
                _buildDrawerItem(Icons.medication, "Work Plan"),
                _buildDrawerItem(Icons.science, "VHND"),
                _buildDrawerItem(Icons.dashboard, "Dashboard"),
                _buildDrawerItem(Icons.language, "Choose Language",onTap: (){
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
  Widget _buildDrawerItem(IconData icon, String title,{VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title,  style: AppStyles.headingTextStyle),
      trailing: Icon(Icons.chevron_right),
      onTap: onTap, // ✅ Add this line
    );
  }
  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        // title: const Text("Confirm Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
             // SharedPreferences prefs=await SharedPreferences.getInstance();
             // await prefs.clear();
              Navigator.of(ctx).pop(); // Close dialog
              Navigator.of(context).pop(); // Close drawer
              // Navigate to login screen or clear session here
              Navigator.of(context).pushReplacementNamed('login'); // Example route
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
