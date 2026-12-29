import 'dart:convert';

import 'package:anmol/db_helper/app_database.dart';
import 'package:anmol/screens/sub_header_year_screen.dart';
import 'package:anmol/utils/app_utils.dart';
import 'package:anmol/utils/date_utils.dart';
import 'package:anmol/utils/sync_data_entry.dart';
import 'package:drift/drift.dart' show Value, QueryRow;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';

import '../db_helper/database_instance.dart';
import '../handler/my_handler.dart';
import '../models/pw_row_model.dart';
import '../models/request_pojo.dart';
import '../models/setnew_eligible_couple_reqpojo.dart';
import '../provider/ecs_provider.dart';
import '../utils/aes_util.dart';
import '../utils/age_calculator.dart';
import '../utils/app_logger.dart';
import '../utils/app_styles.dart';
import '../utils/custom_date_text_field.dart';

import '../utils/value_converter.dart';
import '../utils/counter_box.dart';
import '../utils/custom_dropdown.dart';
import '../utils/custom_radio_group.dart';
import '../utils/bank_name_field.dart';
import '../utils/children_born_widget.dart';
import '../utils/custom_text_field.dart';
import '../utils/app_bar_screen.dart';

class PwRegistration extends ConsumerStatefulWidget {
  final PwRowModel pwRowModel;
  const PwRegistration({super.key, required this.pwRowModel});

  @override
  ConsumerState<PwRegistration> createState() => _EcRegistrationState();
}

class _EcRegistrationState extends ConsumerState<PwRegistration> {
  // Controllers
  final lastVisitDateCtr = TextEditingController();
  final dateOfRegCtr = TextEditingController();
  final financialYearCtr = TextEditingController();
  final rchCtr = TextEditingController();
  final sNoCtr = TextEditingController();
  final nameOfWomanCtr = TextEditingController();
  final dateOfBirthCtr = TextEditingController();
  final currentAgeCtr = TextEditingController();
  final ageAtMarriageCtr = TextEditingController();
  final hNameCtr = TextEditingController();
  final hCurrentAgeCtr = TextEditingController();
  final hAgeAtMarriageCtr = TextEditingController();
  final addressCtr = TextEditingController();
  final mobileCtr = TextEditingController();
  final religionCtr = TextEditingController();
  final casteCtr = TextEditingController();
  final infertilityReferCtr = TextEditingController();
  final locationCtr = TextEditingController();

  // Bank controllers
  final bankNameCtr = TextEditingController();
  final branchNameCtr = TextEditingController();
  final accountNoCtr = TextEditingController();
  final ifscCodeCtr = TextEditingController();
  int maleChildren = 0;
  int femaleChildren = 0;
  int maleCount = 0;
  int femaleCount = 0;
  int ageYearsCount = 0;
  int ageMonthsCount = 0;
  bool isNameChecked = false;

  // Initial Selected Value

  String? selectedWhoseMobile;
  String? selectedReligion;
  String? selectedCaste;
  String? selectedPVTG;
  String? selectedEconomicStatus;
  String? selectedEcInfertile;
  String? selectedReferralFacility;
  String? selectedGender;
  int? stateCode;
  int? districtCode;
  int? blockCode;
  int? healthFacilityCode;
  int? healthFacilityType;
  int? healthSubFacilityCode;

  String? talukaCode;
  String? villageName;
  String? facilityName;
  List<Map<String, String>> villageListWithCode = [];
  String? appVersion;
  String? subCenterID = '';
  String? villageID = '';
  String? yearID = '';
  final List<String> whoseMobileList = [
    "Woman",
    "Husband",
    "Neighbour",
    "Relative",
    "Others",
  ];
  final List<String> religionList = [
    "Hindu",
    "Muslim",
    "Sikh",
    "Relative",
    "Others",
  ];
  final List<String> referralFacilityList = [
    "FRU",
    "District Hospital",
    "Others",
  ];

