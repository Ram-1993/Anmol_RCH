import 'package:anmol/screens/setpindialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/providers.dart';


class DownloadReportScreen extends ConsumerWidget {
  const DownloadReportScreen({super.key});

  Widget _divider({double thickness = 1}) {
    return Divider(
      height: thickness,
      thickness: thickness,
      color: Colors.black,
    );
  }

  Widget _rowItem({required String label, required String value}) {
    return Container(
      color: const Color(0xFFF5F5F5),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 17),
              ),
            ),
          ),
          _verticalDivider(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 17),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerItem(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportAsync = ref.watch(downloadReportProvider);
    final villageDetailsAsync = ref.watch(villageDetailsProvider);

    // COMMON LOADING
    if (reportAsync.isLoading || villageDetailsAsync.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // ERROR HANDLING
    if (reportAsync.errorMessage != null) {
      return Scaffold(
        body: Center(
          child: Text("Error: ${reportAsync.errorMessage}"),
        ),
      );
    }

    if (villageDetailsAsync.hasError) {
      return Scaffold(
        body: Center(child: Text("Error:2 ${villageDetailsAsync.error}")),
      );
    }

    // DATA READY
    final data = reportAsync.reports;

    final villageDetails = villageDetailsAsync.value ?? {};

    // VALUES FROM VILLAGE DETAILS
    final anmName = villageDetails["Name"]?.toString() ?? "";

    final subCenterCount = villageDetails["HealthSubFacilityMapped"] ?? 0;

    // TOTAL CALCULATION
    int totalEC = data.fold(0, (sum, v) => sum + v.activeEC);

    int totalPW = data.fold(0, (sum, v) => sum + v.activePW);

    int totalChild = data.fold(0, (sum, v) => sum + v.activeChild);

    // SAFE ANM ID / NAME
    final anmId = data.isNotEmpty ? data.first.villageName : "";

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------- HEADER ----------
            Container(
              width: double.infinity,
              color: Colors.black87,
              child: const Padding(
                padding: EdgeInsets.all(15),
                child: Center(
                  child: Text(
                    "Download Report",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            // ---------- BASIC DETAILS ----------
            _rowItem(label: "ANM ID", value: anmId),

            _divider(),

            _rowItem(label: "ANM Name", value: anmName),

            _divider(),

            _rowItem(label: "No of Village", value: "${data.length}"),

            _divider(),

            _rowItem(label: "No of Sub Center", value: "$subCenterCount"),

            _divider(),

            // ---------- TABLE HEADER ----------
            Container(
              color: const Color(0xFFF5F5F5),
              child: Row(
                children: [
                  _headerItem("Village"),
                  _verticalDivider(),
                  _headerItem("EC Active"),
                  _verticalDivider(),
                  _headerItem("PW Active"),
                  _verticalDivider(),
                  _headerItem("Child Active"),
                ],
              ),
            ),

            _divider(),

            // ---------- VILLAGE LIST ----------
            Column(
              children: data.map<Widget>((v) {
                return Container(
                  color: Colors.white,
                  child: Row(
                    children: [
                      Expanded(child: Center(child: Text(v.villageName))),
                      Expanded(child: Center(child: Text("${v.activeEC}"))),
                      Expanded(child: Center(child: Text("${v.activePW}"))),
                      Expanded(child: Center(child: Text("${v.activeChild}"))),
                    ],
                  ),
                );
              }).toList(),
            ),

            _divider(),

            // ---------- TOTAL ROW ----------
            Container(
              color: Colors.grey.shade300,
              child: Row(
                children: [
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Total",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Expanded(child: Center(child: Text("$totalEC"))),
                  Expanded(child: Center(child: Text("$totalPW"))),
                  Expanded(child: Center(child: Text("$totalChild"))),
                ],
              ),
            ),

            _footer(context),
          ],
        ),
      ),
    );
  }
}

Widget _verticalDivider() =>
    Container(width: 1, height: 40, color: Colors.black);

Widget _footer(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(10),
    child: Column(
      children: [
        const Text("Total Time: 00:00", style: TextStyle(fontSize: 20)),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context, rootNavigator: true).pushReplacement(
              MaterialPageRoute(builder: (_) => const SetPinDialog()),
            );
          },
          child: const Text("OK"),
        ),
      ],
    ),
  );
}
