import 'package:anmol/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../provider/ecs_provider.dart';
import '../utils/app_styles.dart';

class AppBarScreen extends ConsumerStatefulWidget implements PreferredSizeWidget {
  final String label;

  const AppBarScreen({super.key, required this.label});

  @override
  ConsumerState<AppBarScreen> createState() => _AppBarScreenState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _AppBarScreenState extends ConsumerState<AppBarScreen> {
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
              'assets/images/nurse.png',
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
                        (ecsProvider.anmDetails.first.ashaId.isNotEmpty)
                        ? "${ecsProvider.anmDetails.first.ashaId} | v5.0.20"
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
