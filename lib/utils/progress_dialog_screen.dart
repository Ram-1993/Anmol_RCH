import 'package:anmol/utils/progress_state.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';


class ProgressDialogScreen extends ConsumerWidget {
  const ProgressDialogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progressState = ref.watch(progressProvider);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Processing API ${progressState.completed}/${progressState.total}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text("Please wait...", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 20),

            // 🔥 Live Progress Bar
            LinearProgressIndicator(
              value: progressState.progress,
              minHeight: 8,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
            const SizedBox(height: 10),

            Text("${(progressState.progress * 100).toStringAsFixed(0)}%"),
          ],
        ),
      ),
    );
  }
}

// class ProgressDialogScreen extends StatelessWidget {
//   final String serviceCount;
//   final String text1;
//   final String text2;
//   final String timeText;
//   final double progress;
//
//   const ProgressDialogScreen({
//     super.key,
//     required this.serviceCount,
//     required this.text1,
//     required this.text2,
//     required this.timeText,
//     required this.progress,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         width: 400,
//         height: 250,
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Stack(
//           children: [
//             Positioned(
//               right: 0,
//               top: 0,
//               child: Text(
//                 serviceCount,
//                 style: const TextStyle(color: Colors.black, fontSize: 18),
//               ),
//             ),
//             Positioned(
//               top: 0,
//               left: 0,
//               child: Text(
//                 text1,
//                 style: const TextStyle(color: Colors.black, fontSize: 18),
//               ),
//             ),
//             Positioned(
//               top: 30,
//               left: 0,
//               child: Text(
//                 text2,
//                 style: const TextStyle(color: Colors.black, fontSize: 16),
//               ),
//             ),
//             Center(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: LinearProgressIndicator(
//                   value: progress, // value between 0 and 1
//                   minHeight: 8,
//                   backgroundColor: Colors.white24,
//                   color: Colors.greenAccent,
//                 ),
//               ),
//             ),
//             Positioned(
//               bottom: 0,
//               right: 0,
//               child: Text(
//                 timeText,
//                 style: const TextStyle(color: Colors.black, fontSize: 14),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class ApiProgressExample extends StatefulWidget {
//   const ApiProgressExample({super.key});
//
//   @override
//   State<ApiProgressExample> createState() => _ApiProgressExampleState();
// }
//
// class _ApiProgressExampleState extends State<ApiProgressExample> {
//   bool _isLoading = false;
//   int _currentStep = 0;
//   final int _totalSteps = 5;
//
//   Future<void> _startApiCalls() async {
//     setState(() {
//       _isLoading = true;
//       _currentStep = 0;
//     });
//
//     for (int i = 1; i <= _totalSteps; i++) {
//       // simulate API call
//       await Future.delayed(const Duration(seconds: 2));
//
//       setState(() {
//         _currentStep = i;
//       });
//     }
//
//     setState(() {
//       _isLoading = false;
//     });
//
//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("All API calls completed ✅")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Scaffold(
//           appBar: AppBar(title: const Text("Progress Dialog Example")),
//           body: Center(
//             child: ElevatedButton(
//               onPressed: _startApiCalls,
//               child: const Text("Start API Calls"),
//             ),
//           ),
//         ),
//         if (_isLoading)
//           Container(
//             color: Colors.black45, // block screen
//             child: ProgressDialogScreen(
//               serviceCount: "$_currentStep/$_totalSteps",
//               text1: "Syncing Data",
//               text2: "Please wait until all services are synced...",
//               timeText: "Step $_currentStep of $_totalSteps",
//               progress: _currentStep / _totalSteps,
//             ),
//           ),
//       ],
//     );
//   }
// }
//
