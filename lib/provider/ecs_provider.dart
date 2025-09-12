
import 'package:anmol/provider/providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../db_helper/app_database.dart';
import '../repository/ecs_repository.dart';


class EcsProvider extends ChangeNotifier {
  final EcsRepository _repository;

  // -------- Counts -------- //
  int _totalEC = 0;
  int _alphaCount = 0;
  int _reRegCount = 0;
  int _pwPregCount = 0;
  int _pwAncCount = 0;
  int _pwDeliveryCount = 0;
  int _pwMotherPncCount = 0;
  int _pwInfantDetailsCount = 0;
  int _pwInfantPncCount = 0;
  int _chRegisteredCount = 0;
  int _chRegistrationsDueCount = 0;

  // -------- Getters -------- //
  int get totalEC => _totalEC;
  int get alphaCount => _alphaCount;
  int get reRegCount => _reRegCount;
  int get pregCount => _pwPregCount;
  int get ancCount => _pwAncCount;
  int get deliveryCount => _pwDeliveryCount;
  int get motherPncCount => _pwMotherPncCount;
  int get infantDetailsCount => _pwInfantDetailsCount;
  int get infantPncCount => _pwInfantPncCount;
  int get totalChildCount => _chRegisteredCount;
  int get registrationsDueCount => _chRegistrationsDueCount;

  // -------- Data Lists -------- //
  List<AshaDetsNicData> _anmDetails = [];
  List<AshaDetsNicData> get anmDetails => _anmDetails;

  List<Map<String, dynamic>> _subCenter = [];
  List<Map<String, dynamic>> get subCenter => _subCenter;

  // List<String> _subCenter = [];
  // List<String>  get subCenter => _subCenter;

  List<Map<String, dynamic>> _villagesList = [];
  List<Map<String, dynamic>> get villagesList => _villagesList;

  List<Map<String, dynamic>> _ashaList = [];
  List<Map<String, dynamic>> get ashaList => _ashaList;

  // ---- New: Bank Data ---- //
  List<BankDetail> _bankDetails = [];
  List<BankDetail> get bankDetails => _bankDetails;

  List<Map<String, dynamic>> _methods = [];
  List<Map<String, dynamic>> get methods => _methods;
  //Map<String, dynamic>? selectedMethod;

  List<Map<String, dynamic>> _villageDetailsList = [];
  List<Map<String, dynamic>> get villageDetailsList => _villageDetailsList;


  bool _loading = false;
  bool get loading => _loading;

  String? _error;
  String? get error => _error;

  EcsProvider(this._repository);

  // ----------------------------------------------
  // Load all EC + ANM/Subcenter + Bank data
  // ----------------------------------------------
  Future<void> loadCounts() async {
    _loading = true;
    notifyListeners();

    // --- Eligible Couple Counts --- //
    _totalEC = await _repository.getTotalRegisteredEC();
    _reRegCount = await _repository.getECRecount();
    _alphaCount = await _repository.getAllEcsListAlpha();

    // --- Pregnant Woman Counts --- //
    _pwPregCount = await _repository.getPregCount();
    _pwAncCount = await _repository.getAncCountNew();
    _pwDeliveryCount = await _repository.getDeliveryCount();
    _pwMotherPncCount = await _repository.getPncCountNew();
    _pwInfantDetailsCount = await _repository.getAllInfantListAlpha();
    _pwInfantPncCount = await _repository.getChildPncCountNew();

    // --- Child Counts --- //
    _chRegisteredCount = await _repository.getInfantTrackingCount();
    _chRegistrationsDueCount = await _repository.getImnciCount();

    // --- ANM/Sub-center Data --- //
    _anmDetails = await _repository.getAllAnmDetails();


    _subCenter = await _repository.getAllSubCentersVillageDets();


    // _subCenter.forEach((sub) {
    //   print('🏥tagtest ${sub['subCenterName']} (${sub['subCenterCode']})');
    // });

    for (final sub in _subCenter) {
      final subCenterCode = sub['subCenterCode'];
      final subCenterName = sub['subCenterName'];
      if (kDebugMode) {
        print('🩺 tag_ SubCenter Name: $subCenterName | Code: $subCenterCode');
      }

      _villagesList = await _repository.getAllVillageNames(subCenterCode);
// ✅ Check if list has data
      if (_villagesList.isNotEmpty) {
        if (kDebugMode) {
          print('📦tag_ Total Villages: ${_villagesList.length}');
        }
        for (var village in _villagesList) {
          if (kDebugMode) {
            print('🏡 tag_ Village Name: ${village['villageName']} | Code: ${village['villageCode']} | SubCenter: ${village['subCenterName']}');
          }
        }
      } else {
        if (kDebugMode) {
          print('⚠️tag_  No villages found for subCenterCode: $subCenterCode');
        }
      }

    }


    _loading = false;
    notifyListeners();
  }

  Future<void> fetchVillageDetails(String subCenterCode, String villageCode,) async {
    _loading = true;
    notifyListeners();
    try {
      _villageDetailsList = await _repository.getVillageDetails(subCenterCode,villageCode);
    } catch (e) {
      debugPrint("Error fetching Village details: $e");
      _villageDetailsList = [];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
// ---- Get all banks ---- //
  Future<List<BankDetail>> getAllBankDetails() async {
    return _repository.getAllBankDetails();
  }

// ---- Search bank by name ---- //
  Future<List<BankDetail>> searchBankByName(String query) async {
    return _repository.searchBankByName(query);
  }


  // ----------------------------------------------
  // ASHA Details
  // ----------------------------------------------
  Future<void> fetchAshaDetails(String villageCode) async {
    _loading = true;
    notifyListeners();
    try {
      _ashaList = await _repository.getAshaDetailsByVillageCode(villageCode);
    } catch (e) {
      debugPrint("Error fetching ASHA details: $e");
      _ashaList = [];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
  // Method selection
  // ----------------------------------------------
  // Fetch Methods from Method table
  // -----------------------------
  Future<void> fetchMethods() async {
    _loading = true;
    notifyListeners();
    try {
      _methods = await _repository.getAllMethodsCustom(); // returns List<Map<String,dynamic>>
    } catch (e) {
      debugPrint("Error fetching methods: $e");
      _methods = [];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}

// ---- Riverpod provider ---- //
final ecsProviderProvider = ChangeNotifierProvider<EcsProvider>((ref) {
  final repo = ref.read(ecsRepositoryProvider);
  return EcsProvider(repo);
});
