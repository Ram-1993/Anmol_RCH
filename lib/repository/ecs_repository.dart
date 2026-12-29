import 'package:drift/drift.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:path/path.dart';
import '../db_helper/app_database.dart';

class EcsRepository {
  final AppDatabase db;

  EcsRepository(this.db);

  Future<int> getTotalRegisteredEC() async {
    final query = db.selectOnly(db.ecs)
      ..addColumns([db.ecs.id.count()]);
    final result = await query.getSingle();
    return result.read(db.ecs.id.count()) ?? 0;
  }

  Future<int> getECRecount() async {
    final query = await db
        .customSelect(
          '''
     SELECT count(*) as cnt FROM ecs WHERE ex_text5 is NOT 0 AND (pregnant = 'S'  or (julianday('now')-julianday(lmp)) >323)  
     AND Deleted_From_Server= '0' AND Entry_Type != 1
      ''',
          readsFrom: {db.ecs},
        )
        .getSingle();
    // Drift returns all columns as Strings by default, so parse safely
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  Future<int> getAllEcsListAlpha() async {
    final query = await db
        .customSelect(
          '''
    SELECT COUNT(*) as cnt FROM (
      SELECT DISTINCT p.sent, n.HealthIdNumber, n.HealthId, e.*, e.ec_no _id
      FROM ecs e
      LEFT OUTER JOIN pend_web_nic p ON (e.ec_no = p.mobile_id)
      LEFT OUTER JOIN t_ndhmservice n ON (e.id = n._id)
      WHERE ((e.pregnant = 'N' OR e.pregnant = 'D') AND e.Deleted_From_Server = '0')
      GROUP BY e.rch_id, p.mobile_id
      ORDER BY e.name
    ) sub
    ''',
          readsFrom: {db.ecs, db.pendWebNic, db.tNdhmservice},
        )
        .getSingle();
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  Future<int> getPregCount() async {
    final query = await db
        .customSelect(
          '''
 SELECT count(*) as cnt FROM ecs WHERE (pregnant = 'Y' and pregRegstatus = 0 AND Deleted_From_Server= '0' 
 AND Entry_Type !='1') AND (survey_date NOT NULL AND survey_date <> '' AND (Date(survey_date) >= ((substr(Date('now'), 0, 
 instr(Date('now'),'-')) - 2) || '-04-01'))) AND nullif(ex_text3,'0') is null
    ''',
          readsFrom: {db.ecs},
        )
        .getSingle();
    // Drift returns all columns as Strings by default, so parse safely
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  Future<int> getAncCountNew() async {
    final query = await db
        .customSelect(
          '''
   SELECT count(*) as cnt FROM (SELECT p.sent,e.* from preg_reg e LEFT OUTER JOIN pend_web_nic p ON e._id=p.mobile_id where (e.mstate='false' or e.mstate='0' or e.mstate is null)
   and (e.miscarriage='false' or e.miscarriage='0' or e.miscarriage is null) and e.anc_checkup < 12 and e.dstate = 0 GROUP BY  e.mcts_id,e.case_no,p.mobile_id) a
   INNER JOIN (SELECT mcts_id,max(case_no) case_no from preg_reg GROUP BY  mcts_id) b on a.mcts_id=b.mcts_id and a.case_no=b.case_no
    ''',
          readsFrom: {db.pregRegs, db.pendWebNic},
        )
        .getSingle();
    // Drift returns all columns as Strings by default, so parse safely
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  Future<int> getDeliveryCount() async {
    final query = await db
        .customSelect(
          '''
   SELECT count(*) as cnt FROM  (SELECT d.live_birth, d.still_birth, d.rch_id, p.sent,e.* from preg_reg e LEFT OUTER JOIN pend_web_nic p ON (e._id=p.mobile_id) LEFT OUTER JOIN delivery d ON (e._id=d.mobile_id)
   where ((e.dob is null and e.dstate is 1) OR ((d.still_birth IS NULL or d.live_birth IS NULL OR d.still_birth = '' OR d.live_birth = '') and e.dob is NOT NULL and e.crch_id is NULL))
   GROUP BY  e.mcts_id,p.mobile_id ) a inner join (SELECT mcts_id,max(case_no) case_no from preg_reg GROUP BY  mcts_id) b 
   on a.mcts_id=b.mcts_id and a.case_no=b.case_no
    ''',
          readsFrom: {db.pregRegs, db.pendWebNic},
        )
        .getSingle();
    // Drift returns all columns as Strings by default, so parse safely
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  Future<int> getPncCountNew() async {
    final query = await db
        .customSelect(
          '''
  SELECT count(*) as cnt FROM (SELECT p.sent,e.* from preg_reg e LEFT OUTER JOIN pend_web_nic p
 ON e.mcts_id=p.rch_id where  e.dstate is 1 and e.dob is not null and e.lmp is not null and (julianday('now') - julianday(e.dob) < 731) and (e.mstate='false' or e.mstate='0' or e.mstate is null) and e.mcts_id != '' and e.pnc_checkup < 7
 and e.Deleted_From_Server <> 1 GROUP BY e._id, e.mcts_id, e.case_no) a inner join
 (SELECT mcts_id,max(case_no) case_no from preg_reg GROUP BY  mcts_id) b on a.mcts_id=b.mcts_id and a.case_no=b.case_no
    ''',
          readsFrom: {db.pregRegs, db.pendWebNic},
        )
        .getSingle();
    // Drift returns all columns as Strings by default, so parse safely
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  Future<int> getAllInfantListAlpha() async {
    final query = await db
        .customSelect(
          '''
    SELECT COUNT(*) AS cnt
FROM preg_reg e
LEFT OUTER JOIN delivery d ON (e._id = d.mobile_id)
WHERE 
    (d.still_birth IS NOT NULL AND d.live_birth IS NOT NULL)
    AND (d.still_birth != '' AND d.live_birth != '')
    AND (d.live_birth > 0)
    AND e.dob IS NOT NULL
    AND e.crch_id IS NULL
    AND e.csex IS NULL
    AND (e.mcts_id != 0 AND e.mcts_id != '');  
      ''',
          readsFrom: {db.pregRegs, db.pendWebNic},
        )
        .getSingle();
    // Drift returns all columns as Strings by default, so parse safely
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  Future<int> getChildPncCountNew() async {
    final query = await db
        .customSelect(
          '''
    SELECT COUNT(*) AS cnt
FROM (SELECT _id, asha_id, crch_id, name, ec_no, mobile, hname, dob, 
           pnc_checkup, infant_no, child_mcts, ex_text1, Deleted_From_Server,
           csex, pw.sent
    FROM preg_reg
    LEFT OUTER JOIN pend_web_nic pw ON crch_id = pw.rch_id
    WHERE dstate = 1
      AND (julianday('now') - julianday(dob) < 731)
      AND dob IS NOT NULL
      AND csex IS NOT NULL
      AND (mcts_id != 0 AND mcts_id != '')
      AND (ex_text1 IS NULL OR ex_text1 < 7)
      AND (cstate = '' OR cstate IS NULL OR cstate = 0 OR cstate = 'false')
    GROUP BY _id, infant_no)
      ''',
          readsFrom: {db.pregRegs},
        )
        .getSingle();
    // Drift returns all columns as Strings by default, so parse safely
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  Future<int> getInfantTrackingCount() async {
    final query = await db
        .customSelect(
          '''
    SELECT COUNT(*) AS cnt
    FROM (SELECT  p._id from preg_reg p
   INNER JOIN pregnant_woman a ON p.mcts_id = a.rch_id where p.dob is not null
    and p.csex is not null and (p.cstate is null or p.cstate ='' or p.cstate=0 or 
    p.cstate='false') and p.child_reg = 0 and ((julianday('now') - julianday(p.dob)) 
    < 2192) GROUP BY p._id, p.infant_no)
      ''',
          readsFrom: {db.pregRegs, db.pregnantWoman},
        )
        .getSingle();
    // Drift returns all columns as Strings by default, so parse safely
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  Future<int> getImnciCount() async {
    final query = await db
        .customSelect(
          '''
SELECT count(*) as cnt FROM(
SELECT p.sent,e.* from preg_reg e LEFT OUTER JOIN pend_web_nic p ON e._id=p.mobile_id 
 where e.dob is not null and e.cname is not null and e.child_reg <> 0 and (e.cstate is null or
  e.cstate ='' or e.cstate=0 or e.cstate='false') GROUP BY e._id, e.infant_no)
      ''',
          readsFrom: {db.pregRegs, db.pendWebNic},
        )
        .getSingle();
    // Drift returns all columns as Strings by default, so parse safely
    final cnt = query.data['cnt'];
    if (cnt == null) return 0;
    if (cnt is int) return cnt;
    return int.tryParse(cnt.toString()) ?? 0;
  }

  /// Fetch all rows from asha_dets_nic table
  Future<List<AshaDetsNicData>> getAllAnmDetails() async {
    return db.select(db.ashaDetsNic).get();
  }

/*
  Future<List<String>> getAllSubCentersVillageDets() async {
    final query = db.selectOnly(db.villageDets)
      ..addColumns([db.villageDets.subCenterName])
      ..groupBy([db.villageDets.subCenterCode]);

    final rows = await query.get();
    return rows.map((row) => row.read(db.villageDets.subCenterName)!).toList();
  }
*/

  Future<List<Map<String, dynamic>>> getAllSubCentersVillageDets() async {
    final query = await db.customSelect(
      '''
    SELECT
      sub_center_code AS subCenterCode,
      sub_center_name AS subCenterName
    FROM village_dets
    GROUP BY sub_center_code
    ''',
      readsFrom: {db.villageDets},
    ).get();

    final result = query.map((row) {
      return {
        "subCenterCode": row.data['subCenterCode'] ?? '',
        "subCenterName": row.data['subCenterName'] ?? '',
      };
    }).toList();

    return result; // ✅ return the list
  }

  Future<List<Map<String, dynamic>>> getSubCentersWithAll() async {
    final query = await db.customSelect(
      '''
    SELECT
      sub_center_code AS subCenterCode,
      sub_center_name AS subCenterName
    FROM village_dets
    GROUP BY sub_center_code
    ''',
      readsFrom: {db.villageDets},
    ).get();

    final result = query.map((row) {
      return {
        "subCenterCode": row.data['subCenterCode'] ?? '',
        "subCenterName": row.data['subCenterName'] ?? '',
      };
    }).toList();

    // ➕ Add default value at the start of the list
    result.insert(0, {
      "subCenterCode": "0",
      "subCenterName": "All",
    });

    return result; // ✅ return the list
  }

  Future<List<Map<String, dynamic>>> getSubCentersWithoutAll() async {
    final query = await db.customSelect(
      '''
    SELECT
      sub_center_code AS subCenterCode,
      sub_center_name AS subCenterName
    FROM village_dets
    GROUP BY sub_center_code
    ''',
      readsFrom: {db.villageDets},
    ).get();

    final result = query.map((row) {
      return {
        "subCenterCode": row.data['subCenterCode'] ?? '',
        "subCenterName": row.data['subCenterName'] ?? '',
      };
    }).toList();

    return result; // ✅ return the list
  }

  /*Future<List<Map<String, dynamic>>> getAllVillageNames(
      String subCenterCode,
      ) async {
    final query = await db
        .customSelect(
      '''
        SELECT _id, village_name, village_code, sub_center_code, sub_center_name
        FROM village_dets 
        WHERE sub_center_code = ?
        ''',
      variables: [Variable.withString(subCenterCode)],
      readsFrom: {db.villageDets},
    )
        .get();

    return query.map((row) {
      return {
        "villageName": (row.data['village_name'] as String?) ?? "",
        "villageCode": (row.data['village_code'] as String?) ?? "",
        "subCenterCode": (row.data['sub_center_code'] as String?) ?? "",
        "subCenterName": (row.data['sub_center_name'] as String?) ?? "",
      };
    }).toList();
  }*/

  Future<List<Map<String, dynamic>>> getAllVillageNames(String? subCenterCode, bool allFlag) async {
    debugPrint("subCenterCode passed: $subCenterCode");
    // If subCenterCode is null, empty, or "0", return only the default row
    if (subCenterCode == null || subCenterCode.trim().isEmpty || subCenterCode == "0") {
      return [
        {
          "villageName": "All",
          "villageCode": "0",
          "subCenterCode": "0",
          "subCenterName": "All",
        }
      ];
    }

    // Otherwise, load villages for the given subCenterCode
    final query = await db
        .customSelect(
      'SELECT _id, village_name, village_code, sub_center_code ,sub_center_name FROM village_dets where sub_center_code = ?',
      variables: [Variable.withString(subCenterCode)],
      readsFrom: {db.villageDets},
    ).get();

    final result = query.map((row) {
      debugPrint('village_name: ${row.data['village_name']}');
      debugPrint('village_code: ${row.data['village_code']}');
      debugPrint('sub_center_code: ${row.data['sub_center_code']}');
      debugPrint('sub_center_name: ${row.data['sub_center_name']}');
      return {
        "villageName": row.data['village_name'] as String,
        "villageCode": row.data['village_code'] as String,
        "subCenterCode": row.data['sub_center_code'] as String,
        "subCenterName": row.data['sub_center_name'] as String,
      };
    }).toList();

    debugPrint('allFlag village: $allFlag');

    if(allFlag) {
      // Insert "All" at index 0
      result.insert(0, {
        "villageName": "All",
        "villageCode": "0",
        "subCenterCode": "0",
        "subCenterName": "All",
      });
    }

    debugPrint('village list: ${result.length}');

    return result;
  }

  Future<List<Map<String, dynamic>>> getAshaDetailsByVillageCode(
    String villageCode,
  ) async {
    final query = await db
        .customSelect(
          'SELECT village_code, asha_name, asha_mob, asha_code FROM asha_details WHERE village_code = ?',
          variables: [Variable.withString(villageCode)],
          readsFrom: {db.ashaDetails},
        )
        .get();

    return query.map((row) {
      return {
        "villageCode": row.data['village_code']?.toString() ?? '',
        "ashaName": row.data['asha_name']?.toString() ?? '',
        "ashaMob": row.data['asha_mob']?.toString() ?? '',
        "ashaCode": row.data['asha_code']?.toString() ?? '',
      };
    }).toList();
  }

  Future<List<BankDetail>> getAllBankDetails() async {
    return db.select(db.bankDetails).get();
  }

  Future<List<BankDetail>> searchBankByName(String query) async {
    if (query.isEmpty) return [];
    return (db.select(db.bankDetails)
          ..where((tbl) => tbl.bankName.like('%$query%'))
          ..limit(10))
        .get();
  }

  // Custom Select
  Future<List<Map<String, dynamic>>> getAllMethodsCustom() async {
    final result = await db
        .customSelect('SELECT * FROM Method', readsFrom: {db.method})
        .get();
    return result.map((row) => row.data).toList();
  }

  Future<List<Map<String, dynamic>>> getVillageDetails(
      String subCenterCode,
      String villageCode,
      ) async {
    final query = await db
        .customSelect(
      '''
    SELECT 
      StateCode,
      DISTRICT_CODE,
      DISTRICT_NAME,
      Taluka_Code,
      Taluka_Name,
      BLOCK_CODE,
      Block_NAME,
      HealthFacilityType,
      HealthFacilty_Code,
      Facility_Name,
      sub_center_code,
      sub_center_name,
      village_code,
      village_name
    FROM village_dets
    WHERE sub_center_code = ? AND village_code = ?
    ''',
      variables: [
        Variable.withString(subCenterCode),
        Variable.withString(villageCode),
      ],
      readsFrom: {db.villageDets},
    )
        .get();

    return query.map((row) {
      return {
        "stateCode": row.data['StateCode'],
        "districtCode": row.data['DISTRICT_CODE'],
        "districtName": row.data['DISTRICT_NAME'],
        "talukaCode": row.data['Taluka_Code'],
        "talukaName": row.data['Taluka_Name'],
        "blockCode": row.data['BLOCK_CODE'],
        "blockName": row.data['Block_NAME'],
        "healthFacilityType": row.data['HealthFacilityType'],
        "healthFacilityCode": row.data['HealthFacilty_Code'],
        "facilityName": row.data['Facility_Name'],
        "subCenterCode": row.data['sub_center_code'],
        "subCenterName": row.data['sub_center_name'],
        "villageCode": row.data['village_code'],
        "villageName": row.data['village_name'],
      };
    }).toList();
  }

  Future<List<Map<String, dynamic>>> getMethodContraception() async {
    final query = await db.customSelect(
        "SELECT * FROM method_ppmc_ppc WHERE method_code NOT IN ('', 'null')",
        readsFrom: {db.methodPpmcPpc}
    ).get();

    return query.map((row) {
      return {
        "methodEn": row.data['method_en']?.toString() ?? '',
        "methodCode": row.data['method_code']?.toString() ?? '',
        "ppmc": row.data['ppmc']?.toString() ?? '',
        "ppc": row.data['ppc']?.toString() ?? '',
        "ppc1": row.data['ppc1']?.toString() ?? '',
        "methodHi": row.data['method_hi']?.toString() ?? '',
        "methodKn": row.data['method_kn']?.toString() ?? '',
        "methodTe": row.data['method_te']?.toString() ?? '',
      };
    }).toList();
  }

  Future<List<QueryRow>> getEctDueList(String? healthSubFacilityCode, String? villageCode, String? financialYear) async {
    final List<Variable> variables = [];
    final StringBuffer query = StringBuffer('''
      SELECT DISTINCT 
        p.sent, 
        n.HealthIdNumber, 
        n.HealthId, 
        e.*, 
        e.ec_no AS _id 
      FROM ecs e 
      LEFT OUTER JOIN pend_web_nic p ON (e.ec_no = p.mobile_id) 
      LEFT OUTER JOIN t_ndhmservice n ON (e.id = n._id) 
      WHERE ((e.pregnant = 'N' OR e.pregnant = 'D') AND e.Deleted_From_Server = '0') 
    ''');

    if (healthSubFacilityCode != null && healthSubFacilityCode.isNotEmpty && healthSubFacilityCode != '0') {
      query.write(' AND e.HealthSubFacility_Code = ?');
      variables.add(Variable.withString(healthSubFacilityCode));
    }

    if (villageCode != null && villageCode.isNotEmpty && villageCode != '0') {
      query.write(' AND e.village = ?');
      variables.add(Variable.withString(villageCode));
    }

    if (financialYear != null && financialYear.isNotEmpty && !financialYear.contains('All')) {
      query.write(' AND e.financial_year = ?');
      variables.add(Variable.withString(financialYear));
    }

    query.write(' GROUP BY e.rch_id, p.mobile_id ORDER BY p.sent DESC, p.id DESC');

    debugPrint("getEctDueList query: $query");

    // Use customSelect to execute the raw SQL safely
    final result = await db.customSelect(
      query.toString(),
      variables: variables,
      readsFrom: {db.ecs, db.pendWebNic, db.tNdhmservice},
    ).get();

    debugPrint('getEctDueList length: ${{result.length}}');

    return result; // List<QueryRow>
  }

  Future<List<QueryRow>> getAllEcsListCustom(String search) async {
    final searchStr = "%$search%";

    final List<Variable> variables = [];
    final StringBuffer query = StringBuffer('''
      SELECT 
      p.sent, 
      n.HealthIdNumber, 
      n.HealthId, 
      e.*, 
      e.ec_no AS _id
    FROM ecs e
    LEFT OUTER JOIN pend_web_nic p ON (e.rch_id = p.rch_id)
    LEFT OUTER JOIN t_ndhmservice n ON (e.id = n._id)
    WHERE 
      ((e.pregnant = 'N' OR e.pregnant = 'D')
       AND e.Deleted_From_Server = '0')
      AND 
      (
        (e.name LIKE ?)
        OR (e.rch_id LIKE ?)
        OR (e.mobile LIKE ?)
      )
    GROUP BY e.rch_id, p.mobile_id
    ORDER BY p.sent DESC, p.id DESC
    ''');

    variables.add(Variable.withString(searchStr));
    variables.add(Variable.withString(searchStr));
    variables.add(Variable.withString(searchStr));

    debugPrint("getEctDueList query: $query");

    // Use customSelect to execute the raw SQL safely
    final result = await db.customSelect(
      query.toString(),
      variables: variables,
      readsFrom: {db.ecs, db.pendWebNic, db.tNdhmservice},
    ).get();

    debugPrint('getEctDueList length: ${{result.length}}');

    return result; // List<QueryRow>
  }

  Future<List<QueryRow>> getAllEcsListA2Z(String? healthSubFacilityCode, String? villageCode, String? financialYear) async {
    final List<Variable> variables = [];
    final StringBuffer query = StringBuffer('''
      SELECT DISTINCT p.sent, n.HealthIdNumber, n.HealthId, e.*, e.ec_no _id 
      FROM ecs e 
      LEFT OUTER JOIN pend_web_nic p ON (e.ec_no = p.mobile_id ) 
      LEFT OUTER JOIN t_ndhmservice n ON (e.id = n._id ) 
      WHERE ((e.pregnant = 'N' or e.pregnant = 'D') AND e.Deleted_From_Server= '0') 
    ''');

    if (healthSubFacilityCode != null && healthSubFacilityCode.isNotEmpty && healthSubFacilityCode != '0') {
      query.write(' AND e.HealthSubFacility_Code = ?');
      variables.add(Variable.withString(healthSubFacilityCode));
    }

    if (villageCode != null && villageCode.isNotEmpty && villageCode != '0') {
      query.write(' AND e.village = ?');
      variables.add(Variable.withString(villageCode));
    }

    if (financialYear != null && financialYear.isNotEmpty && !financialYear.contains('All')) {
      query.write(' AND e.financial_year = ?');
      variables.add(Variable.withString(financialYear));
    }

    query.write(' GROUP BY e.rch_id ,p.mobile_id ORDER BY e.name');

    debugPrint("getEctDueList query: $query");

    // Use customSelect to execute the raw SQL safely
    final result = await db.customSelect(
      query.toString(),
      variables: variables,
      readsFrom: {db.ecs, db.pendWebNic, db.tNdhmservice},
    ).get();

    debugPrint('getEctDueList length: ${{result.length}}');

    return result; // List<QueryRow>
  }

  Future<List<QueryRow>> getEctVisitList(String mobileId, String caseNo) async {
    final List<Variable> variables = [];
    final StringBuffer query = StringBuffer('''
      SELECT * FROM ec_tracking WHERE mobile_id = ?  AND case_no = ?
    ''');

    variables.add(Variable.withString(mobileId));
    variables.add(Variable.withString(caseNo));

    debugPrint("getEctVisitList query: $query");

    // Use customSelect to execute the raw SQL safely
    final result = await db.customSelect(
      query.toString(),
      variables: variables,
      readsFrom: {db.ecTracking},
    ).get();

    debugPrint('getEctVisitList length: ${{result.length}}');

    return result; // List<QueryRow>
  }

  // Get Multiple rows
  Future<List<QueryRow>> getMethodName(String methodCode) async {
    return await db.customSelect(
      'SELECT * FROM method_ppmc_ppc WHERE method_code = ?',
      variables: [Variable.withString(methodCode)],
      readsFrom: {db.methodPpmcPpc},
    ).get();
  }
  /*final rows = await getMethodName("M001");
  for (final row in rows) {
    print(row['method_code']);
    print(row['method_name']);
  }*/

  // Get Single row
  Future<QueryRow?> getSingleMethodName(String methodCode) async {
    final result = await db.customSelect(
      'SELECT * FROM method_ppmc_ppc WHERE method_code = ? LIMIT 1',
      variables: [Variable.withString(methodCode)],
      readsFrom: {db.methodPpmcPpc},
    ).get();

    return result.isNotEmpty ? result.first : null;
  }

  Future<List<QueryRow>> getDetailsBySubcenterVillage(String subCenterCode, String villageCode) async {

    final List<Variable> variables = [];
    final StringBuffer query = StringBuffer('''
      SELECT StateCode, DISTRICT_CODE, DISTRICT_NAME, Taluka_Code, Taluka_Name, BLOCK_CODE, Block_NAME, HealthFacilityType, HealthFacilty_Code, Facility_Name, sub_center_code, sub_center_name, village_code, village_name FROM village_dets WHERE sub_center_code = ? AND village_code= ?
    ''');

    variables.add(Variable.withString(subCenterCode));
    variables.add(Variable.withString(villageCode));

    debugPrint("getDetailsBySubcenterVillage query: $query");

    // Use customSelect to execute the raw SQL safely
    final result = await db.customSelect(
      query.toString(),
      variables: variables,
      readsFrom: {db.villageDets},
    ).get();

    return result; // List<QueryRow>
  }

  Future<bool> isRecordFailed(String id) async {
    String hbsag = '${dotenv.env['HBSAG_UPDATE']}';
    debugPrint("hbsag: $hbsag");
    debugPrint("id: $id");

    final result = await db.customSelect(
      'SELECT * FROM pend_web_nic WHERE message != '' AND url != $hbsag AND mobile_id = ? GROUP BY mobile_id',
      variables: [Variable.withString(id)],
      readsFrom: {db.pendWebNic},
    ).get();

    return result.isNotEmpty ? true : false;
  }

  Future<int> isPreviousRecordPending(String rchId, String mobileId) async {
    List<QueryRow> result;

    if (rchId.isNotEmpty && rchId != '0') {
      result = await db.customSelect(
        "SELECT 0 FROM pend_web_nic WHERE rch_id = ? AND sent = 0",
        variables:  [Variable.withString(rchId)],
        readsFrom: {db.pendWebNic},
      ).get();
    } else {
      result = await db.customSelect(
        "SELECT 0 FROM pend_web_nic WHERE mobile_id = ? AND sent = 0",
        variables:  [Variable.withString(mobileId)],
        readsFrom: {db.pendWebNic},
      ).get();
    }

    return result.length;
  }

  Future<List<QueryRow>> getPwDueList(String? villageCode, String? financialYear) async {
    final List<Variable> variables = [];
    final StringBuffer query = StringBuffer('''
      SELECT DISTINCT 
      p.sent, n.HealthIdNumber, n.HealthId,e.*, e.ec_no _id 
      FROM ecs e 
      LEFT OUTER JOIN pend_web_nic p ON (e.ec_no = p.mobile_id ) 
      LEFT OUTER JOIN t_ndhmservice n ON (e.id = n._id ) 
      WHERE (e.pregnant = 'Y' and e.pregRegstatus = 0 AND e.Deleted_From_Server= '0' AND e.Entry_Type !='1') AND (e.survey_date NOT NULL AND e.survey_date <> '' AND (Date(survey_date) >= ((substr(Date('now'), 0, instr(Date('now'),'-')) - 2) || '-04-01'))) 
    ''');

    if (villageCode != null && villageCode.isNotEmpty && villageCode != '0') {
      query.write(' AND e.village = ?');
      variables.add(Variable.withString(villageCode));
    }

    if (financialYear != null && financialYear.isNotEmpty && !financialYear.contains('All')) {
      query.write(' AND e.financial_year = ?');
      variables.add(Variable.withString(financialYear));
    }

    query.write(' GROUP BY e.rch_id ,p.mobile_id ORDER BY p.sent DESC, p.id DESC');

    debugPrint("getPwDueList query: $query");

    // Use customSelect to execute the raw SQL safely
    final result = await db.customSelect(
      query.toString(),
      variables: variables,
      readsFrom: {db.ecs, db.pendWebNic, db.tNdhmservice},
    ).get();

    debugPrint('getPwDueList length: ${{result.length}}');

    return result; // List<QueryRow>
  }

  Future<List<QueryRow>> getAllPwListCustom(String search) async {
    final searchStr = "%$search%";

    final List<Variable> variables = [];
    final StringBuffer query = StringBuffer('''
      SELECT p.sent, n.HealthIdNumber, n.HealthId,e.*, e.ec_no _id 
      FROM ecs e 
      LEFT OUTER JOIN pend_web_nic p ON (e.ec_no = p.mobile_id) 
      LEFT OUTER JOIN t_ndhmservice n ON (e.id = n._id ) 
      WHERE (e.pregnant = 'Y' and e.pregRegstatus = 0 AND e.Deleted_From_Server= '0' AND e.Entry_Type !='1') AND(e.survey_date NOT NULL AND e.survey_date <> '' AND (Date(survey_date) >= ((substr(Date('now'), 0, instr(Date('now'),'-')) - 2) || '-04-01'))) 
      AND ((e.name LIKE ?) OR (e.rch_id LIKE ?) OR (e.mobile LIKE ?)) 
      GROUP BY  e.rch_id,p.mobile_id
    ''');

    variables.add(Variable.withString(searchStr));
    variables.add(Variable.withString(searchStr));
    variables.add(Variable.withString(searchStr));

    debugPrint("getPwDueList query: $query");

    // Use customSelect to execute the raw SQL safely
    final result = await db.customSelect(
      query.toString(),
      variables: variables,
      readsFrom: {db.ecs, db.pendWebNic, db.tNdhmservice},
    ).get();

    debugPrint('getPwDueList length: ${{result.length}}');

    return result; // List<QueryRow>
  }

  Future<List<QueryRow>> getAllPwListA2Z(String? healthSubFacilityCode, String? villageCode, String? financialYear) async {
    final List<Variable> variables = [];
    final StringBuffer query = StringBuffer('''
      SELECT p.sent, n.HealthIdNumber, n.HealthId,e.*, e.ec_no _id 
      FROM ecs e 
      LEFT OUTER JOIN pend_web_nic p ON (e.ec_no = p.mobile_id) 
      LEFT OUTER JOIN t_ndhmservice n ON (e.id = n._id ) 
      WHERE (e.pregnant = 'Y' and e.pregRegstatus = 0 AND e.Deleted_From_Server= '0' AND e.Entry_Type !='1') AND(e.survey_date NOT NULL AND e.survey_date <> '' AND (Date(survey_date) >= ((substr(Date('now'), 0, instr(Date('now'),'-')) - 2) || '-04-01'))) 
    ''');

    if (healthSubFacilityCode != null && healthSubFacilityCode.isNotEmpty && healthSubFacilityCode != '0') {
      query.write(' AND e.HealthSubFacility_Code = ?');
      variables.add(Variable.withString(healthSubFacilityCode));
    }

    if (villageCode != null && villageCode.isNotEmpty && villageCode != '0') {
      query.write(' AND e.village = ?');
      variables.add(Variable.withString(villageCode));
    }

    if (financialYear != null && financialYear.isNotEmpty && !financialYear.contains('All')) {
      query.write(' AND e.financial_year = ?');
      variables.add(Variable.withString(financialYear));
    }

    query.write(' GROUP BY e.rch_id ,p.mobile_id ORDER BY e.name');

    debugPrint("pwDueList query: $query");

    // Use customSelect to execute the raw SQL safely
    final result = await db.customSelect(
      query.toString(),
      variables: variables,
      readsFrom: {db.ecs, db.pendWebNic, db.tNdhmservice},
    ).get();

    debugPrint('pwDueList length: ${{result.length}}');

    return result; // List<QueryRow>
  }

}
