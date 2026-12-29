import 'dart:convert';

import 'package:anmol/models/ect_row_model.dart';
import 'package:anmol/screens/sub_header_asha_screen_new.dart';
import 'package:drift/drift.dart' show QueryRow, Value;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../db_helper/app_database.dart';
import '../handler/my_handler.dart';
import '../models/ect_visit_request_pojo.dart';
import '../models/request_pojo.dart';
import '../provider/ecs_provider.dart';
import '../utils/aes_util.dart';
import '../utils/age_calculator.dart';
import '../utils/app_bar_screen.dart';
import '../utils/app_colors.dart';
import '../utils/app_logger.dart';
import '../utils/app_styles.dart';
import '../utils/app_utils.dart';
import '../utils/custom_date_text_field.dart';
import '../utils/custom_text_field.dart';
import '../utils/date_utils.dart';
import '../utils/sub_header_asha_screen.dart';
import '../utils/sync_data_entry.dart';
import 'beneficiary_details.dart';
import 'ect_services_list.dart';
import 'ect_services_list_header.dart';

// A simple StateProvider to hold the selected radio value
final pregStatusProvider = StateProvider<String>((ref) => '');
final pregTestDoneProvider = StateProvider<String>((ref) => '');
final pregTestResultProvider = StateProvider<String>((ref) => '');
final methodProvider = StateProvider<String>((ref) => '');

/// Created By Nawab Singh Koli
class TrackingDue extends ConsumerStatefulWidget {
  final EctRowModel ectRowModel;

  const TrackingDue({super.key, required this.ectRowModel});

  @override
  ConsumerState<TrackingDue> createState() => _TrackingDueState();
}

class _TrackingDueState extends ConsumerState<TrackingDue> {
  final _formKey = GlobalKey<FormState>();

  List<Map<String, String>> villageListWithCode = [];
  String? appVersion;
  String? subCenterID = '';
  String? villageID = '';
  String? ashaID = '';

  late AppDatabase db;
  late EcsProvider ecsProvider;
  late EctRowModel ectRow;

  final ectDateController = TextEditingController();
  final financialYearController = TextEditingController();
  final serviceDateController = TextEditingController();
  final anyOtherMethodController = TextEditingController();

  String ectDateStr = '';
  String financialYearStr = '';
  String ectDateDisplay = '';

  String serviceDateStr = '';
  String serviceDateDisplay = '';
  String anyOtherMethodStr = '';

  String? pregStatusSelected;
  String? pregTestDoneSelected;
  String? pregTestResultSelected;
  String? methodSelected;
  String? methodStr = 'H';
  int visitNoUpdated = 1;

  DateFormat dateFormat = DateFormat('yyyy-MM-dd');

  late String id, n_id, ec_no, name, hname, age, hage, rchSrNo, address, whose_mobile, religion, caste, bpl, family_planning,
      adhar, hadhar, mobile, rch_id, survey_date, case_no, visit_no, financial_year, child, resources, ex_text2, village,
      HealthSubFacility_Code, subcenter, asha_id, wife_DOB, children_born_male, childern_born_female, pvtg_tagging,
      HBsAg_Test, HBsAg_Date, HBsAg_Result, sent, healthIdNumber, healthId;

  late List<MethodData> results;
  List<String> suggestions = [];

  List<QueryRow> ectVisitList = [];
  DateTime? initialDate;
  DateTime? ectFirstDate;
  DateTime? ectLastDate;
  DateTime? serviceDateFirstDate;
  DateTime? serviceDateLastDate;
  late DateTime ectDate;
  late DateTime serviceDate;

  String? state_code, district_code, healthblock_code, taluka_code, HealthFacility_Type, healthfacility_code;


  @override
  void initState() {
    super.initState();
    db = AppDatabase();
    ecsProvider = ref.read(ecsProviderProvider);
    // Access the model using widget.ectRowModel
    ectRow = widget.ectRowModel;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ecsProvider.loadCounts();
      debugPrint("_id: ${ectRow.id} , case no.: ${ectRow.case_no}");
      ectVisitList = await loadgetEctVisitList(ectRow.id, ectRow.case_no);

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
      }

