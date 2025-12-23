import 'package:anmol/utils/app_colors.dart';
import 'package:anmol/utils/app_styles.dart';
import 'package:anmol/utils/app_utils.dart';
import 'package:anmol/utils/profile_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';

/// Created By Nawab Singh Koli
class BeneficiaryDetails extends ConsumerStatefulWidget {
  final String name, hname, age, mobile, survey_date, rchSrNo, rch_id, visit_no, healthIdNumber;

  const BeneficiaryDetails({
    super.key,
    required this.name,
    required this.hname,
    required this.age,
    required this.mobile,
    required this.survey_date,
    required this.rchSrNo,
    required this.rch_id,
    required this.visit_no,
    required this.healthIdNumber
  });

  @override
  ConsumerState<BeneficiaryDetails> createState() {
    return _BeneficiaryDetailsState();
  }
}

class _BeneficiaryDetailsState extends ConsumerState<BeneficiaryDetails> {
  String get name => widget.name;
  String get hname => widget.hname;
  String get age => widget.age;
  String get mobile => widget.mobile;
  String get survey_date => widget.survey_date;
  String get rchSrNo => widget.rchSrNo;
  String get rch_id => widget.rch_id;
  String get visit_no => widget.visit_no;
  String get healthIdNumber => widget.healthIdNumber;

  String visitText = '';

  @override
  Widget build(BuildContext context) {

    if(visit_no.isNotEmpty) {
      if (int.parse(visit_no) > 0) {
        visitText =
        "${StringTranslateExtension('lb_ecsup_lvisit').tr()} \n${AppUtils
            .strToDate(survey_date)}";
      }
      else {
        visitText =
        "${StringTranslateExtension('lb_lcae_rd').tr()} \n${AppUtils.strToDate(
            survey_date)}";
      }
    }
    else {
      visitText =
      "${StringTranslateExtension('lb_lcae_rd').tr()} \n${AppUtils.strToDate(
          survey_date)}";
    }

    /*flex: 1,    // lb_ecsup_lvisit
    child: Text(
    "${StringTranslateExtension('lb_lcae_rd').tr()} \n${AppUtils.strToDate(survey_date)}",*/

    return Container(
      color: AppColors.groupButtonDialogFocused,
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    /*Expanded(
                        flex: 1,
                        child: ProfileImage(
                          imageFile: null,
                          imageBytes: null,
                          radius: 15,
                          placeholderSvgPath: 'assets/images/user.svg',
                          borderColor: Colors.black,
                        )
                    ),
                    SizedBox(width: 5,),*/
                    Expanded(
                      flex: 10,
                      child: Text(
                        // "Beneficiary Name",
                        "$name W/O $hname",
                        style: AppStyles.headingTextStyle.copyWith(
                          fontSize: 14
                        ),
                      ),
                    ),
                  ],
                )
              ),
              SizedBox(
                height: 4,
              ),
              SizedBox(
                width: double.infinity,
                child: Row(
                  children: [
                    Expanded(
                        flex: 10,
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      "${StringTranslateExtension('mobile_1').tr()} \n$mobile",
                                      style: AppStyles.textSize_12,
                                    )
                                  ),
                                  VerticalDivider(width: 2,),
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      "${StringTranslateExtension('age_1').tr()} $age Yrs",
                                      style: AppStyles.textSize_12,
                                    )
                                  ),
                                  VerticalDivider(width: 2,),
                                  Expanded(
                                    flex: 1,    // lb_ecsup_lvisit
                                    child: Text(
                                      "$visitText",
                                      style: AppStyles.textSize_12,
                                    )
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 5,),
                            SizedBox(
                              width: double.infinity,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      "${StringTranslateExtension('sr_no_1').tr()} $rchSrNo",
                                      style: AppStyles.textSize_12,
                                    ),
                                  ),
                                  VerticalDivider(width: 2,),
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      "${StringTranslateExtension('rch_id').tr()} $rch_id",
                                      style: AppStyles.textSize_12,
                                    )
                                  ),
                                  VerticalDivider(width: 2,),
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      "${StringTranslateExtension('lb_av_visitno').tr()} $visit_no",
                                      style: AppStyles.textSize_12,
                                    )
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 5,),
                            SizedBox(
                              width: double.infinity,
                              child: Text(
                                "${StringTranslateExtension('abha_no').tr()} $healthIdNumber",
                                style: AppStyles.textSize_12,
                              ),
                            ),
                          ],
                        )
                    ),
                    Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.call_outlined,
                                color: Colors.black,
                              ),
                              onPressed: () {
                                AppUtils.dialNumber(context, mobile);
                              },
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.message_outlined,
                                color: Colors.black,
                              ),
                              onPressed: () {
                                AppUtils.shareDetails(context, 'body', 'subject');
                              },
                            ),
                          ],
                        )
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
