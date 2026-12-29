import 'package:anmol/screens/ect_due_list_row.dart';
import 'package:anmol/screens/sub_header_year_screen.dart';
import 'package:anmol/screens/tracking_due.dart';
import 'package:anmol/utils/app_colors.dart';
import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import '../db_helper/app_database.dart';
import '../models/ect_row_model.dart';
import '../provider/ecs_provider.dart';
import '../utils/app_bar_screen.dart';
import '../utils/app_utils.dart';

/// Created By Nawab Singh Koli
class EctDueList extends ConsumerStatefulWidget {
  final String? stateCode, stateName, districtCode, distName, healthBlockCode, blockName, healthFacilityType, healthFacilityCode, phcName,
      healthSubFacilityCode, subPhcName, villageCode, villageName, name, talukaCode, talukaName, contactNo, ashaName, ashaId, ruralUrban,
      districtMddsCode, anmId, hprId, gender, healthSubFacilityMapped, totalVillageMapped;

  const EctDueList(this.stateCode, this.stateName, this.districtCode, this.distName, this.healthBlockCode, this.blockName, this.healthFacilityType, this.healthFacilityCode, this.phcName, this.healthSubFacilityCode, this.subPhcName, this.villageCode, this.villageName, this.name, this.talukaCode, this.talukaName, this.contactNo, this.ashaName, this.ashaId, this.ruralUrban, this.districtMddsCode, this.anmId, this.hprId, this.gender, this.healthSubFacilityMapped, this.totalVillageMapped, {super.key});

  @override
  ConsumerState<EctDueList> createState() {
    return _EctDueListState();
  }
}

class _EctDueListState extends ConsumerState<EctDueList> {
  final _formKey = GlobalKey<FormState>();
  List<Map<String, String>> villageListWithCode = [];
  String? appVersion;
  String? subCenterID = '';
  String? villageID = '';
  String? yearID = '';
  late AppDatabase db;
  late EcsProvider ecsProvider;
  int minCount = 0;
  int maxCount = 0;

  late String id, n_id, ec_no, name, hname, age, hage, rchSrNo, address, whose_mobile, religion, caste, bpl, family_planning,
      adhar, hadhar, mobile, rch_id, survey_date, case_no, visit_no, financial_year, child, resources, ex_text2, village,
      HealthSubFacility_Code, subcenter, asha_id, wife_DOB, children_born_male, childern_born_female, pvtg_tagging,
      HBsAg_Test, HBsAg_Date, HBsAg_Result, sent, healthIdNumber, healthId;

  List<QueryRow> ectDueList = [];