      appVersion = (await AppUtils.getVersionName()).replaceAll('.', '');
      debugPrint("Current App Version: $appVersion");

      _loadMethodData();

      // List<QueryRow> detailsBySubcenterVillageList = await ecsProvider.getDetailsBySubcenterVillage('1828', '18910');
      List<QueryRow> detailsBySubcenterVillageList = await ecsProvider.getDetailsBySubcenterVillage(ectRow.HealthSubFacility_Code, ectRow.village);

      for(var item in detailsBySubcenterVillageList) {
        state_code = item.read<String?>('StateCode');
        district_code = item.read<String?>('DISTRICT_CODE');
        healthblock_code = item.read<String?>('BLOCK_CODE');
        taluka_code = item.read<String?>('Taluka_Code');
        HealthFacility_Type = item.read<String?>('HealthFacilityType');
        healthfacility_code = item.read<String?>('HealthFacilty_Code');

        debugPrint('state_code: $state_code');
        debugPrint('district_code: $district_code');
        debugPrint('healthblock_code: $healthblock_code');
        debugPrint('taluka_code: $taluka_code');
        debugPrint('HealthFacility_Type: $HealthFacility_Type');
        debugPrint('healthfacility_code: $healthfacility_code');
      }
    });

    visitNoUpdated = int.parse(ectRow.visit_no) + 1;

    /*ectDateController.addListener(() {
      if(ectDateController.text.isNotEmpty){
        try {
          ectDateDisplay = ectDateController.text.toString();
          print("ectDateDisplay: $ectDateDisplay");
          final ectDate = DateFormat('dd-MMM-yyyy').parse(ectDateController.text);
          int year = ectDate.year;
          int month = ectDate.month;
          int day = ectDate.day;
          ectDateStr = dateFormat.format(DateTime(year, month, day));
          print("year: $year -> month: $month -> day: $day");
          print("ectDateStr: $ectDateStr");
          financialYearStr = AgeCalculator.getFinancialYear(ectDate);
          financialYearController.text = financialYearStr;
          print("financialYearStr: $financialYearStr");
          setState(() {

          });
        }
        catch(_) {
          financialYearController.text = '';
        }
      }
      else {
        financialYearController.text = '';
      }
    });
    serviceDateController.addListener(() {
      if(serviceDateController.text.isNotEmpty){
        try {
          serviceDateDisplay = serviceDateController.text.toString();
          print("serviceDateDisplay: $serviceDateDisplay");

          final serviceDate = DateFormat('dd-MMM-yyyy').parse(serviceDateController.text);
          // final ectDate = DateFormat('yyyy-MM-dd').parse(ectDateController.text);
          // final ectDate = DateFormat('dd-MM-yyyy').parse(ectDateController.text);

          int year = serviceDate.year;
          int month = serviceDate.month;
          int day = serviceDate.day;

          serviceDateStr = dateFormat.format(DateTime(year, month, day));
          print("year: $year -> month: $month -> day: $day");
          print("serviceDateStr: $serviceDateStr");

          setState(() {

          });
        }
        catch (e, st) {
          debugPrint("⚠️ Error : $e\n$st");
        }
      }
    });*/

    ectDateController.addListener(_onEctDateChanged);
    serviceDateController.addListener(_onServiceDateChanged);
  }

  Future<void> _loadMethodData() async {
    try {
      await ecsProvider.getMethodContraception();
    } catch (e, st) {
      debugPrint("⚠️ Error loading method data: $e\n$st");
    }
  }

  /*Future<String?> getMethodName(String methodCode) async {
    String? methodName;

    try {
      methodName = await ecsProvider.getSingleMethodName(methodCode);
    } catch (e, st) {
      debugPrint("⚠️ Error loading method data: $e\n$st");
    }

    return methodName;
  }*/

  Future<List<QueryRow>> loadgetEctVisitList(String mobileId, String caseNo) async {
    List<QueryRow> ectVisitList = [];
    try {
      ectVisitList = await ecsProvider.getEctVisitList(mobileId, caseNo);
    } catch (e, st) {
      debugPrint("⚠️ Error loading Ect Visit: $e\n$st");
    }

    return ectVisitList;
  }

  void _onEctDateChanged() {
    final text = ectDateController.text;
    if (text.isEmpty) {
      financialYearController.text = '';
      return;
    }

    try {
      ectDate = DateFormat('dd-MMM-yyyy').parse(text);
      ectDateDisplay = text;
      ectDateStr = dateFormat.format(ectDate);
      financialYearStr = AgeCalculator.getFinancialYear(ectDate);
      financialYearController.text = financialYearStr;

      debugPrint("text: $text");
      debugPrint("ectDate: $ectDate");
      debugPrint("ectDateDisplay: $ectDateDisplay");
      debugPrint("ectDateStr: $ectDateStr");
      debugPrint("ectDateStr 1: ${DateTime.parse(ectDateStr)}");
      //debugPrint("ectDate1: ${DateUtilsHelper.parse(DateUtilsHelper.displayToApi(ectDateController.text))}");

    } catch (e) {
      debugPrint('Error: $e');
      financialYearController.text = '';
    }
  }

  void _onServiceDateChanged() {
    final text = serviceDateController.text;
    if (text.isEmpty) return;

    try {
      serviceDate = DateFormat('dd-MMM-yyyy').parse(text);
      serviceDateDisplay = text;
      serviceDateStr = dateFormat.format(serviceDate);
    } catch (e, st) {
      debugPrint("⚠️ Error parsing service date: $e\n$st");
    }
  }

  @override
  void dispose() {
    ectDateController.dispose();
    financialYearController.dispose();
    serviceDateController.dispose();
    anyOtherMethodController.dispose();

    super.dispose();
  }

  Future<void> _onSave() async {
    debugPrint('SubCenter: $subCenterID, Village: $villageID, ASHA: $ashaID');
    anyOtherMethodStr = anyOtherMethodController.text;
    debugPrint('Ect Date: $ectDateStr ($ectDateDisplay)');
    debugPrint('Financial Year: $financialYearStr');
    debugPrint("pregStatusSelected: $pregStatusSelected");
    debugPrint("pregTestDoneSelected: $pregTestDoneSelected");
    debugPrint("pregTestResultSelected: $pregTestResultSelected");
    debugPrint("methodSelected: $methodSelected");
    debugPrint('Selected Method: $methodStr');
    debugPrint('Service Date: $serviceDateStr ($serviceDateDisplay)');
    debugPrint('Other: $anyOtherMethodStr');

    String ipAddress = await AppUtils.getIPAddress();
    debugPrint('IP Address: $ipAddress');

    if(subCenterID == null || subCenterID == '' || subCenterID!.isEmpty) {
      AppUtils.showAlertDialog(context, 'Alert!', 'select_sub_center'.tr());
    }
    else if(villageID == null || villageID == '' || villageID!.isEmpty ) {
      AppUtils.showAlertDialog(context, 'Alert!', 'select_village'.tr());
    }
    else if(ashaID == null || ashaID == '' || ashaID!.isEmpty) {
      AppUtils.showAlertDialog(context, 'Alert!', 'ashanew'.tr());
    }
    else if(ectDateStr == '') {
      AppUtils.showAlertDialog(context, 'Alert!', 'msgVisit'.tr());
    }
    else if(pregStatusSelected == null || pregStatusSelected == '') {
      AppUtils.showAlertDialog(context, 'Alert!', 'msgPreg'.tr());
    }
    else if(pregStatusSelected == 'N' && (methodSelected == null || methodSelected == '')) {
      AppUtils.showAlertDialog(context, 'Alert!', 'type_contr'.tr());
    }
    else if(methodSelected == 'Y' && (methodStr == null || methodStr == 'H' || methodStr == 'Z')) {
      AppUtils.showAlertDialog(context, 'Alert!', 'msgFplanning'.tr());
    }
    else if(methodSelected == 'Y'
        && (methodStr == 'C' || methodStr == 'D' || methodStr == 'E' || methodStr == 'F' || methodStr == 'M')
        && serviceDateStr == '') {
      AppUtils.showAlertDialog(context, 'Alert!', 'select_service_date'.tr());
    }
    else if(methodSelected == 'Y' && methodStr == 'I' && anyOtherMethodStr == '') {
      AppUtils.showAlertDialog(context, 'Alert!', 'msgOtherFP'.tr());
    }
    else if((pregStatusSelected == 'Y' || pregStatusSelected == 'D') && (pregTestDoneSelected == null || pregTestDoneSelected == '')) {
      AppUtils.showAlertDialog(context, 'Alert!', 'msgpregtest'.tr());
    }
    else if((pregStatusSelected == 'Y' || pregStatusSelected == 'D') && pregTestDoneSelected == 'Y' && (pregTestResultSelected == null || pregTestResultSelected == '')) {
      AppUtils.showAlertDialog(context, 'Alert!', 'msg_preg_test_result'.tr());
    }
    else if(serviceDateStr != '' && serviceDate.isAfter(ectDate)) {
      AppUtils.showAlertDialog(context, 'Alert!', 'service_date_on_before_ect_visit_date'.tr());
    }
    else if(AppUtils.filterForRestrictedWordsInGivenString(anyOtherMethodStr)) {
      AppUtils.showAlertDialog(context, 'Alert!', 'Restricted Words');
    }
    else {
      String? anmId;

      if(ecsProvider.anmDetails.isNotEmpty && (ecsProvider.anmDetails.first.ANM_ID.isNotEmpty ?? false)) {
        anmId = ecsProvider.anmDetails.first.ANM_ID;
      }

      if(await ecsProvider.isRecordFailed(ectRow.ec_no)) {
        AppUtils.showAlertDialog(context, 'Alert!', 'sync_failed_msg'.tr());
      }
      else {
        // final anmId = MySecurePreferences.readString('AnmId');
        // final stateCode = MySecurePreferences.readString('selectedStateCode');
        final timeMillis = DateTime.now().millisecondsSinceEpoch;

        final request = EctVisitRequestPojo(
            state_code: int.parse(state_code!),
            district_code: int.parse(district_code!),
            rural_urban: 'R',
            health_block_code: int.parse(healthblock_code!),
            taluka_code: taluka_code,
            health_facility_type: int.parse(HealthFacility_Type!),
            health_facility_code: int.parse(healthfacility_code!),
            health_sub_facility_code: int.parse(subCenterID!),
            village_code: int.parse(villageID!),
            financial_yr: financialYearStr,
            financial_year: int.parse(financialYearStr.substring(0, 4)),
            registration_no: ectRow.rch_id,
            visit_date: ectDateStr,
            visit_no: visitNoUpdated,
            method: methodStr ?? 'H',
            other: anyOtherMethodStr ?? "",
            pregnant: pregStatusSelected,
            pregnant_test: pregTestResultSelected ?? "",
            anm_id: int.parse(anmId!),
            asha_id: int.parse(ashaID!),
            case_no: int.parse(ectRow.case_no),
            ip_address: ipAddress,
            created_by: int.parse(anmId!),
            mobile_id: ectRow.ec_no,
            source_id: 0,
            method_recd_date: serviceDateStr ?? ""
        );

        // convert to JSON
        /*final jsonMap = request.toJson();
        debugPrint('Request: $jsonMap');*/

        // convert to real JSON string
        final requestJsonString = jsonEncode(request.toJson());
        debugPrint('Request: $requestJsonString');

        /*final requestBody = {
          'keel': AESUtil.generateInput(
            timeMillis.toString(),
            jsonEncode(requestJsonString),
          ),
          'deel': AESUtil.getDeelHashKey(timeMillis.toString()),
        };
        debugPrint('requestBody: $requestBody');*/

        final String keel = AESUtil.generateInput(
          timeMillis.toString(),
          jsonEncode(requestJsonString),
        );
        final String deel = AESUtil.getDeelHashKey(timeMillis.toString());

        final requestPojo = RequestPojo(keel: keel, deel: deel);
        debugPrint('requestPojo: ${requestPojo.toJson()}');

        debugPrint("isPreviousRecordPending: ${await ecsProvider.isPreviousRecordPending(ectRow.rch_id, ectRow.ec_no)}");

        await db.insertOrUpdateEcsTrackingService(ecNo: ectRow.ec_no, rchId: ectRow.rch_id, caseNo: ectRow.case_no, mobileId: ectRow.id,
            visitDate: ectDateStr, pregnant: pregStatusSelected ?? 'D', pregnancyTest: pregTestDoneSelected ?? 'N', method: methodStr ?? 'H',
            otherMethod: anyOtherMethodStr, visitNo: visitNoUpdated.toString(), ashaId: ashaID ?? '0', anmId: anmId, villageId: villageID ?? '0',
            pregTestResult: pregTestResultSelected ?? 'N', methodRecdDate: serviceDateStr);

        await db.insertPendWebNic(msg: requestJsonString, sent: 0, mobileId: ectRow.ec_no, rchId: ectRow.rch_id, url: dotenv.env['EC_TRACKING'] ?? '',
            rtype: "2", stateCode: state_code ?? "0", caseNo: int.parse(ectRow.case_no), message: null);

        visitNoUpdated++;


        /*final response = SyncDataEntry(
          context: context,
          syncHandlerInterface: MyHandler(),
          endPoint: '${dotenv.env['EC_TRACKING']}',
          token: await AppUtils.getBearerToken(),
          param2: state_code.toString(),
          requestPojo: requestPojo.toJson(),
        ).requestData();

        AppLogger.d(tag: 'getECTResult', response.toString());

        Navigator.pop(context);*/

        debugPrint('Saved');
      }
    }
  }

  // Callback from child widget
  void _onVillageSelected(String? subCenterId, String? villageCode, String? ashaId) {
    setState(() {
      subCenterID = subCenterId;
      villageID = villageCode;
      ashaID = ashaId;
    });
    debugPrint(
      "✅ Selected → SubCenter: $subCenterID | Village: $villageID | ASHA: $ashaID",
    );
  }

  Widget _buildRadioGroup({required String label, required String groupValue, required List<Map<String, String>> options, required void Function(String?) onChanged,}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Text(label, style: const TextStyle(fontSize: 16))),
        Wrap(
          spacing: 10,
          children: options.map((option) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Radio<String>(
                  value: option['value']!,
                  groupValue: groupValue,
                  onChanged: onChanged,
                ),
                Text(option['label']!),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    const loader = Center(child: CircularProgressIndicator());
    final title = 'ec_tracking_label'.tr();
    final lblSubCenter = 'subcenter'.tr();
    final lblVillage = 'village'.tr();
    final lblAsha = 'lb_ad_asha'.tr();
    final lblYears = 'lb_sbhdr_year'.tr();

    // Create a variable to store the selected value
    final pregStatusValue = ref.watch(pregStatusProvider);
    final pregTestDoneValue = ref.watch(pregTestDoneProvider);
    final pregTestResultValue = ref.watch(pregTestResultProvider);
    final methodValue = ref.watch(methodProvider);

    survey_date = ectRow.survey_date;
    debugPrint('survey_date: $survey_date');

    final today = DateTime.now();
    final twoYearsAgo = today.subtract(Duration(days: 365 * 2));

    // ectFirstDate = DateTime(2020);
    ectFirstDate = DateTime(int.parse(survey_date.substring(0, 4)), int.parse(survey_date.substring(5, 7)), int.parse(survey_date.substring(8)));
    ectLastDate = today;
    serviceDateFirstDate = twoYearsAgo;
    serviceDateLastDate = today;

    // Retrieve the whole object
    // final EctRowModel ectRowModel = ModalRoute.of(context)!.settings.arguments as EctRowModel;

    // Access the model using widget.ectRowModel
    // final ectRow = widget.ectRowModel;

    return Scaffold(
        appBar: AppBarScreen(label: title,),
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                villageListWithCode.isEmpty
                    ? const Center(child: CircularProgressIndicator(),)
                    : SubHeaderAshaScreenNew(
                    subCenter: ectRow.HealthSubFacility_Code,
                    village: ectRow.village,
                    asha: ectRow.asha_id,
                    villageListWithCode: villageListWithCode,
                    callbackFunction: _onVillageSelected
                ),
                BeneficiaryDetails(
                  name: ectRow.name,
                  hname: ectRow.hname,
                  age: ectRow.age,
                  mobile: ectRow.mobile,
                  survey_date: ectRow.survey_date,
                  rchSrNo: ectRow.rchSrNo,
                  rch_id: ectRow.rch_id,
                  visit_no: visitNoUpdated.toString(),
                  healthIdNumber: ectRow.healthIdNumber,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      CustomDateTextField(
                        label: 'lb_vlhl_dov'.tr(),
                        controller: ectDateController,
                        //firstDate: ectFirstDate,
                       // lastDate: ectLastDate,
                      ),
                      SizedBox(height: 4,),
                      CustomTextField(
                        label: 'lb_dashboard_24'.tr(),
                        controller: financialYearController,
                        readOnly: true,
                      ),
                      SizedBox(height: 4,),
                      Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey,
                            ),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: _buildRadioGroup(
                                  label: 'pregnant'.tr(),
                                  groupValue: pregStatusValue,
                                  options: [
                                    {'label': 'Yes', 'value': 'Y'},
                                    {'label': 'No', 'value': 'N'},
                                    {'label': "Don't Know", 'value': 'D'},
                                  ],
                                  onChanged: (val) {
                                    if(val != null) {
                                      ref.read(pregStatusProvider.notifier).state = val;
                                      pregStatusSelected = val;
                                      pregTestDoneSelected = null;
                                      pregTestResultSelected = null;
                                      debugPrint('Pregnant: $val');
                                      ref.read(pregTestDoneProvider.notifier).state = '';
                                      ref.read(pregTestResultProvider.notifier).state = '';
                                      ref.read(methodProvider.notifier).state = '';
                                      methodSelected = '';

                                      methodStr = null;
                                      serviceDateController.clear();
                                      anyOtherMethodController.clear();
                                      serviceDateStr = '';
                                      serviceDateDisplay = '';
                                      anyOtherMethodStr = '';

                                      setState(() {

                                      });
                                    }
                                  }
                              ),
                            ),

                            if(pregStatusSelected != null && (pregStatusSelected == 'Y' || pregStatusSelected == 'D'))
                              Column(
                                children: [
                                  Container(
                                    width: double.infinity,
                                    color: AppColors.groupButtonDialogFocused,
                                    child: _buildRadioGroup(
                                        label: 'pregnancy_test'.tr(),
                                        groupValue: pregTestDoneValue,
                                        options: [
                                          {'label': 'Yes', 'value': 'Y'},
                                          {'label': 'No', 'value': 'N'},
                                        ],
                                        onChanged: (val) {
                                          if(val != null) {
                                            ref.read(pregTestDoneProvider.notifier).state = val;
                                            pregTestDoneSelected = val;
                                            pregTestResultSelected = null;
                                            debugPrint('Pregnant Test Done: $val');

                                            if(val == 'N') {
                                              ref.read(pregTestResultProvider.notifier).state = '';
                                            }
                                            setState(() {

                                            });
                                          }
                                        }
                                    ),
                                  ),
                                  Divider(
                                    height: 2,
                                    color: AppColors.whiteColor,
                                  ),
                                ],
                              ),

                            if(pregTestDoneSelected != null && pregTestDoneSelected!.isNotEmpty && pregTestDoneSelected == 'Y')
                              Column(
                                children: [
                                  Container(
                                    width: double.infinity,
                                    color: AppColors.groupButtonDialogFocused,
                                    child: _buildRadioGroup(
                                        label: 'test_result'.tr(),
                                        groupValue: pregTestResultValue,
                                        options: [
                                          {'label': 'Positive', 'value': 'P'},
                                          {'label': 'Negative', 'value': 'N'},
                                        ],
                                        onChanged: (val) {
                                          if(val != null) {
                                            ref.read(pregTestResultProvider.notifier).state = val;
                                            pregTestResultSelected = val;
                                            debugPrint('Pregnant Test Result: $val');
                                            setState(() {

                                            });
                                          }
                                        }
                                    ),
                                  ),
                                  Divider(
                                    height: 2,
                                    color: AppColors.whiteColor,
                                  ),
                                ],
                              ),

                            if(pregStatusSelected != null && pregStatusSelected == 'N')
                              Column(
                                children: [
                                  Container(
                                    width: double.infinity,
                                    color: AppColors.groupButtonDialogFocused,
                                    child: _buildRadioGroup(
                                        label: 'ppcmethod'.tr(),
                                        groupValue: methodValue,
                                        options: [
                                          {'label': 'Yes', 'value': 'Y'},
                                          {'label': 'No', 'value': 'N'},
                                        ],
                                        onChanged: (val) {
                                          if(val != null) {
                                            ref.read(methodProvider.notifier).state = val;
                                            methodSelected = val;
                                            debugPrint('Method: $val');

                                            if(methodSelected == 'N') {
                                              methodStr = null;
                                              serviceDateController.clear();
                                              anyOtherMethodController.clear();
                                              serviceDateStr = '';
                                              serviceDateDisplay = '';
                                              anyOtherMethodStr = '';
                                            }
                                          }
                                        }
                                    ),
                                  ),
                                  Divider(
                                    height: 2,
                                    color: AppColors.whiteColor,
                                  ),
                                ],
                              ),

                            if(methodSelected != null && methodSelected == 'Y')
                              Column(
                                children: [
                                  Container(
                                    color: AppColors.groupButtonDialogFocused,
                                    padding: EdgeInsets.all(8),
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: 120,
                                          child: Text(
                                            'fplanning'.tr(),
                                            style: TextStyle(
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                        // Expanded so dropdown takes remaining space
                                        Expanded(
                                          child: Container(
                                            color: AppColors.whiteColor,
                                            child: DropdownButtonFormField<String>(
                                              value: methodStr,
                                              hint: Text('select_method'.tr()),
                                              isExpanded: true,
                                              decoration: InputDecoration(
                                                border: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                contentPadding: const EdgeInsets.symmetric(
                                                  horizontal: 10,
                                                  vertical: 5,
                                                ),
                                              ),
                                              onChanged: (val) {
                                                setState(() {
                                                  methodStr = val;
                                                  print("Method Selected: $methodStr");

                                                  serviceDateController.clear();
                                                  anyOtherMethodController.clear();
                                                  serviceDateStr = '';
                                                  serviceDateDisplay = '';
                                                  anyOtherMethodStr = '';
                                                });
                                              },
                                              items: ecsProvider.methodList.map((e) {
                                                final name = e['methodEn'] ?? '';
                                                final methodCode = e['methodCode'] ?? '';

                                                return DropdownMenuItem<String>(
                                                  value: methodCode,
                                                  child: Text(
                                                    "$name ($methodCode)",
                                                    style: AppStyles.normalTextStyle.copyWith(
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                );
                                              }).toList(),
                                              validator: (value) => value == null ? 'Please select Method of Contraception' : null,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Divider(
                                    height: 2,
                                    color: AppColors.whiteColor,
                                  ),
                                ],
                              ),

                            if(methodStr != null && (methodStr == 'C' || methodStr == 'D' || methodStr == 'E' || methodStr == 'F' || methodStr == 'M'))
                              Column(
                                children: [
                                  Container(
                                    color: AppColors.groupButtonDialogFocused,
                                    padding: EdgeInsets.all(4),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: 4,
                                        ),
                                        CustomDateTextField(
                                          label: 'service_date'.tr(),
                                          controller: serviceDateController,
                                        //  firstDate: serviceDateFirstDate,
                                         // lastDate: serviceDateLastDate,
                                        ),
                                        SizedBox(
                                          height: 4,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Divider(
                                    height: 2,
                                    color: AppColors.whiteColor,
                                  ),
                                ],
                              ),

                            if(methodStr != null && methodStr == 'I')
                              Container(
                                color: AppColors.groupButtonDialogFocused,
                                padding: EdgeInsets.all(4),
                                child: Column(
                                  children: [
                                    CustomTextField(
                                      label: 'methodother'.tr(),
                                      controller: anyOtherMethodController,
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12,),
                      SizedBox(
                        width: 200,
                        height: 40,
                        child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.green,
                              foregroundColor: AppColors.whiteColor,
                            ),
                            onPressed: (){
                              _onSave();
                            },
                            child: Text(
                              'save'.tr(),
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16
                              ),
                            )
                        ),
                      ),
                      SizedBox(height: 8,),
                      Container(
                        width: double.infinity,
                        height: 40,
                        padding: const EdgeInsets.all(4),
                        color: AppColors.rchCyanMedium,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'lb_ecsup_rd_tec'.tr(),
                          style: TextStyle(color: AppColors.whiteColor, fontSize: 18),
                        ),
                      ),
                      EctServicesListHeader(),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: ectVisitList.length,
                        itemBuilder: (context, index) {
                          final item = ectVisitList[index];

                          int num= index + 1;
                          String? visit_date = item.read<String?>('visit_date');
                          String? method = item.read<String?>('method');
                          String? pregnant = 'NA';
                          String? pregnant_test = "NA";

                          if(visit_date!.isNotEmpty) {
                            List<String> dates = visit_date.split('-');
                            String year = dates[0];
                            String month = dates[1];
                            String day = dates[2];
                            visit_date = '$day-$month-$year';
                          }
                          else {
                            visit_date = '';
                          }

                          switch(item.read<String?>('pregnant')?.trim().toUpperCase()) {
                            case "Y":
                              pregnant = "Yes";
                            case "N":
                              pregnant = "No";
                            case "D":
                              pregnant = "Dont Know";
                            default:
                              pregnant = pregnant!.trim().isEmpty ? "NA" : pregnant;
                          }

                          switch(item.read<String?>('pregnant_test')?.trim().toUpperCase()) {
                            case "P":
                              pregnant_test = "Positive";
                            case "N":
                              pregnant_test = "Negative";
                            case "D":
                              pregnant_test = "Not Done";
                            default:
                              pregnant_test = pregnant_test!.trim().isEmpty ? "NA" : pregnant_test;
                          }

                          String methodStr = '';

                          if(method == null || method.isEmpty) {
                            methodStr = 'NA';
                          }
                          else {
                            switch (method?.trim().toUpperCase()) {
                              case 'A':
                                methodStr = 'condom'.tr();
                              case 'F':
                                methodStr = 'male_sterilization'.tr();
                              case 'E':
                                methodStr = 'female_sterilization'.tr();
                              case 'D':
                                methodStr = 'iucd_cu_5year'.tr();
                              case 'C':
                                methodStr = 'iucd_cu_10year'.tr();
                              case 'B':
                                methodStr = 'oc_pills'.tr();
                              case 'G':
                                methodStr = 'ec_pills'.tr();
                              case 'I':
                                methodStr = 'any_other_specify'.tr();
                              case 'M':
                                methodStr = 'injectable_mpa'.tr();
                              default:
                                methodStr = 'NA';
                            }
                          }

                          debugPrint('Method: $method - $methodStr');

                          return Column(
                            children: [
                              EctServicesList(
                                  visitNo: "$num",
                                  visitDate: visit_date,
                                  method: methodStr,
                                  pregnancy: pregnant,
                                  pregTestResult: pregnant_test
                              ),
                              // if(index != visits.length - 1)     // Uncomment if want to remove divider from the end of ListView.
                              const Divider(
                                height: 1,
                                color: AppColors.grey,
                                thickness: 1,
                              )
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 16,),
                    ],
                  ),
                )
              ],
            ),
          ),
        )
    );
  }
}