  Map<String, dynamic> _bankDetails = {};
  final _formKey = GlobalKey<FormState>();
  String villageCode = '';
  String ashaID = '';
  bool _showPartA = true; // ✅ toggle UI sections
  late PwRowModel pwRowModel;
  @override
  void initState() {
    super.initState();
    _initListeners();
    _loadData();
    pwRowModel=widget.pwRowModel;
  }
  // Callback from child widget
  void _onVillageSelected(String? subCenterId, String? villageCode, String? year, List<QueryRow> dueList) {
    setState(() {
      subCenterID = subCenterId;
      villageID = villageCode;
      yearID = year;
    });

    debugPrint("✅ Selected → SubCenter: $subCenterID | Village: $villageID | Year: $yearID",);
    debugPrint('pwDueList length: ${{dueList.length}}');
  }

  void _initListeners() {
    dateOfBirthCtr.addListener(() {
      if (dateOfBirthCtr.text.isNotEmpty) {
        final age = AgeCalculator.calculateAge(dateOfBirthCtr.text);
        currentAgeCtr.text = age.toString();
      } else {
        currentAgeCtr.clear();
      }
    });

    dateOfRegCtr.addListener(() {
      if (dateOfRegCtr.text.isNotEmpty) {
        try {
          final regDate = DateFormat('dd-MMM-yyyy').parse(dateOfRegCtr.text);
          financialYearCtr.text = AgeCalculator.getFinancialYear(regDate);
        } catch (_) {
          financialYearCtr.clear();
        }
      } else {
        financialYearCtr.clear();
      }
      setState(() {});
    });
  }

  void _loadData() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final ecsProvider = ref.read(ecsProviderProvider);
      await ecsProvider.loadCounts();
      final villages = ecsProvider.villagesList.map<Map<String, String>>((v) {
        return {
          "villageName": v['villageName']?.toString() ?? '',
          "villageCode": v['villageCode']?.toString() ?? '',
          "subCenterCode": v['subCenterCode']?.toString() ?? '',
          "subCenterName": v['subCenterName']?.toString() ?? '',
        };
      }).toList();

