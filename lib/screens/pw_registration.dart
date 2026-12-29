import 'dart:convert';

import 'package:anmol/db_helper/app_database.dart';
import 'package:anmol/screens/sub_header_asha_screen_new.dart';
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

import '../utils/number_picker_weight.dart';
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
  final appDatabase = AppDatabase();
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
  final hAgeCtr = TextEditingController();
  final lmpDateCtr = TextEditingController();
  final registerTwelveWeekCtr = TextEditingController();
  final weekRegisterCtr = TextEditingController();
  final eddCtr = TextEditingController();
  final otherCompCtr = TextEditingController();
  final DateOfTestConductCtr = TextEditingController();
  final DateOfHivTestConductCtr = TextEditingController();
  final hBsAgDateCtr = TextEditingController();
  final TextEditingController weightCtr = TextEditingController();
  final TextEditingController heightCtr = TextEditingController();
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
  String? selectedJsyBeneficiary;
  String? selectedEcInfertile;
  String? selectedReferralFacility;
  String? selectedGender;
  int? stateCode;
  int? districtCode;
  int? blockCode;
  int? healthFacilityCode;
  int? healthFacilityType;
  int? healthSubFacilityCode;
  String? selectedPastIllness;
  String? selectedBloodGroupTest;
  String? selectedFirstPregTest;
  String? selectedBloodGroup;
  String? selectedNoOPregencyTest;
  String? totalNoOfPrevious;
  String? dropdownExpectedDelivery;
  String? selectedLocation;
  List<String> locations = ["New York", "London", "Paris", "Tokyo", "Dubai"];
  String? vdrLTest;
  String? testResult;
  String? hivTestResult;
  String? hBsAgTestResult;
  String? selectedVdrLGroup;
  String? hivTest;
  String? hBsAgTest;
  String? selectedHivGroup;
  String? selectedHBsAgGroup;

  String? selectedCompLastPregency;
  String? selectedPregOutcome;
  String? selectedCompLastPregency2;
  String? selectedPregOutcome2;
  String? talukaCode;
  String? villageName;
  String? facilityName;
  int? anmId;
  String? religionName;
  String? whoseMobileName;
  List<Map<String, String>> villageListWithCode = [];
  String? appVersion;
  String? subCenterID = '';
  String? villageID = '';
  String? yearID = '';
  String? gps = '';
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
  String selectedItemText = '';
  List<String> illnessOptions = ['Tuberculosis', 'Diabetes', 'Hypertension','Heart Disease','Epileptic (convulsion)','STI / RTI','HIV+VE','Hepatitis B','Asthma','Other'];
  List<String> selectedIllnesses = [];
  final List<String> pregCompOptions = ["Convulsion","Ante partum haemorrhage (Aph)", "Pregnancy Induced Hypertension (PIH)", "Repeated Abortion", "Stillbirth", "Congenital Anomaly", "Caesarean - Section", "Blood Transfusion", "Twins", "Obstructed Labour", "PPH", "Any Other",];
  List<String> selectedPregComplications = [];
 String selectedCompLastPendency='';
 String selectedCompLastPendency2='';
  final _formKey = GlobalKey<FormState>();
  String villageCode = '';
  int? ashaID;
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
/*  void _onVillageSelected(String? subCenterId, String? villageCode, String? year, List<QueryRow> dueList) {
    setState(() {
      subCenterID = subCenterId;
      villageID = villageCode;
      yearID = year;
    });

    debugPrint("✅ Selected → SubCenter: $subCenterID | Village: $villageID | Year: $yearID",);
    debugPrint('pwDueList length: ${{dueList.length}}');
  }*/
  void _onVillageSelected(String? subCenterId, String? villageCode, String? ashaId) {
    setState(() {
      subCenterID = subCenterId;
      villageID = villageCode;
      ashaID = ashaID;
    });
    debugPrint(
      "✅ Selected → SubCenter: $subCenterID | Village: $villageID | ASHA: $ashaID",
    );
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

  void callback(String subCenterId, String villageCode, int ashaId) {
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
      districtCode = int.tryParse(villageData?['districtCode']?.toString() ?? '',);
      blockCode = int.tryParse(villageData?['blockCode']?.toString() ?? '');
      healthFacilityCode = int.tryParse(villageData?['healthFacilityCode']?.toString() ?? '',);
      healthFacilityType = int.tryParse(villageData?['healthFacilityType']?.toString() ?? '',);
      talukaCode = villageData?['talukaCode']?.toString();
      villageName = villageData?['villageName'];
      facilityName = villageData?['facilityName'];
      anmId = villageData?['anm_id'];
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
      print("anmId = $anmId");
    }
    appVersion = (await AppUtils.getVersionName()).replaceAll('.', '');
  }
  Future<void> _prefillForm(PwRowModel m) async {
    // Basic TextFields
    lastVisitDateCtr.text = DateUtilsHelper.apiToDisplay(m.survey_date);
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
    hAgeCtr.text = m.hage;
    casteCtr.text = m.caste;
    selectedHBsAgGroup = m.HBsAg_Test;
    hBsAgDateCtr.text = m.HBsAg_Date;
    hBsAgTestResult = m.HBsAg_Result;
    selectedPVTG = m.pvtg_tagging;

    // Caste Dropdown
    if (m.caste == "1") {
      selectedCaste = "SC";
    } else if (m.caste == "2") {
      selectedCaste = "ST";
    } else if (m.caste == "99") {
      selectedCaste = "Other";
    } else {
      selectedCaste = null;
    }

    if(m.bpl=="2"){
     selectedEconomicStatus="APL";
    }else if(m.bpl == "1"){
      selectedEconomicStatus="BPL";
    } else if(m.bpl == "99"){
      selectedEconomicStatus="Don't Know";
    }

    if(m.jsy=="Y"){
     selectedJsyBeneficiary="Yes";
    }else if(m.jsy=="N"){
      selectedJsyBeneficiary="No";

    }




    // 🔹 Religion & Mobile Name from DB (safe)
    int? religionId = int.tryParse(m.religion ?? '');
    String? mobileId =m.whose_mobile;
    if (religionId != null) {
      religionName = await appDatabase.getReligionName(religionId);
    }
    if (mobileId != null) {
      whoseMobileName = await appDatabase.getMobileName(mobileId);
    }
    // 🔹 Update UI
    if (mounted) {
      setState(() {
        selectedReligion = religionName;
        selectedWhoseMobile = whoseMobileName;
      });
    }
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
             SubHeaderAshaScreenNew(
            subCenter: pwRowModel.HealthSubFacility_Code,
            village: pwRowModel.village,
            asha: pwRowModel.asha_id,
            villageListWithCode: villageListWithCode,
            callbackFunction: _onVillageSelected
        ),
            const SizedBox(height: 10),
            CustomTextField(
              label: "last_visit_date".tr(),
              readOnly: true,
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
              label: "address".tr(),
              controller: addressCtr,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: "lb_alc_name_of_husband".tr(),
              controller: hNameCtr,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: "hage".tr(),
              controller: hAgeCtr,
              readOnly: true,
            ),
            const SizedBox(height: 10),
            CustomDropdown<String>(
              hintText: "lb_rchcd_rchidnc_religion".tr(),
              items: religionList,
              selectedValue: religionList.contains(selectedReligion)
                  ? selectedReligion
                  : null,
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
            CustomRadioGroup(
              label: "Economic Status",
              options: ["APL", "BPL", "Don't Know"],
              selectedValue: selectedEconomicStatus,
              showOtherField: true,
              onChanged: (val) {
                setState(() {
                  selectedEconomicStatus = val;
                  if (kDebugMode) {
                    print("getCaste $selectedEconomicStatus");
                  }
                });
              },
            ),
            const SizedBox(height: 10),
            CustomRadioGroup(
              label: "JSY Beneficiary",
              options: ["Yes", "No"],
              selectedValue: selectedJsyBeneficiary,
              showOtherField: true,
              onChanged: (val) {
                setState(() {
                  selectedJsyBeneficiary = val;
                  if (kDebugMode) {
                    print("getCaste $selectedJsyBeneficiary");
                  }
                });
              },
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;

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
      //padding: const EdgeInsets.all(12),
     padding: const EdgeInsets.fromLTRB(12, 12, 12, 50),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             /* CustomDateTextField(
                label: "last_lmp".tr(),
                controller: lmpDateCtr,
              ),*/
              CustomDateTextField(
                label: "last_lmp".tr(),
                controller: lmpDateCtr,
                onDateSelected: (pickedDate) {
                  calculatePregnancyData(pickedDate);
                },
              ),
              const SizedBox(height: 10),
              CustomTextField(
                label: "reg12week".tr(),
                controller: registerTwelveWeekCtr,
                readOnly: true,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                label: "weekReg".tr(),
                controller: weekRegisterCtr,
                readOnly: true,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                label: "edd".tr(),
                controller: eddCtr,
                readOnly: true,
              ),
              const SizedBox(height: 10),
              CustomRadioGroup(
                label: "past_health".tr(),
                options: ["Yes", "No"],
                selectedValue: selectedPastIllness,
                showOtherField: true,
                onChanged: (val) {
                  setState(() {
                    selectedPastIllness = val;
                  });
                  print("getResult:: $val");
                  if (val == "Yes") {
                    _showPastIllnessDialog();
                  } else {
                    // 🔥 Clear everything on No
                    setState(() {
                      selectedIllnesses.clear();
                      selectedItemText = '';
                    });
                  }

                  if (kDebugMode) {
                    print("getCaste $selectedPastIllness");
                  }
                },
              ),
// 🔥 Show selected values
              if (selectedItemText.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    selectedItemText,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),
                ),

              const SizedBox(height: 10),
              CustomTextField(
                label: "illother".tr(),
                controller: weekRegisterCtr,
              ),
              const SizedBox(height: 10),
              // Blood Test Radio
              // Blood Test Radio
              CustomRadioGroup(
                label: "blood_test".tr(),
                options: ["Yes", "No"],
                selectedValue: selectedBloodGroupTest,
                showOtherField: true,
                onChanged: (val) {
                  setState(() {
                    selectedBloodGroupTest = val;

                    // Reset blood group if No
                    if (val != "Yes") {
                      selectedBloodGroup = null;
                    }

                    if (kDebugMode) {
                      print("getCaste $selectedBloodGroupTest");
                    }
                  });
                },
              ),

// Show Blood Group ONLY if Yes selected
              if (selectedBloodGroupTest == "Yes") ...[
                const SizedBox(height: 12),

                CustomDropdown<String>(
                  hintText: "Select Blood Group",
                  items: const [
                    "A+",
                    "A-",
                    "B+",
                    "B-",
                    "O+",
                    "O-",
                    "AB+",
                    "AB-",
                  ],
                  selectedValue: selectedBloodGroup,
                  itemLabel: (value) => value, // since it's already String
                  onChanged: (val) {
                    setState(() {
                      selectedBloodGroup = val;
                      if (kDebugMode) {
                        print("Selected Blood Group: $selectedBloodGroup");
                      }
                    });
                  },
                ),
              ],
              const SizedBox(height: 10),
              CustomRadioGroup(
                label: "first_preg".tr(),
                options: ["Yes", "No"],
                selectedValue: selectedNoOPregencyTest,
                showOtherField: true,
                onChanged: (val) {
                  setState(() {
                    selectedNoOPregencyTest = val;

                    // Reset blood group if No
                    if (val != "No") {
                      totalNoOfPrevious = null;
                    }

                    if (kDebugMode) {
                      print("getCaste $selectedNoOPregencyTest");
                    }
                  });
                },
              ),
// Show Blood Group ONLY if Yes selected
              if (selectedNoOPregencyTest == "No") ...[
                const SizedBox(height: 12),
                CustomDropdown<String>(
                  hintText: "total_preg".tr(),
                  items: const ["Select","1", "2", "3", "4", "5", "6", "7", "8","9","10","11","12","13","14","15"],
                  selectedValue: totalNoOfPrevious,
                  itemLabel: (value) => value, // since it's already String
                  onChanged: (val) {
                    setState(() {
                      totalNoOfPrevious = val;
                      if (kDebugMode) {
                        print("Selected Blood Group: $totalNoOfPrevious");
                      }
                    });
                  },
                ),
              ],

          // ========== FIRST BLOCK ==========
              if ((int.tryParse(totalNoOfPrevious ?? '0') ?? 0) >= 1) ...[
                const SizedBox(height: 10),

                CustomRadioGroup(
                  label: "preg_comp".tr(),
                  options: ["Yes", "No"],
                  selectedValue: selectedCompLastPregency,
                  showOtherField: true,
                  onChanged: (val) {
                    setState(() {
                      selectedCompLastPregency = val;
                    });
                    if (val == "Yes") {
                      showPregCompDialog();
                    } else {
                      selectedPregComplications.clear();
                    }
                  },
                ),

                if (selectedCompLastPendency.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      selectedCompLastPendency,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue,
                      ),
                    ),
                  ),

                const SizedBox(height: 12),

                CustomDropdown<String>(
                  hintText: "result_preg1".tr(),
                  items: const [
                    "Select",
                    "Live Birth",
                    "Still Birth",
                    "Abortion",
                  ],
                  selectedValue: selectedPregOutcome,
                  itemLabel: (value) => value,
                  onChanged: (val) {
                    setState(() {
                      selectedPregOutcome = val;
                    });
                  },
                ),
              ],


              if ((int.tryParse(totalNoOfPrevious ?? '0') ?? 0) >= 2) ...[
                const SizedBox(height: 10),

                CustomRadioGroup(
                  label: "preg_comp1".tr(),
                  options: ["Yes", "No"],
                  selectedValue: selectedCompLastPregency2,
                  showOtherField: true,
                  onChanged: (val) {
                    setState(() {
                      selectedCompLastPregency2 = val;
                    });
                    if (val == "Yes") {
                      showPregCompDialog2();
                    } else {
                      selectedPregComplications.clear();
                    }
                  },
                ),

                if (selectedCompLastPendency2.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      selectedCompLastPendency2,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue,
                      ),
                    ),
                  ),

                const SizedBox(height: 12),

                CustomDropdown<String>(
                  hintText: "result_preg".tr(),
                  items: const [
                    "Select",
                    "Live Birth",
                    "Still Birth",
                    "Abortion",
                  ],
                  selectedValue: selectedPregOutcome2,
                  itemLabel: (value) => value,
                  onChanged: (val) {
                    setState(() {
                      selectedPregOutcome2 = val;
                    });
                  },
                ),
              ],

              const SizedBox(height: 10),
              CustomDropdown<String>(
                hintText: "delivery_planned".tr(),
                items: const ["....Select....","Urban Health Center", "District Hospital", "Other Public Facility", "Accredited Private Hospital", "Other Private Facility", "Home", "SubDistrict Hospital", "Medical College Hospital","SubCenter","Primary Health Centre","Community Health Center","Referral Hospital"],
                selectedValue: dropdownExpectedDelivery,
                itemLabel: (value) => value, // since it's already String
                onChanged: (val) {
                  setState(() {
                    dropdownExpectedDelivery = val;
                    if (kDebugMode) {
                      print("Selected Blood Group: $dropdownExpectedDelivery");
                    }
                  });
                },
              ),
              const SizedBox(height: 10),
              CustomDropdown<String>(
                hintText: "Select Location".tr(), // Localized hint
                items: locations, // The dynamic list of locations
                selectedValue: selectedLocation,
                itemLabel: (value) => value, // Since items are Strings, return as is
                onChanged: (val) {
                  setState(() {
                    selectedLocation = val;
                    if (kDebugMode) {
                      print("Selected Location: $selectedLocation");
                    }
                  });
                },
              ),
              const SizedBox(height: 10),

              CustomRadioGroup(
                label: "vdrl".tr(),
                options: ["Yes", "No"],
                selectedValue: vdrLTest,
                showOtherField: true,
                onChanged: (val) {
                  setState(() {
                    vdrLTest = val;

                    if (val != "Yes") {
                      selectedVdrLGroup = null;
                      DateOfTestConductCtr.clear(); // optional reset
                      testResult = null; // optional reset
                    }

                    if (kDebugMode) {
                      print("getCaste $vdrLTest");
                    }
                  });
                },
              ),

              if (vdrLTest == "Yes") ...[
                const SizedBox(height: 12),

                CustomDateTextField(
                  label: "checkup_date".tr(),
                  controller: DateOfTestConductCtr,
                ),
                const SizedBox(height: 12),

                CustomRadioGroup(
                  label: "test_result".tr(),
                  options: ["+ve", "-Ve"],
                  selectedValue: testResult,
                  onChanged: (val) {
                    setState(() {
                      testResult = val;
                    });
                  },
                ),
              ],
              const SizedBox(height: 10),


              CustomRadioGroup(
                label: "hiv".tr(),
                options: ["Yes", "No"],
                selectedValue: hivTest,
                showOtherField: true,
                onChanged: (val) {
                  setState(() {
                    hivTest = val;

                    if (val != "Yes") {
                      selectedHivGroup = null;
                      DateOfHivTestConductCtr.clear(); // optional reset
                      hivTestResult = null; // optional reset
                    }

                    if (kDebugMode) {
                      print("getCaste $hivTest");
                    }
                  });
                },
              ),

              if (hivTest == "Yes") ...[
                const SizedBox(height: 12),

                CustomDateTextField(
                  label: "checkup_date".tr(),
                  controller: DateOfHivTestConductCtr,
                ),
                const SizedBox(height: 12),

                CustomRadioGroup(
                  label: "test_result".tr(),
                  options: ["Refer ICTC", "-Ve"],
                  selectedValue: hivTestResult,
                  onChanged: (val) {
                    setState(() {
                      hivTestResult = val;
                    });
                  },
                ),
              ],
              const SizedBox(height: 10),

              //**** HBsag Test.......

              CustomRadioGroup(
                label: "HBsAg Test",
                options: ["Yes", "No"],
                selectedValue: hBsAgTest,
                showOtherField: true,
                onChanged: (val) {
                  setState(() {
                    hBsAgTest = val;

                    if (val != "Yes") {
                      hBsAgDateCtr.clear(); // optional reset
                      hBsAgTestResult = null; // optional reset
                    }

                    if (kDebugMode) {
                      print("getCaste $hBsAgTest");
                    }
                  });
                },
              ),

              if (hBsAgTest == "Yes") ...[
                const SizedBox(height: 12),

                CustomDateTextField(
                  label: "HBsAg Date",
                  controller: hBsAgDateCtr,
                ),
                const SizedBox(height: 12),

                CustomRadioGroup(
                  label: "HBsAg Result",
                  options: ["+Ve", "-Ve"],
                  selectedValue: hBsAgTestResult,
                  onChanged: (val) {
                    setState(() {
                      hBsAgTestResult = val;
                    });
                  },
                ),
              ],


              const SizedBox(height: 10),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: Text(
                      "weight_reg".tr(),
                      style: AppStyles.headingTextStyle,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 12),

                  Flexible(
                    flex: 2,
                    child: SizedBox(
                      height: 60,
                      child: NumberPickerWeight(
                        min: 0,
                        max: 200,   // realistic weight
                        initialValue: 0,
                        step: 1,
                        editable: true,
                        onChanged: (value) {
                          weightCtr.text = value.toString();   // 👈 IMPORTANT
                          debugPrint("Weight: $value");
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: Text(
                      "height_reg".tr(),
                      style: AppStyles.headingTextStyle,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 12),

                  Flexible(
                    flex: 2,
                    child: SizedBox(
                      height: 60,
                      child: NumberPickerWeight(
                        min: 0,
                        max: 250,   // realistic height
                        initialValue: 0,
                        step: 1,
                        editable: true,
                        onChanged: (value) {
                          heightCtr.text = value.toString();   // 👈 IMPORTANT
                          debugPrint("Height: $value");
                        },
                      ),
                    ),
                  ),
                ],
              ),


              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _showPartA = true;
                      });
                    },
                    child: const Text("← Back"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final pregReg = PregRegCompanion(
                        ashaId: Value(ashaID ?? 0),
                        id: Value(parsedId),
                        villageCode: Value(int.tryParse(villageCode) ?? 0),
                        name: Value(nameOfWomanCtr.text),
                        age: Value(int.tryParse(dateOfBirthCtr.text) ?? 0),
                        ecNo: Value(parsedEcNo),
                        hname: Value(hNameCtr.text),
                        hage: Value(int.tryParse(hAgeCtr.text) ?? 0),
                        mobile: Value(int.tryParse(mobileCtr.text) ?? 0),
                        pregComp: Value(selectedCompLastPendency ?? ""),
                        lmp: Value(lmpDateCtr.text),
                        height: Value(int.tryParse(heightCtr.text) ?? 0),
                        weight: Value(double.tryParse(weightCtr.text) ?? 0.0),
                        edd: Value(eddCtr.text),
                        regDate: Value(dateOfRegCtr.text),
                        gps: Value(gps ?? ""),
                        anmId: Value(anmId ?? 0),
                        stateCode: Value((stateCode ?? 0).toString()),
                        districtCode: Value((districtCode ?? 0).toString()),
                        healthblockCode: Value((blockCode ?? 0).toString()),
                        healthfacilityCode: Value((healthFacilityCode ?? 0).toString()),
                        healthsubfacilityCode: Value((healthSubFacilityCode ?? 0).toString()),
                        talukaCode: Value(talukaCode ?? ""),
                        rchSrNo: Value(int.tryParse(sNoCtr.text) ?? 0),
                        jsy: Value(selectedJsyBeneficiary ?? ""),
                       ///crchId: Value(rchCtr. ?? ""),
                        caseNo: Value(int.tryParse(selectedCaste ?? '') ?? 0),
                        financialYear: Value(financialYearCtr.text),
                        qrCode: Value(""),
                        whoseMobile: Value(selectedWhoseMobile ?? ""),
                        entryType: Value("4"),
                        hbsAgTest: Value(hBsAgTest ?? ""),
                        hbsAgDate: Value(hBsAgDateCtr.text),
                        hbsAgResult: Value(hBsAgTestResult ?? ""),
                        exText5: Value((selectedPastIllness ?? 0).toString()),

                      );

                      await db.insertPreg(pregReg);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Inserted Successfully")),
                      );

                      Navigator.pop(context);
                    },
                    child: const Text("Submit"),
                  )
                ],
              ),
            ],
          ),

    );
  }
  String formatDate(DateTime date) {
    return "${date.day}-${date.month}-${date.year}";
  }
  void calculatePregnancyData(DateTime lmpDate) {

    if (lmpDate.isAfter(DateTime.now())) {
      return;
    }
    // EDD = LMP + 280 days
    DateTime eddDate = lmpDate.add(const Duration(days: 280));

    // Total pregnancy days till today
    int totalDays = DateTime.now().difference(lmpDate).inDays;

    int weeks = totalDays ~/ 7;

    // ✅ Set EDD
    eddCtr.text = DateFormat('dd-MM-yyyy').format(eddDate);

    // ✅ Set week count only
    weekRegisterCtr.text = "$weeks";

    // ✅ Check 12 week condition
    if (weeks <= 12) {
      registerTwelveWeekCtr.text = "Yes";
    } else {
      registerTwelveWeekCtr.text = "No";
    }
  }
  void _showPastIllnessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text('Select Past Illness'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: illnessOptions.map((item) {
                    return CheckboxListTile(
                      title: Text(item, style: const TextStyle(fontSize: 15), // 🔥 smaller text if needed
                      ),
                      // 🔥 Keep checked state
                      value: selectedIllnesses.contains(item),
                      dense: true,                     // 🔥 reduces vertical height
                      visualDensity: VisualDensity.compact, // 🔥 reduces padding
                      contentPadding: EdgeInsets.zero, // 🔥 removes left/right padding
                      controlAffinity: ListTileControlAffinity.leading, // checkbox on left

                      onChanged: (bool? value) {
                        setStateDialog(() {
                          if (value == true) {
                            if (!selectedIllnesses.contains(item)) {
                              selectedIllnesses.add(item);
                            }
                          } else {
                            selectedIllnesses.remove(item);
                          }

                          // 🔥 Always sync main text
                          setState(() {
                            selectedItemText =
                                selectedIllnesses.join(', ');
                          });

                          if (kDebugMode) {
                            print("getData:: $item");
                            print("All Selected:: $selectedIllnesses");
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    if (kDebugMode) {
                      print('Final Selected: $selectedIllnesses');
                    }
                  },
                  child: const Text('OK'),
                ),
              ],
            );
          },
        );
      },
    );
  }
  void showPregCompDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text("Select Complications"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: pregCompOptions.map((option) {
                    return CheckboxListTile(
                      //title: Text(option),
                      title: Text(option, style: const TextStyle(fontSize: 15), // 🔥 smaller text if needed
                      ),
                      dense: true,                     // 🔥 reduces vertical height
                      visualDensity: VisualDensity.compact, // 🔥 reduces padding
                      contentPadding: EdgeInsets.zero, // 🔥 removes left/right padding
                      controlAffinity: ListTileControlAffinity.leading, // checkbox on left

                      value: selectedPregComplications.contains(option),
                      onChanged: (checked) {
                        setStateDialog(() {
                          if (checked == true) {
                            selectedPregComplications.add(option);
                          } else {
                            selectedPregComplications.remove(option);
                          }

                          // 🔥 Always sync main text
                          setState(() {
                            selectedCompLastPendency =
                                selectedPregComplications.join(', ');
                          });

                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    setState(() {}); // ✅ IMPORTANT
                    Navigator.pop(context);
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void showPregCompDialog2() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text("Select Complications"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: pregCompOptions.map((option) {
                    return CheckboxListTile(
                      title: Text(option, style: const TextStyle(fontSize: 15), // 🔥 smaller text if needed
                      ),
                      dense: true,                     // 🔥 reduces vertical height
                      visualDensity: VisualDensity.compact, // 🔥 reduces padding
                      contentPadding: EdgeInsets.zero, // 🔥 removes left/right padding
                      controlAffinity: ListTileControlAffinity.leading, // checkbox on left
                      value: selectedPregComplications.contains(option),
                      onChanged: (checked) {
                        setStateDialog(() {
                          if (checked == true) {
                            selectedPregComplications.add(option);
                          } else {
                            selectedPregComplications.remove(option);
                          }

                          // 🔥 Always sync main text
                          setState(() {
                            selectedCompLastPendency2 =
                                selectedPregComplications.join(', ');
                          });

                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    setState(() {}); // ✅ IMPORTANT
                    Navigator.pop(context);
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  List<String> _buildGenderOptions() {
    List<String> options = [];

    if (maleChildren > 0) options.add("Male");
    if (femaleChildren > 0) options.add("Female");

    return options;
  }
}