  String? get stateCode => widget.stateCode;
  String? get stateName => widget.stateName;

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    ecsProvider = ref.read(ecsProviderProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ecsProvider.loadCounts();

      /*await ecsProvider.getAllSubCentersVillageDets(true);
      await ecsProvider.getAllVillageNames('0', true);*/

      /*final villages = ecsProvider.villagesList.map<Map<String, String>>((v) {
        return {
          "villageName": v['villageName']?.toString() ?? '',
          "villageCode": v['villageCode']?.toString() ?? '',
          "subCenterCode": v['subCenterCode']?.toString() ?? '',
          "subCenterName": v['subCenterName']?.toString() ?? '',
        };
      }).toList();
      if (mounted) {
        setState(() => villageListWithCode = villages);
      }*/

      appVersion = (await AppUtils.getVersionName()).replaceAll('.', '');
      debugPrint("Current App Version: $appVersion");

      ectDueList = await loadEctDueList();
    });
  }

  // Callback from child widget
  void _onVillageSelected(String? subCenterId, String? villageCode, String? year, List<QueryRow> ectDueList) {
    setState(() {
      subCenterID = subCenterId;
      villageID = villageCode;
      yearID = year;
      this.ectDueList = ectDueList;
      minCount = ectDueList.length;
      maxCount = ectDueList.length;
    });

    debugPrint("✅ Selected → SubCenter: $subCenterID | Village: $villageID | Year: $yearID",);
    debugPrint('ectDueList length: ${{ectDueList.length}}');
  }

  Future<List<QueryRow>> loadEctDueList() async {
    List<QueryRow> ectDueList = await ecsProvider.getEctDueList('', '', '');

    setState(() {
      minCount = ectDueList.length;
      maxCount = ectDueList.length;
    });

    return ectDueList;
  }

  @override
  Widget build(BuildContext context) {
    const loader = Center(child: CircularProgressIndicator());
    final title = 'ec_list'.tr;
    final lblSubCenter = 'subcenter'.tr;
    final lblVillage = 'village'.tr;
    final lblAsha = 'lb_ad_asha'.tr;
    final lblYears = 'lb_sbhdr_year'.tr;

    debugPrint("stateCode: $stateCode, stateName: $stateName");

    return Scaffold(
      appBar: AppBarScreen(label: 'Eligible Couple List'),
      body: Column(
        children: [
          Container(
            child: SubHeaderYearScreen(
              subCenter: 'Sub Center',
              village: 'Village',
              years: 'Reg. Year',
              mode: 2,
              // villageListWithCode: villageListWithCode,
              callbackFunction: _onVillageSelected,
            ),
          ),
          /*Container(
            child: *//*villageListWithCode.isEmpty ? loader : *//*SubHeaderYearScreen(
              subCenter: 'Sub Center',
              village: 'Village',
              years: 'Reg. Year',
              villageListWithCode: villageListWithCode,
              callbackFunction: callback,
            ),
          ),*/
          Container(
            width: double.infinity,
            height: 80,
            color: AppColors.colorGray,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                // Search Field
                /*TextFormField(
                  controller: searchController,
                  maxLength: 20,
                  maxLines: 1,
                  decoration: InputDecoration(
                    labelText: 'Search by Name, Mobile No., RCH ID',
                    labelStyle: TextStyle(color: AppColors.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.red, width: 1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.red, width: 1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    suffixIcon: Icon(Icons.search, color: Colors.white, size: 40,)
                  ),
                  onTap: () {
                    print('Search for: ${searchController.text.toString()}');
                  },
                ),*/
                TextField(
                  controller: searchController,
                  maxLength: 20,
                  maxLines: 1,
                  decoration: InputDecoration(
                    labelText: 'Search by Name, Mobile No., RCH ID',
                    labelStyle: TextStyle(color: AppColors.black),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    suffixIcon: IconButton(
                      onPressed: () async {
                        String search = searchController.text.trim().toString();
                        debugPrint("search: $search");
                        if(search.isNotEmpty) {
                          ectDueList = await ecsProvider.getAllEcsListCustom(search);
                          minCount = ectDueList.length;
                          maxCount = ectDueList.length;
                          debugPrint("ectDueList length: ${ectDueList.length}");
                          setState(() { });
                        }
                        else {
                          AppUtils.showAlertDialog(context, 'Alert!', 'Please enter Name, Mobile No. or RCH ID to search the beneficiary');
                        }
                      },
                      icon: const Icon(Icons.search, color: Colors.white, size: 30,)
                    )
                    /*suffixIcon: InkWell(
                      onTap: () async {
                        String search = searchController.text.toString();
                        debugPrint("search: $search");
                        if(search != null && search.isNotEmpty) {
                          ectDueList = await ecsProvider.getAllEcsListCustom(search);
                          minCount = ectDueList.length;
                          maxCount = ectDueList.length;
                          debugPrint("ectDueList length: ${ectDueList.length}");
                          setState(() {

                          });
                        }
                        else {
                          AppUtils.showNoSimMessage(context, 'Alert!', 'Please enter Name, Mobile No. or RCH ID to search the beneficiary');
                        }
                      },
                      child: Icon(Icons.search, color: Colors.white, size: 30,)
                    )*/
                  ),
                )
              ],
            ),
          ),
          Container(
            width: double.infinity,
            height: 40,
            color: AppColors.totalRecordColor,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 8,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    alignment: Alignment.centerLeft,
                    child: Text('Total $minCount of $maxCount record')
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: InkWell(
                    onTap: () async {
                      ectDueList = await ecsProvider.getAllEcsListA2Z(subCenterID, villageID, yearID);
                      minCount = ectDueList.length;
                      maxCount = ectDueList.length;
                      debugPrint("ectDueList length: ${ectDueList.length}");
                      setState(() { });
                    },
                    child: Container(
                        margin: const EdgeInsets.all(4),
                        color: AppColors.yellow,
                        child: Image.asset('assets/images/atoz.png')
                        // child: Icon(Icons.abc),
                    ),
                  )
                )
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: ectDueList.length,
              itemBuilder: (context, index) {
                final item = ectDueList[index];

                id = item.read<String?>('id') ?? '';
                n_id = item.read<String?>('_id') ?? '';
                ec_no = item.read<String?>('ec_no') ?? '';
                name = item.read<String?>('name') ?? '';
                hname = item.read<String?>('hname') ?? '';
                age = item.read<String?>('age') ?? '';
                hage = item.read<String?>('hage') ?? '';
                rchSrNo = item.read<String?>('rchSrNo') ?? '';
                address = item.read<String?>('address') ?? '';
                whose_mobile = item.read<String?>('whose_mobile') ?? '';
                religion = item.read<String?>('religion') ?? '';
                caste = item.read<String?>('caste') ?? '';
                bpl = item.read<String?>('bpl') ?? '';
                family_planning = item.read<String?>('family_planning') ?? '';
                adhar = item.read<String?>('adhar') ?? '';
                hadhar = item.read<String?>('hadhar') ?? '';
                mobile = item.read<String?>('mobile') ?? '';
                rch_id = item.read<String?>('rch_id') ?? '';
                survey_date = item.read<String?>('survey_date') ?? '';
                case_no = item.read<String?>('case_no') ?? '';
                visit_no = item.read<String?>('visit_no') ?? '';
                financial_year = item.read<String?>('financial_year') ?? '';
                child = item.read<String?>('child') ?? '';
                resources = item.read<String?>('resources') ?? '';
                ex_text2 = item.read<String?>('ex_text2') ?? '';
                village = item.read<String?>('village') ?? '';
                HealthSubFacility_Code = item.read<String?>('HealthSubFacility_Code') ?? '';
                subcenter = item.read<String?>('subcenter') ?? '';
                asha_id = item.read<String?>('asha_id') ?? '';
                wife_DOB = item.read<String?>('Wife_DOB') ?? '';
                children_born_male = item.read<String?>('children_born_male') ?? '';
                childern_born_female = item.read<String?>('childern_born_female') ?? '';
                pvtg_tagging = item.read<String?>('pvtg_tagging') ?? '';
                HBsAg_Test = item.read<String?>('HBsAg_Test') ?? '';
                HBsAg_Date = item.read<String?>('HBsAg_Date') ?? '';
                HBsAg_Result = item.read<String?>('HBsAg_Result') ?? '';
                sent = item.read<String?>('sent') ?? '';
                healthIdNumber = item.read<String?>('HealthIdNumber') ?? 'Not Available';
                healthId = item.read<String?>('HealthId') ?? '';

                return InkWell(
                  onTap: () {
                    final item = ectDueList[index];
                    // print('index tapped: $index');

                    String id = item.read<String?>('id') ?? '';
                    String n_id = item.read<String?>('_id') ?? '';
                    String ec_no = item.read<String?>('ec_no') ?? '';
                    String name = item.read<String?>('name') ?? '';
                    String hname = item.read<String?>('hname') ?? '';
                    String age = item.read<String?>('age') ?? '';
                    String hage = item.read<String?>('hage') ?? '';
                    String rchSrNo = item.read<String?>('rchSrNo') ?? '';
                    String address = item.read<String?>('address') ?? '';
                    String whose_mobile = item.read<String?>('whose_mobile') ?? '';
                    String religion = item.read<String?>('religion') ?? '';
                    String caste = item.read<String?>('caste') ?? '';
                    String bpl = item.read<String?>('bpl') ?? '';
                    String family_planning = item.read<String?>('family_planning') ?? '';
                    String adhar = item.read<String?>('adhar') ?? '';
                    String hadhar = item.read<String?>('hadhar') ?? '';
                    String mobile = item.read<String?>('mobile') ?? '';
                    String rch_id = item.read<String?>('rch_id') ?? '';
                    String survey_date = item.read<String?>('survey_date') ?? '';
                    String case_no = item.read<String?>('case_no') ?? '';
                    String visit_no = item.read<String?>('visit_no') ?? '';
                    String financial_year = item.read<String?>('financial_year') ?? '';
                    String child = item.read<String?>('child') ?? '';
                    String resources = item.read<String?>('resources') ?? '';
                    String ex_text2 = item.read<String?>('ex_text2') ?? '';
                    String village = item.read<String?>('village') ?? '';
                    String HealthSubFacility_Code = item.read<String?>('HealthSubFacility_Code') ?? '';
                    String subcenter = item.read<String?>('subcenter') ?? '';
                    String asha_id = item.read<String?>('asha_id') ?? '';
                    String wife_DOB = item.read<String?>('Wife_DOB') ?? '';
                    String children_born_male = item.read<String?>('children_born_male') ?? '';
                    String childern_born_female = item.read<String?>('childern_born_female') ?? '';
                    String pvtg_tagging = item.read<String?>('pvtg_tagging') ?? '';
                    String HBsAg_Test = item.read<String?>('HBsAg_Test') ?? '';
                    String HBsAg_Date = item.read<String?>('HBsAg_Date') ?? '';
                    String HBsAg_Result = item.read<String?>('HBsAg_Result') ?? '';
                    String sent = item.read<String?>('sent') ?? '';
                    String healthIdNumber = item.read<String?>('HealthIdNumber') ?? 'Not Available';
                    String healthId = item.read<String?>('HealthId') ?? '';

                    final ectRowModel = EctRowModel(id: id, n_id: n_id, ec_no: ec_no, name: name, hname: hname, age: age, hage: hage,
                        rchSrNo: rchSrNo, address: address, whose_mobile: whose_mobile, religion: religion, caste: caste, bpl: bpl,
                        family_planning: family_planning, adhar: adhar, hadhar: hadhar, mobile: mobile, rch_id: rch_id,
                        survey_date: survey_date, case_no: case_no, visit_no: visit_no, financial_year: financial_year, child: child,
                        resources: resources, ex_text2: ex_text2, village: village, HealthSubFacility_Code: HealthSubFacility_Code,
                        subcenter: subcenter, asha_id: asha_id, wife_DOB: wife_DOB, children_born_male: children_born_male,
                        childern_born_female: childern_born_female, pvtg_tagging: pvtg_tagging, HBsAg_Test: HBsAg_Test, HBsAg_Date: HBsAg_Date,
                        HBsAg_Result: HBsAg_Result, sent: sent, healthIdNumber: healthIdNumber, healthId: healthId);

                    debugPrint('$id → $n_id → $ec_no → $name → $hname → $mobile → $rch_id → $survey_date → $case_no → $visit_no → $child → '
                        '$resources → $ex_text2 → $sent → $healthId → $healthIdNumber → $village → $asha_id → $financial_year → $wife_DOB');
                    debugPrint("✅ Selected → SubCenter: $subCenterID | Village: $villageID | Year: $yearID",);

                    Navigator.push(context, MaterialPageRoute(builder: (context) => TrackingDue(ectRowModel: ectRowModel,)));

                  },
                  child: Column(
                    children: [
                      EctDueListRow(index: index, id: id, n_id: n_id, ec_no: ec_no, name: name, hname: hname, age: age, hage: hage,
                          rchSrNo: rchSrNo, address: address, whose_mobile: whose_mobile, religion: religion, caste: caste, bpl: bpl,
                          family_planning: family_planning, adhar: adhar, hadhar: hadhar, mobile: mobile, rch_id: rch_id,
                          survey_date: survey_date, case_no: case_no, visit_no: visit_no, financial_year: financial_year, child: child,
                          resources: resources, ex_text2: ex_text2, village: village, HealthSubFacility_Code: HealthSubFacility_Code,
                          subcenter: subcenter, asha_id: asha_id, wife_DOB: wife_DOB, children_born_male: children_born_male,
                          childern_born_female: childern_born_female, pvtg_tagging: pvtg_tagging, HBsAg_Test: HBsAg_Test,
                          HBsAg_Date: HBsAg_Date, HBsAg_Result: HBsAg_Result, sent: sent, healthIdNumber: healthIdNumber, healthId: healthId),
                      const Divider(
                        height: 1,
                        color: AppColors.grey,
                        thickness: 1,
                      )
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