      if (mounted) {

        setState(() => villageListWithCode = villages);

        if (kDebugMode) {
          print('villages: $villages villageListWithCode: $villageListWithCode');
        }
        print("getResult:: ${pwRowModel.name}");
        _prefillForm(pwRowModel);
      }
    });
  }

  void callback(String subCenterId, String villageCode, String ashaId) {
    setState(() {
      subCenterID = subCenterId;
      this.villageCode = villageCode; // ✅ Now assigns correctly
      ashaID = ashaId;
      AppLogger.d("getVillageCode:: $villageCode");
    });
    _loadVillageUserDetails(); // ← NOW fetch after selection
  }

  Future<void> _loadVillageUserDetails() async {
    AppLogger.d("getVillageCode1:: $villageCode");
    AppLogger.d("getVillageCode2:: $subCenterID");

    final ecsProvider = ref.read(ecsProviderProvider);
    await ecsProvider.fetchVillageDetails(subCenterID!, villageCode);
    final villageData = ecsProvider.villageDetailsList.isNotEmpty
        ? ecsProvider.villageDetailsList.first
        : null;

    setState(() {
      stateCode = int.tryParse(villageData?['stateCode']?.toString() ?? '');
      districtCode = int.tryParse(
        villageData?['districtCode']?.toString() ?? '',
      );
      blockCode = int.tryParse(villageData?['blockCode']?.toString() ?? '');
      healthFacilityCode = int.tryParse(
        villageData?['healthFacilityCode']?.toString() ?? '',
      );
      healthFacilityType = int.tryParse(
        villageData?['healthFacilityType']?.toString() ?? '',
      );
      talukaCode = villageData?['talukaCode']?.toString();
      villageName = villageData?['villageName'];
      facilityName = villageData?['facilityName'];
      // healthFacilityCode = villageData?['healthFacilityCode'];
      // healthFacilityType = villageData?['healthFacilityType'];
    });
    if (kDebugMode) {
      print("stateCode = $stateCode");
      print("districtCode = $districtCode");
      print("talukaCode = $talukaCode");
      print("blockCode = $blockCode");
      print("villageName = $villageName");
      print("facilityName = $facilityName");
      print("healthFacilityCode = $healthFacilityCode");
      print("healthFacilityType = $healthFacilityType");
    }

    appVersion = (await AppUtils.getVersionName()).replaceAll('.', '');
  }
  void _prefillForm(PwRowModel m) {
    lastVisitDateCtr.text =DateUtilsHelper.apiToDisplay(m.survey_date);
    dateOfRegCtr.text = DateUtilsHelper.apiToDisplay(m.survey_date);
    financialYearCtr.text = m.financial_year;
    rchCtr.text = m.rch_id.toString();
    sNoCtr.text = m.rchSrNo.toString();
    nameOfWomanCtr.text = m.name;
    dateOfBirthCtr.text = DateUtilsHelper.apiToDisplay(m.wife_DOB);
    currentAgeCtr.text = m.age.toString();
    ageAtMarriageCtr.text = m.hage.toString();
    hNameCtr.text = m.hname;
    hCurrentAgeCtr.text = m.hage;
    hAgeAtMarriageCtr.text = m.hage;
    addressCtr.text = m.address;
    mobileCtr.text = m.mobile;
  }

  @override
  Widget build(BuildContext context) {
    final ecsProvider = ref.read(ecsProviderProvider);
    final db = DatabaseInstance.instance.db;

    final title = 'preg_woman_register_label'.tr();

    final parsedId = ecsProvider.totalEC + 1;
    final ecNoString =
        "$appVersion${ecsProvider.anmDetails.first.stateCode}${ecsProvider.anmDetails.first.ashaId}$parsedId";
    final parsedEcNo = int.tryParse(ecNoString) ?? 0;

    return Scaffold(
      appBar: AppBarScreen(label: title),
      body: villageListWithCode.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: _showPartA
            ? _buildPartA(context)
            : _buildPartB(context, db, parsedId, parsedEcNo),
      ),
    );
  }

  /// ✅ Part A UI
  Widget _buildPartA(BuildContext context) {
    return SingleChildScrollView(
      key: const ValueKey("partA"),
      padding: const EdgeInsets.all(12),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SubHeaderYearScreen(
              subCenter: 'Sub Center',
              village: 'Village',
              years: 'Reg. Year',
              mode: 3,
              // villageListWithCode: villageListWithCode,
              callbackFunction: _onVillageSelected,
            ),
            const RegistrationRow(),
            const SizedBox(height: 10),
            CustomTextField(
              label: "last_visit_date".tr(),
              controller: lastVisitDateCtr,
            ),
            CustomDateTextField(
              label: "reg_date".tr(),
              controller: dateOfRegCtr,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: "lb_alc_fin_year".tr(),
              controller: financialYearCtr,
              readOnly: true,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: "lb_alp_rchid".tr(),
              controller: rchCtr,
              readOnly: true,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: "lb_alp_snopwrchreg".tr(),
              controller: sNoCtr,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: "lb_ecreg_name".tr(),
              controller: nameOfWomanCtr,
            ),
            const SizedBox(height: 10),
            CustomDateTextField(
              label: "lb_imnciv_dob".tr(),
              controller: dateOfBirthCtr,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: "age".tr(),
              controller: currentAgeCtr,
              readOnly: true,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: "lb_rchecdtl_aam".tr(),
              controller: ageAtMarriageCtr,
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BankDetailsForm(
                  bankNameCtr: bankNameCtr,
                  branchNameCtr: branchNameCtr,
                  accountNoCtr: accountNoCtr,
                  ifscCodeCtr: ifscCodeCtr,
                  onBankSelectionChanged: (data) {
                    setState(() => _bankDetails = data);
                  },
                ),
                //const SizedBox(height: 20),
              ],
            ),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  if (ashaID.isEmpty || ashaID == "Select ASHA") {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please select ASHA")),
                    );
                    return;
                  }
                  final hasBankAccount = _bankDetails['hasBankAccount'];
                  if (hasBankAccount == null || hasBankAccount.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Please select whether you have a bank account (Yes or No)",
                        ),
                      ),
                    );
                    return;
                  }
                  if (hasBankAccount == "yes") {
                    if ((_bankDetails['bankName']?.isEmpty ?? true) ||
                        (_bankDetails['branchName']?.isEmpty ?? true) ||
                        (_bankDetails['accountNo']?.isEmpty ?? true) ||
                        (_bankDetails['ifscCode']?.isEmpty ?? true)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please fill all bank details"),
                        ),
                      );
                      return;
                    }
                  }
                  setState(() => _showPartA = false);
                },
                child: const Text("Continue → Part B"),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// ✅ Part B UI
  Widget _buildPartB(
      BuildContext context,
      AppDatabase db,
      int parsedId,
      int parsedEcNo,
      ) {
    return SingleChildScrollView(
      key: const ValueKey("partB"),
      padding: const EdgeInsets.all(12),
      child: StatefulBuilder(
        builder: (context, setState) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// --- SINGLE NAME WITH RIGHT-SIDE CHECKBOX ---
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "Husband Details",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),

                    /// Checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: isNameChecked,
                          onChanged: (bool? value) {
                            setState(() => isNameChecked = value ?? false);
                            if (kDebugMode) {
                              print("getData:: $isNameChecked");
                            }
                          },
                        ),

                        if (isNameChecked)
                          const Text(
                            "NA",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),

              // Hide these fields when checkbox is checked
              if (!isNameChecked) ...[
                CustomTextField(label: "hname".tr(), controller: hNameCtr),
                const SizedBox(height: 10),

                CustomTextField(
                  label: "lb_rchecdtl_curage".tr(),
                  controller: hCurrentAgeCtr,
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  label: "mage".tr(),
                  controller: hAgeAtMarriageCtr,
                ),
                const SizedBox(height: 10),

                /// --- BANK DETAILS FORM ---
                BankDetailsForm(
                  bankNameCtr: bankNameCtr,
                  branchNameCtr: branchNameCtr,
                  accountNoCtr: accountNoCtr,
                  ifscCodeCtr: ifscCodeCtr,
                  onBankSelectionChanged: (data) {
                    setState(() => _bankDetails = data);
                  },
                ),
                const SizedBox(height: 10),
              ],

              CustomTextField(
                label: "lb_rchecdtl_address".tr(),
                controller: addressCtr,
              ),
              const SizedBox(height: 10),
              CustomDropdown<String>(
                hintText: "whose_mobile".tr(),
                items: whoseMobileList,
                selectedValue: selectedWhoseMobile,
                itemLabel: (value) => value,
                onChanged: (val) {
                  setState(() {
                    selectedWhoseMobile = val;
                  });
                },
              ),
              const SizedBox(height: 10),
              CustomTextField(label: "mobile".tr(), controller: mobileCtr),
              const SizedBox(height: 10),
              CustomDropdown<String>(
                hintText: "lb_rchcd_rchidnc_religion".tr(),
                items: religionList,
                selectedValue: selectedReligion,
                itemLabel: (value) => value,
                onChanged: (val) {
                  setState(() {
                    selectedReligion = val;
                  });
                },
              ),
              const SizedBox(height: 10),
              CustomRadioGroup(
                label: "Caste",
                options: ["SC", "ST", "Other"],
                selectedValue: selectedCaste,
                showOtherField: true,
                onChanged: (val) {
                  setState(() {
                    selectedCaste = val;
                    if (kDebugMode) {
                      print("getCaste $selectedCaste");
                    }
                  });
                },
              ),
              const SizedBox(height: 10),
              // ✅ Show PVTG only when caste = ST
              if (selectedCaste == "ST") ...[
                CustomRadioGroup(
                  label: "PVTG Tagging",
                  options: ["Yes", "No"],
                  selectedValue: selectedPVTG,
                  onChanged: (val) {
                    setState(() {
                      selectedPVTG = val;
                    });
                  },
                ),
                const SizedBox(height: 10),
              ],

              const SizedBox(height: 10),
              CustomRadioGroup(
                label: "Economic Status",
                options: ["APL", "BPL", "Don't Know"],
                selectedValue: selectedEconomicStatus,
                showOtherField: true,
                onChanged: (val) {
                  setState(() {
                    selectedEconomicStatus = val;
                    print("getEconomic $selectedEconomicStatus");
                  });
                },
              ),
              const SizedBox(height: 10),

              ChildrenBornWidget(
                title: "Total No. of Children Born",
                maleValue: maleChildren,
                femaleValue: femaleChildren,
                onMaleChanged: (value) {
                  setState(() => maleChildren = value);
                },
                onFemaleChanged: (value) {
                  setState(() => femaleChildren = value);
                },
              ),

              const SizedBox(height: 10),

              // ------------------------
              // No. of Live Children
              // ------------------------

              // Show the heading only if any live children exist
              if (maleChildren > 0 || femaleChildren > 0) ...[
                const SizedBox(height: 10),
                const Text(
                  "No. of Live Children",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],

              // Show Male Counter
              if (maleChildren > 0) ...[
                const SizedBox(height: 10),
                CounterBox(
                  label: "Male",
                  value: maleCount,
                  onIncrement: () {
                    setState(() => maleCount < 15 ? maleCount++ : null);
                  },
                  onDecrement: () {
                    setState(() => maleCount > 0 ? maleCount-- : null);
                  },
                ),
              ],

              // Show Female Counter
              if (femaleChildren > 0) ...[
                const SizedBox(height: 10),
                CounterBox(
                  label: "Female",
                  value: femaleCount,
                  onIncrement: () {
                    setState(() => femaleCount < 15 ? femaleCount++ : null);
                  },
                  onDecrement: () {
                    setState(() => femaleCount > 0 ? femaleCount-- : null);
                  },
                ),
              ],

              // ------------------------
              // Details of Live Youngest Child
              // ------------------------
              if (maleChildren > 0 || femaleChildren > 0) ...[
                const SizedBox(height: 15),
                const Text(
                  "Details of Live Youngest Child",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                /// Age in Years
                CounterBox(
                  label: "Age (Years)",
                  value: ageYearsCount,
                  onIncrement: () {
                    setState(() => ageYearsCount < 30 ? ageYearsCount++ : null);
                  },
                  onDecrement: () {
                    setState(() => ageYearsCount > 0 ? ageYearsCount-- : null);
                  },
                ),

                const SizedBox(height: 10),

                /// Age in Months
                CounterBox(
                  label: "Age (Months)",
                  value: ageMonthsCount,
                  onIncrement: () {
                    setState(
                          () => ageMonthsCount < 11 ? ageMonthsCount++ : null,
                    );
                  },
                  onDecrement: () {
                    setState(
                          () => ageMonthsCount > 0 ? ageMonthsCount-- : null,
                    );
                  },
                ),

                const SizedBox(height: 10),

                /// Gender Selection (Combined)
                CustomRadioGroup(
                  label: "Gender",
                  options: _buildGenderOptions(),
                  selectedValue: selectedGender,
                  onChanged: (val) {
                    setState(() {
                      selectedGender = val;
                    });
                  },
                ),
              ],
              const SizedBox(height: 10),
              CustomRadioGroup(
                label: "Is the EC Infertile",
                options: ["Yes", "No"],
                selectedValue: selectedEcInfertile,
                showOtherField: true,
                onChanged: (val) {
                  setState(() {
                    selectedEcInfertile = val;
                    if (kDebugMode) {
                      print("getEC $selectedEcInfertile");
                    }
                    // ✅ Reset text fields when NO selected
                    if (selectedEcInfertile == "No") {
                      // Reset inner fields when dropdown changes
                      infertilityReferCtr.clear();
                      locationCtr.clear();
                      selectedReferralFacility = null;
                    }
                  });
                },
              ),

              if (selectedEcInfertile == "Yes") ...[
                const SizedBox(height: 10),
                CustomDropdown<String>(
                  hintText: "Name of Referral Facility",
                  items: referralFacilityList,
                  selectedValue: selectedReferralFacility,
                  itemLabel: (value) => value,
                  onChanged: (val) {
                    setState(() {
                      selectedReferralFacility = val;
                    });
                  },
                ),
                const SizedBox(height: 10),
                // Optional: show text field when “Other” selected
                if (selectedReferralFacility == "FRU") ...[
                  CustomTextField(
                    label: "Infertility Refer".tr(),
                    controller: infertilityReferCtr,
                  ),
                ],
                if (selectedReferralFacility == "District Hospital") ...[
                  CustomTextField(
                    label: "dplanned_other".tr(),
                    controller: locationCtr,
                  ),
                ],
                if (selectedReferralFacility == "Others") ...[
                  CustomTextField(
                    label: "Infertility Refer".tr(),
                    controller: infertilityReferCtr,
                  ),
                ],
              ],

              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(
                    onPressed: () => setState(() => _showPartA = true),
                    child: const Text("← Back"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if (_bankDetails['hasBankAccount'] == "yes") {
                        if ((_bankDetails['bankName']?.isEmpty ?? true) ||
                            (_bankDetails['branchName']?.isEmpty ?? true) ||
                            (_bankDetails['accountNo']?.isEmpty ?? true) ||
                            (_bankDetails['ifscCode']?.isEmpty ?? true)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please fill all bank details"),
                            ),
                          );
                          return;
                        }
                      }
                      final ecs = EcsCompanion.insert(
                        id: Value(parsedId),
                        ecNo: Value(parsedEcNo),
                        distt: Value(
                          ValueConverter.toStringValue(districtCode),
                        ),
                        block: Value(ValueConverter.toStringValue(blockCode)),
                        phc: Value(facilityName),
                        subcenter: Value(subCenterID),
                        village: Value(villageCode),
                        surveyDate: Value(
                          DateUtilsHelper.displayToApi(dateOfRegCtr.text),
                        ),
                        name: Value(nameOfWomanCtr.text),
                        age: Value(int.tryParse(currentAgeCtr.text)),
                        hname: Value(hNameCtr.text),
                        hage: Value(
                          int.tryParse(hCurrentAgeCtr.text.trim()) ?? 0,
                        ),
                        address: Value(addressCtr.text),
                        mobile: Value(mobileCtr.text),
                        caste: Value(casteCtr.text),
                        religion: Value(religionCtr.text),
                        marriageYear: Value(
                          int.tryParse(ageAtMarriageCtr.text),
                        ),
                        bpl: Value(selectedEconomicStatus == "BPL" ? "1" : "0"),
                        aliveSon: Value(maleChildren),
                        aliveDaughter: Value(femaleChildren),
                        ychildYear: Value(ageYearsCount),
                        ychildMonth: Value(ageMonthsCount),
                        ashaId: Value(int.tryParse(ashaID)),
                        visitNo: Value(0),
                        caseNo: Value(1),
                        rchSrNo: Value(int.tryParse(rchCtr.text) ?? 0),
                        bankCode: Value(_bankDetails['bankName']),
                        branchName: Value(_bankDetails['branchName']),
                        accNo: Value(_bankDetails['accountNo']),
                        ifscCode: Value(_bankDetails['ifscCode']),
                        whoseMobile: Value(selectedWhoseMobile),
                        hbankName: Value(_bankDetails['hbank_name']),
                        hbankAcc: Value(int.tryParse(_bankDetails['accountNo']?.toString() ?? "",) ?? 0,),
                        hbankBranch: Value(_bankDetails['hbank_branch']),
                        financialYear: Value(financialYearCtr.text),
                        childrenBornMale: Value(maleCount),
                        childrenBornFemale: Value(femaleCount),
                        ageAtMarriage: Value(
                          int.tryParse(hAgeAtMarriageCtr.text) ?? 0,
                        ),
                        healthSubFacilityCode: Value(subCenterID),
                        wifeDob: Value(
                          DateUtilsHelper.displayToApi(dateOfBirthCtr.text),
                        ),
                        pvtgTagging: Value(selectedPVTG),
                      );
                      await db.insertEcs(ecs);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Inserted successfully")),
                      );

                      // call api to send data over server
                      final int timeMillis =
                          DateTime.now().millisecondsSinceEpoch;

                      final getNewEligibleCoupleReqPojo =
                      SetNewEligibleCoupleReqPojo(
                        stateCode: ValueConverter.toInt(stateCode),
                        districtCode: ValueConverter.toInt(districtCode),
                        ruralUrban: '',
                        healthBlockCode: blockCode ?? 0,
                        talukaCode: talukaCode.toString(),
                        healthFacilityType: healthFacilityType ?? 0,
                        healthFacilityCode: healthFacilityCode ?? 0,
                        healthSubFacilityCode: healthSubFacilityCode ?? 0,
                        villageCode: int.tryParse(villageCode) ?? 0,
                        financialYr: financialYearCtr.text,
                        financialYear:
                        int.tryParse(financialYearCtr.text) ?? 0,
                        registerSrno: int.tryParse(sNoCtr.text) ?? 0,
                        registrationDate: dateOfRegCtr.text,
                        registrationNo: parsedEcNo.toString(),
                        caseNo: int.tryParse(casteCtr.text) ?? 0,
                        wifeName: nameOfWomanCtr.text,
                        husbandName: hNameCtr.text,
                        whoseMobile: selectedWhoseMobile.toString(),
                        landlineNo: '',
                        mobileNo: mobileCtr.text,
                        wifeCurrentAge:
                        int.tryParse(currentAgeCtr.text) ?? 0,
                        wifeMarryAge:
                        int.tryParse(ageAtMarriageCtr.text) ?? 0,
                        husbandCurrentAge:
                        int.tryParse(hCurrentAgeCtr.text) ?? 0,
                        husbandMarryAge:
                        int.tryParse(hAgeAtMarriageCtr.text) ?? 0,
                        aadharNo: '',
                        address: addressCtr.text,
                        religionCode: religionCtr.text,
                        caste: casteCtr.text,
                        identityType: 0,
                        identityNumber: '',
                        maleChildBorn: maleChildren,
                        femaleChildBorn: femaleChildren,
                        maleChildLive: maleCount,
                        femaleChildLive: femaleCount,
                        youngChildGender: selectedGender.toString(),
                        youngChildAgeMonth: ageMonthsCount,
                        youngChildAgeYear: ageYearsCount,
                        infertilityStatus: '',
                        infertilityOption: 0,
                        infertilityRefer: '',
                        infertilityReferDh: 0,
                        anmId: 0,
                        ashaId: int.tryParse(ashaID) ?? 0,
                        ipAddress: '',
                        createdBy: 0,
                        bplApl: '',
                        husbandAadhaarNo: '',
                        pwAadhaarLinked: 0,
                        pwBankId: _bankDetails['bankName'],
                        pwAccNo: _bankDetails['accountNo'],
                        pwIfscCode: _bankDetails['ifscCode'],
                        pwBranchName: _bankDetails['branchName'],
                        husbandAadhaarLinked: 0,
                        husbandBankId: _bankDetails['hbank_name'],
                        husbandAccNo: _bankDetails['haccount_no']
                            .toString(),
                        husbandIfscCode: _bankDetails['hifsc_code']
                            .toString(),
                        husbandBranchName: _bankDetails['hbank_branch']
                            .toString(),
                        mobileId: 0,
                        eid: parsedId,
                        eidt: '',
                        husbandEid: 0,
                        husbandEidt: '',
                        mode: 0,
                        wifeDob: dateOfBirthCtr.text,
                        pvtg: selectedPVTG.toString(),
                      );

                      final String jsonPayload = jsonEncode(
                        getNewEligibleCoupleReqPojo.toJson(),
                      );
                      final String keel = AESUtil.generateInput(
                        timeMillis.toString(),
                        jsonPayload,
                      );
                      final String deel = AESUtil.getDeelHashKey(
                        timeMillis.toString(),
                      );
                      final requestPojo = RequestPojo(keel: keel, deel: deel);

                      final response = SyncDataEntry(
                        context: context,
                        syncHandlerInterface: MyHandler(),
                        endPoint: '${dotenv.env['EC_REGISTRATION']}',
                        token: await AppUtils.getBearerToken(),
                        param2: stateCode.toString(),
                        requestPojo: requestPojo.toJson(),
                      ).requestData();

                      AppLogger.d(tag: 'getECSResult', response.toString());

                      Navigator.pop(context);
                    },
                    child: const Text("Submit"),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  List<String> _buildGenderOptions() {
    List<String> options = [];

    if (maleChildren > 0) options.add("Male");
    if (femaleChildren > 0) options.add("Female");

    return options;
  }
}

