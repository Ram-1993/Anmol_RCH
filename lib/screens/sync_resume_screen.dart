/*

import 'package:flutter/material.dart';

import '../utils/start_sync_process.dart';
import 'home_screen.dart';

class SyncResumeScreen extends StatefulWidget {
  final int startFrom;
  const SyncResumeScreen({super.key, required this.startFrom});

  @override
  State<SyncResumeScreen> createState() => _SyncResumeScreenState();
}

class _SyncResumeScreenState extends State<SyncResumeScreen> {
  bool isSyncing = true;

  @override
  void initState() {
    super.initState();
    _resume();
  }

  Future<void> _resume() async {
    await startSyncProcess(startFromStep: widget.startFrom);
    setState(() => isSyncing = false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: isSyncing
            ? CircularProgressIndicator()
            : Text("Sync complete!"),
      ),
    );
  }
}
*/
