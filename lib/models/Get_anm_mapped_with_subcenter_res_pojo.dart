class GetAnmMappedWithSubCenterResPojo {
  bool? status;
  String? statusCode;
  String? message;
  Data? data;

  GetAnmMappedWithSubCenterResPojo({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory GetAnmMappedWithSubCenterResPojo.fromJson(Map<String, dynamic> json) {
    return GetAnmMappedWithSubCenterResPojo(
      status: json['status'],
      statusCode: json['status_code'],
      message: json['message'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "status_code": statusCode,
      "message": message,
      "data": data?.toJson(),
    };
  }
}

class Data {
  List<SubcentreDetail>? subcentreDetail;
  List<AshaDetail>? ashaDetail;

  Data({
    this.subcentreDetail,
    this.ashaDetail,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      subcentreDetail: (json['Subcentre_Detail'] as List?)
          ?.map((e) => SubcentreDetail.fromJson(e))
          .toList(),
      ashaDetail: (json['Asha_Detail'] as List?)
          ?.map((e) => AshaDetail.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "Subcentre_Detail": subcentreDetail?.map((e) => e.toJson()).toList(),
      "Asha_Detail": ashaDetail?.map((e) => e.toJson()).toList(),
    };
  }
}

class AshaDetail {
  String? subCentreCode;
  String? ashaName;
  String? ashaMob;
  String? ashaCode;

  AshaDetail({
    this.subCentreCode,
    this.ashaName,
    this.ashaMob,
    this.ashaCode,
  });

  factory AshaDetail.fromJson(Map<String, dynamic> json) {
    return AshaDetail(
      subCentreCode: json['SubCentre_Code'],
      ashaName: json['Asha_name'],
      ashaMob: json['Asha_Mob'],
      ashaCode: json['Asha_Code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "SubCentre_Code": subCentreCode,
      "Asha_name": ashaName,
      "Asha_Mob": ashaMob,
      "Asha_Code": ashaCode,
    };
  }
}

class SubcentreDetail {
  String? anmId;
  String? stateCode;
  String? districtCode;
  String? districtName;
  String? talukaCode;
  String? talukaName;
  String? healthBlockCode;
  String? healthBlockName;
  String? facilityCode;
  String? facilityName;
  String? facilityType;
  String? subCentreCode;
  String? subCentreName;

  SubcentreDetail({
    this.anmId,
    this.stateCode,
    this.districtCode,
    this.districtName,
    this.talukaCode,
    this.talukaName,
    this.healthBlockCode,
    this.healthBlockName,
    this.facilityCode,
    this.facilityName,
    this.facilityType,
    this.subCentreCode,
    this.subCentreName,
  });

  factory SubcentreDetail.fromJson(Map<String, dynamic> json) {
    return SubcentreDetail(
      anmId: json['ANM_Id'],
      stateCode: json['state_code'],
      districtCode: json['District_Code'],
      districtName: json['District_Name'],
      talukaCode: json['Taluka_Code'],
      talukaName: json['Taluka_Name'],
      healthBlockCode: json['HealthBlock_Code'],
      healthBlockName: json['HealthBlock_Name'],
      facilityCode: json['Facility_Code'],
      facilityName: json['Facility_Name'],
      facilityType: json['Facility_Type'],
      subCentreCode: json['SubCentre_Code'],
      subCentreName: json['SubCentre_Name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "ANM_Id": anmId,
      "state_code": stateCode,
      "District_Code": districtCode,
      "District_Name": districtName,
      "Taluka_Code": talukaCode,
      "Taluka_Name": talukaName,
      "HealthBlock_Code": healthBlockCode,
      "HealthBlock_Name": healthBlockName,
      "Facility_Code": facilityCode,
      "Facility_Name": facilityName,
      "Facility_Type": facilityType,
      "SubCentre_Code": subCentreCode,
      "SubCentre_Name": subCentreName,
    };
  }
}