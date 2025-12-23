import 'package:anmol/abstract/sync_request.dart';

/// Created By Nawab Singh Koli
class EctVisitRequestPojo implements SyncRequest {

  final int? state_code;
  final int? district_code;
  final String? rural_urban;
  final int? health_block_code;
  final String? taluka_code;
  final int? health_facility_type;
  final int? health_facility_code;
  final int? health_sub_facility_code;
  final int? village_code;
  final String? financial_yr;
  final int? financial_year;
  final String? registration_no;   // String -> safe
  final String? visit_date;
  final int? visit_no;
  final String? method;
  final String? other;
  final String? pregnant;
  final String? pregnant_test;
  final int? anm_id;
  final int? asha_id;
  final int? case_no;
  final String? ip_address;
  final int? created_by;
  final String? mobile_id;         // ← FIXED
  final int? source_id;
  final String? method_recd_date;


  EctVisitRequestPojo({
    this.state_code,
    this.district_code,
    this.rural_urban,
    this.health_block_code,
    this.taluka_code,
    this.health_facility_type,
    this.health_facility_code,
    this.health_sub_facility_code,
    this.village_code,
    this.financial_yr,
    this.financial_year,
    this.registration_no,
    this.visit_date,
    this.visit_no,
    this.method,
    this.other,
    this.pregnant,
    this.pregnant_test,
    this.anm_id,
    this.asha_id,
    this.case_no,
    this.ip_address,
    this.created_by,
    this.mobile_id,
    this.source_id,
    this.method_recd_date,
  });

  factory EctVisitRequestPojo.fromJson(Map<String, dynamic> json) {
    return EctVisitRequestPojo(
      state_code: json['state_code'],
      district_code: json['district_code'],
      rural_urban: json['rural_urban'],
      health_block_code: json['health_block_code'],
      taluka_code: json['taluka_code'],
      health_facility_type: json['health_facility_type'],
      health_facility_code: json['health_facility_code'],
      health_sub_facility_code: json['health_sub_facility_code'],
      village_code: json['village_code'],
      financial_yr: json['financial_yr'],
      financial_year: json['financial_year'],
      registration_no: json['registration_no']?.toString(),
      visit_date: json['visit_date'],
      visit_no: json['visit_no'],
      method: json['method'],
      other: json['other'] ?? "",
      pregnant: json['pregnant'],
      pregnant_test: json['pregnant_test'] ?? "",
      anm_id: json['anm_id'],
      asha_id: json['asha_id'],
      case_no: json['case_no'],
      ip_address: json['ip_address'] ?? "",
      created_by: json['created_by'],
      mobile_id: json['mobile_id']?.toString(),
      source_id: json['source_id'],
      method_recd_date: json['method_recd_date'] ?? "",
    );
  }

  @override
  Map<String, dynamic> toJson() => toMap();

  @override
  Map<String, dynamic> toMap() => {
    "state_code": state_code,
    "district_code": district_code,
    "rural_urban": rural_urban,
    "health_block_code": health_block_code,
    "taluka_code": taluka_code,
    "health_facility_type": health_facility_type,
    "health_facility_code": health_facility_code,
    "health_sub_facility_code": health_sub_facility_code,
    "village_code": village_code,
    "financial_yr": financial_yr,
    "financial_year": financial_year,
    "registration_no": registration_no,
    "visit_date": visit_date,
    "visit_no": visit_no,
    "method": method,
    "other": other ?? "",
    "pregnant": pregnant,
    "pregnant_test": pregnant_test ?? "",
    "anm_id": anm_id,
    "asha_id": asha_id,
    "case_no": case_no,
    "ip_address": ip_address ?? "",
    "created_by": created_by,
    "mobile_id": mobile_id,
    "source_id": source_id,
    "method_recd_date": method_recd_date ?? "",
  }..removeWhere((key, value) => value == null);

}
