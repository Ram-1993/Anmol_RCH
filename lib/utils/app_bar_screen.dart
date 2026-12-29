import 'dart:async';

import 'package:anmol/utils/app_utils.dart';
import 'package:anmol/utils/internet_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../provider/ecs_provider.dart';
import '../screens/dashboard.dart';
import '../utils/app_styles.dart';

class AppBarScreen extends ConsumerStatefulWidget implements PreferredSizeWidget {
  final String label;

  const AppBarScreen({super.key, required this.label});

  @override
  ConsumerState<AppBarScreen> createState() => _AppBarScreenState();

  @override
  Size get preferredSize => const Size.fromHeight(50);
}

class _AppBarScreenState extends ConsumerState<AppBarScreen> {

  bool isOnline = false;   // default
  String? appName, packageName, version, buildNumber;
  StreamSubscription? _internetSubscription;

  void packageInfo() async{
    /*PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appName = packageInfo.appName;
    packageName = packageInfo.packageName;
    version = packageInfo.version;
    buildNumber = packageInfo.buildNumber;
    // print('appName: $appName, packageName: $packageName, version: $version, buildNumber: $buildNumber');*/
    version = await AppUtils.getVersionName();
    if (!mounted) return; // prevents setState after dispose
    setState(() {});    // <-- needed to refresh UI
  }

  @override
  void initState() {
    super.initState();

    // Load package version
    packageInfo();

    // Listen real-time internet connectivity
    _internetSubscription = InternetService.internetStatusStream.listen((status) {
      if (!mounted) return;
      setState(() {
        isOnline = status;
      });
    });
  }

  @override
  void dispose() {
    _internetSubscription?.cancel();    // <-- VERY IMPORTANT
    super.dispose();
  }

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
            // const SizedBox(width: 1),
            Image.asset(
              'assets/images/ic_pregnant_woman.png',
              width: 30,
              height: 40,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 4),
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
                        ? "${ecsProvider.anmDetails.first.ANM_ID} | $version"
                        : "No ANM ID | $version",
                    style: AppStyles.drawerTextStyle.copyWith(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  /*Text(
                    ecsProvider.anmDetails.isNotEmpty &&
                        (ecsProvider.anmDetails.first.ashaId.isNotEmpty)
                        ? "${ecsProvider.anmDetails.first.ashaId} | v5.0.20"
                        : "No ANM ID | v5.0.20",
                    style: AppStyles.drawerTextStyle.copyWith(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),*/
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          child: IconButton(
            icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ),
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          child: IconButton(
            icon: Icon(
                Icons.circle_rounded,
                color: isOnline ? Colors.green : Colors.grey
            ),
            onPressed: () {},
          ),
        ),
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          child: IconButton(
            icon: const Icon(Icons.home, color: Colors.white),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Dashboard(),)
              );
            },
          ),
        ),
      ],
    );
  }
}
