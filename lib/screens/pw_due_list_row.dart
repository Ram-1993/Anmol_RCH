import 'package:anmol/utils/app_colors.dart';
import 'package:anmol/utils/app_utils.dart';
import 'package:flutter/material.dart';

/// Created By Nawab Singh Koli
class PwDueListRow extends StatelessWidget {
  final int index;

  final String id, n_id, ec_no, name, hname, age, hage, rchSrNo, address, whose_mobile, religion, caste, bpl, family_planning,
      adhar, hadhar, mobile, rch_id, survey_date, case_no, visit_no, financial_year, child, resources, ex_text2, village,
      HealthSubFacility_Code, subcenter, asha_id, wife_DOB, children_born_male, childern_born_female, pvtg_tagging,
      HBsAg_Test, HBsAg_Date, HBsAg_Result, sent, healthIdNumber, healthId,jsy;

  const PwDueListRow({
    super.key,
    required this.index,
    required this.id,
    required this.n_id,
    required this.ec_no,
    required this.name,
    required this.hname,
    required this.age,
    required this.hage,
    required this.rchSrNo,
    required this.address,
    required this.whose_mobile,
    required this.religion,
    required this.caste,
    required this.bpl,
    required this.family_planning,
    required this.adhar,
    required this.hadhar,
    required this.mobile,
    required this.rch_id,
    required this.survey_date,
    required this.case_no,
    required this.visit_no,
    required this.financial_year,
    required this.child,
    required this.resources,
    required this.ex_text2,
    required this.village,
    required this.HealthSubFacility_Code,
    required this.subcenter,
    required this.asha_id,
    required this.wife_DOB,
    required this.children_born_male,
    required this.childern_born_female,
    required this.pvtg_tagging,
    required this.HBsAg_Test,
    required this.HBsAg_Date,
    required this.HBsAg_Result,
    required this.sent,
    required this.healthIdNumber,
    required this.healthId,
    required this.jsy
  });

  @override
  Widget build(BuildContext context) {

    String imagePath;
    String tvText = "";

    imagePath = 'assets/images/tick.png';

    // if (ec_no != null /* && isRecordRejected(coNo)*/) {
    /*if (ec_no != null) {
      imagePath = 'assets/images/rejected.png';
    }
    else if (rch_id == null || (sent != null && sent == "0")) {
      imagePath = 'assets/images/pending.png';

      if (rch_id == null || rch_id == "0") {
        tvText = "RCH ID: Awaited"; // equivalent of lb_av_rchid + id_awaited
      } else {
        tvText = "RCH ID: $rch_id"; // equivalent of lb_cml_rchid + DBAdapter.strtodate
      }
    }
    else {
      imagePath = 'assets/images/tick.png';
    }*/

    Color color;
    if(visit_no == '' || visit_no == '0') {
      color = AppColors.layoutLiteBackground;
    }
    else {
      color = AppColors.whiteColor;
    }

    return Container(
      // margin: const EdgeInsets.all(4),
      color: AppColors.whiteColor,
      child: Container(
        height: 140,
        color: color,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Container(
                // height: 20,
                color: AppColors.offWhite,
                child: Center(child: Text('${index + 1}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)),
              )
            ),
            Container(
              width: 2,
              // height: 20,
              color: AppColors.clrNewGreen,
            ),
            Expanded(
              flex: 15,
              child: Container(
                // height: 20,
                color: AppColors.offWhite,
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Container(
                        width: 50,
                        height: 50,
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/nurse.png'),
                            fit: BoxFit.cover
                          )
                        ),
                        // child: Image.asset('assets/images/nurse.png'),
                        /*child: CircleAvatar(
                          child: Image.asset('assets/images/nurse.png'),
                        ),*/
                      )
                    ),
                    Expanded(
                      flex: 9,
                      child: Container(
                        // color: AppColors.groupButtonDialogFocused,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$name W/O $hname',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                            Row(
                              children: [
                                const Icon(Icons.phone_android, size: 14,),
                                const SizedBox(width: 5,),
                                Text('Mobile: $mobile', style: const TextStyle(fontSize: 12),)
                              ],
                            ),
                            const Divider(color: Colors.grey, thickness: 1),
                            Row(
                              children: [
                                Expanded(
                                  flex: 8,
                                  child: Text('RCH ID: $rch_id', style: TextStyle(fontSize: 12),),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Image.asset(
                                    // 'assets/images/tick.png',
                                    imagePath,
                                    width: 15,
                                    height: 15,
                                  ),
                                )
                              ],
                            ),
                            Text('ABHA No.: $healthIdNumber', style: TextStyle(fontSize: 12)),
                            Text('Pregnancy No.: $case_no', style: TextStyle(fontSize: 12)),
                            Text('Reg. Date: ${AppUtils.strToDate(ex_text2)}', style: TextStyle(fontSize: 12))
                          ],
                        ),
                      )
                    )
                  ],
                ),
              )
            ),
            /*Container(
              width: 2,
              // height: 20,
              color: AppColors.clrNewGreen,
            ),*/
            Expanded(
              flex: 3,
              child: Container(
                // height: 20,
                margin: const EdgeInsets.all(4),
                color: AppColors.offWhite,
                child: Container(
                  margin: const EdgeInsets.all(1),
                  // color: AppColors.clrNewGreen,
                  decoration: BoxDecoration(
                    color: AppColors.clrNewGreen,
                    border: Border.all(
                      color: AppColors.clrNewGreen,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(2, 4),
                      ),
                    ],
                  ),
                  child: Container(
                    margin: const EdgeInsets.all(1),
                    color: AppColors.whiteColor,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 12,
                          child: Center(
                            child: Text('$visit_no', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                          )
                        ),
                        Expanded(
                          flex: 8,
                          child: Container(
                            color: AppColors.totalRecordColor,
                            alignment: Alignment.center,
                            child: const Text('Visits', style: TextStyle(fontSize: 14),)
                          )
                        )
                      ],
                    ),
                  ),
                ),
              )
            ),
          ],
        ),
      ),
    );
  }
}