class RegistrationRow extends StatelessWidget {
  const RegistrationRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "lb_ecreg_regthru".tr(),
                  style: AppStyles.mediumTextStyle.copyWith(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      margin: const EdgeInsets.only(right: 5),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFbb3a1d),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "link_from_healthId".tr(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 40,
                      margin: const EdgeInsets.only(right: 5),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF007f99),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "create_from_healthId".tr(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BankDetailsForm extends ConsumerStatefulWidget {
  final TextEditingController bankNameCtr;
  final TextEditingController branchNameCtr;
  final TextEditingController accountNoCtr;
  final TextEditingController ifscCodeCtr;
  final Function(Map<String, dynamic>) onBankSelectionChanged;

  const BankDetailsForm({
    super.key,
    required this.bankNameCtr,
    required this.branchNameCtr,
    required this.accountNoCtr,
    required this.ifscCodeCtr,
    required this.onBankSelectionChanged,
  });

  @override
  ConsumerState<BankDetailsForm> createState() => _BankDetailsFormState();
}

class _BankDetailsFormState extends ConsumerState<BankDetailsForm> {
  String? _hasBankAccount; // 'Yes' or 'No'

  /// Notify parent widget when any value changes
  void _updateParent() {
    widget.onBankSelectionChanged({
      'hasBankAccount': _hasBankAccount,
      'bankName': widget.bankNameCtr.text,
      'branchName': widget.branchNameCtr.text,
      'accountNo': widget.accountNoCtr.text,
      'ifscCode': widget.ifscCodeCtr.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(1.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ Reusable Radio Group (Yes/No)
          CustomRadioGroup(
            label: "bank_details".tr(),
            options: ["Yes", "No"],
            selectedValue: _hasBankAccount,
            onChanged: (val) {
              setState(() {
                _hasBankAccount = val;
                if (val == "No") {
                  // Clear fields if "No" selected
                  widget.bankNameCtr.clear();
                  widget.branchNameCtr.clear();
                  widget.accountNoCtr.clear();
                  widget.ifscCodeCtr.clear();
                }
              });
              _updateParent();
            },
          ),

          const SizedBox(height: 10),

          // ✅ Show extra fields if "Yes"
          if (_hasBankAccount == "Yes") ...[
            BankSearchField(
              controller: widget.bankNameCtr,
              onChanged: (_) => _updateParent(),
            ),
            const SizedBox(height: 10),

            CustomTextField(
              label: "branch".tr(),
              controller: widget.branchNameCtr,
              onChanged: (_) => _updateParent(),
            ),
            const SizedBox(height: 10),

            CustomTextField(
              label: "account_no".tr(),
              controller: widget.accountNoCtr,
              onChanged: (_) => _updateParent(),
            ),
            const SizedBox(height: 10),

            CustomTextField(
              label: "lb_ecreg_ifsccode".tr(),
              controller: widget.ifscCodeCtr,
              onChanged: (_) => _updateParent(),
            ),
          ],

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
