import 'dart:convert';
import 'dart:math';

import 'package:anmol/models/generate_mobile_otp_response_pojo.dart';
import 'package:anmol/repository/api_repository.dart';
import 'package:anmol/sharedprefrence/my_secure_preferances.dart';

import 'package:anmol/utils/app_logger.dart';
import 'package:anmol/utils/request_type.dart';
import 'package:anmol/utils/show_toast_over_dialog.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../db_helper/app_database.dart';
import '../l10n/app_localizations.dart';
import '../models/generate_mobile_otp_request_pojo.dart';
import '../models/get_anm_auth_req_pojo.dart';
import '../models/get_nhm_pojo.dart';
import '../models/get_nhm_response_pojo.dart';
import '../models/request_pojo.dart';
import '../models/verify_mobile_otp_request_pojo .dart';
import '../models/verify_mobile_otp_response_pojo.dart';
import '../repository/state_repository.dart';
import '../repository/user_repository.dart';
import '../utils/aes_util.dart';
import '../utils/app_utils.dart';
import '../utils/custom_progress_dialog.dart';
import '../utils/progress_dialog_screen.dart';
import '../utils/provider.dart';
import '../utils/start_api_process.dart';
import '../utils/sync_state.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(ref);
});

class StateFormWidget extends ConsumerStatefulWidget {
  const StateFormWidget({super.key});

  @override
  ConsumerState<StateFormWidget> createState() => _StateFormWidgetState();
}

class _StateFormWidgetState extends ConsumerState<StateFormWidget> {
  // final StateRepository stateRepository = StateRepository();
  late UserRepository userRepo;
  final _formKey = GlobalKey<FormState>();
  late String _anmId = '';
  late String _mobile = '';
  late String _otp = '';

  List<StateData> stateList = [];
  int selectedStateCode = 0;
  final TextEditingController anmidController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  bool showOtpField = false;
  String? statusCode;

  // static const isLoggedIn = "_isLoggedIn";
  final TextEditingController otpController = TextEditingController();

  // final Dio dio = Dio();

  @override
  void initState() {
    super.initState();
    userRepo = ref.read(userRepositoryProvider);
    loadStates();
  }

  Future<void> loadStates() async {
    final states = await userRepo.getAllStates();
    if (kDebugMode) {
      print('State:: $states');
    }
    final hasDefault = states.any((s) => s.code == 0);
    setState(() {
      stateList = hasDefault
          ? states
          : [
              StateData(
                stateNameEn: '--Select--',
                code: 0,
                stateNameHi: '',
                userId: '',
                pwd: '',
                status: 1,
                status2: 0,
              ),
              ...states,
            ];
      selectedStateCode = 0;
    });
  }

  void resetForm() {
    setState(() {
      selectedStateCode = 0;
      anmidController.clear();
      mobileController.clear();
    });
  }

  void submitAndClose() {
    final selectedState = stateList.firstWhere(
      (state) => state.code == selectedStateCode,
      orElse: () => StateData(
        stateNameEn: '--Select--',
        code: 0,
        stateNameHi: '',
        userId: '',
        pwd: '',
        status: 1,
        status2: 0,
      ),
    );

    debugPrint('Selected State: ${selectedState.stateNameEn}');
    debugPrint('ANMID: ${anmidController.text}');
    debugPrint('Mobile: ${mobileController.text}');

    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Form submitted successfully!")),
    );
  }

  void _handleReset() {
    _formKey.currentState?.reset();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    _anmId = anmidController.text.trim();
    _mobile = mobileController.text.trim();
    _otp = otpController.text.trim();

    if (kDebugMode) {
      print("Submitted ANMID: $_anmId");
      print("Submitted Mobile: $_mobile");
    }

    // Case 1: Request OTP
    if (!showOtpField) {
      if (!_validateInputs(context)) return;

      try {
        CustomProgressDialog.show(context, ref, message: "Generating OTP...");
        await _handleRequest(_anmId, _mobile, _otp); // Your API call
      } catch (e) {
        if (!mounted) return;
        showToastOverDialog(context, "Something went wrong: $e");
      } finally {
        CustomProgressDialog.hide(ref);
      }
    }
    // Case 2: Verify OTP
    else {
      if (_otp.isEmpty) {
        showToastOverDialog(
          context,
          AppLocalizations.of(context)!.please_enter_otp,
        );
        return;
      }
      try {
        await otpVerification(_anmId, _mobile, _otp);
      } catch (e) {
        if (!mounted) return;
        showToastOverDialog(context, "OTP verification failed: $e");
      } finally {
        // CustomProgressDialog.hide(ref);
      }
    }
  }

  bool _validateInputs(BuildContext context) {
    if (selectedStateCode == 0) {
      showToastOverDialog(
        context,
        AppLocalizations.of(context)!.please_select_state,
      );
      return false;
    } else if (_anmId.isEmpty) {
      showToastOverDialog(context, AppLocalizations.of(context)!.lb_ma_peanmid);
      return false;
    } else if (_mobile.isEmpty) {
      showToastOverDialog(
        context,
        AppLocalizations.of(context)!.please_enter_mobile_number,
      );
      return false;
    } else if (!_mobile.startsWith(RegExp(r'[6-9]'))) {
      showToastOverDialog(
        context,
        AppLocalizations.of(context)!.correct_mobile,
      );
      return false;
    } else if (_mobile.length != 10 ||
        [
          "9999999999",
          "8888888888",
          "7777777777",
          "6666666666",
          "9000000000",
          "8000000000",
          "7000000000",
          "6000000000",
        ].contains(_mobile)) {
      showToastOverDialog(
        context,
        AppLocalizations.of(context)!.correct_mobile,
      );
      return false;
    }

    return true;
  }

  Future<void> _handleRequest(String anmId, String mobile, String otp) async {
    try {
      //show progressbar
      CustomProgressDialog.show(
        context,
        ref,
        message: "Authenticating User...",
      );

      final int timeMillis = DateTime.now().millisecondsSinceEpoch;

      final getAnmAuthReqPojo = GetAnmAuthReqPojo(
        stateCode: selectedStateCode.toString(),
        anmId: anmId,
        contactNo: mobile,
      );

      final String jsonPayload = jsonEncode(getAnmAuthReqPojo.toJson());
      final String keel = AESUtil.generateInput(
        timeMillis.toString(),
        jsonPayload,
      );
      final String deel = AESUtil.getDeelHashKey(timeMillis.toString());
      final requestPojo = RequestPojo(keel: keel, deel: deel);

      // ref.read(loadingProvider.notifier).state = true;

      //get health provider mobile
      final response = await userRepo.getHealthProviderMobile(
        requestPojo,
        RequestType.ANM_AUTH_STATUS,
      );

      if (response.status && response.data.isNotEmpty) {
        final status = response.data[0].status;
        if (status == 1) {
          // Success
          AppLogger.d("status true or 1");
          //hide progressbar
          // ref.read(loadingProvider.notifier).state = false;
          if (!mounted) return;
          CustomProgressDialog.hide(ref);
          // otp request
          final int timeMillis = DateTime.now().millisecondsSinceEpoch;

          final generateMobileOtpRequestPojo = GenerateMobileOtpRequestPojo(
            mobileNo: mobile,
            userId: int.parse(anmId),
            otpPurposeId: 3,
            typeOfOtp: 'ANMOL',
            sessionTrackId: 'TAB',
            ipAddress: await AppUtils.getIPAddress(),
          );

          final String jsonPayload = jsonEncode(
            generateMobileOtpRequestPojo.toJson(),
          );

          final String keel = AESUtil.generateInput(
            timeMillis.toString(),
            jsonPayload,
          );

          final String deel = AESUtil.getDeelHashKey(timeMillis.toString());

          final requestPojo = RequestPojo(keel: keel, deel: deel);

          // generate mobile otp
          final response = await userRepo.generateMobileOtp(
            requestPojo,
            selectedStateCode.toString(),
            RequestType.GENERATE_OTP,
          );

          final encryptedResponse = response?.response;

          if (encryptedResponse == null ||
              encryptedResponse.toString().isEmpty) {
            throw Exception("Encrypted response is null or empty");
          }

          final decryptedJsonString = AESUtil.getDecryptString(
            encryptedResponse,
          );

          if (decryptedJsonString.isEmpty) {
            throw Exception("Decryption failed or returned empty data");
          }

          // Step 3: Convert decrypted JSON string into Map
          final Map<String, dynamic> responseData = jsonDecode(
            decryptedJsonString,
          );

          AppLogger.d("Decrypted Data:otpagain $responseData");

          final result = GenerateMobileOtpResponsePojo.fromJson(responseData);

          if (result != null) {
            try {
              // final String status = result.status.toString();
              String? message = result.data?.message.toString();
              statusCode = result.data?.statusCode;

              // final String? validation = result.validation?.toString();

              // AppLogger.d('status::0 $status');
              // AppLogger.d('statusCode::0 $statusCode');
              // AppLogger.d('Message::1 $message');
              // AppLogger.d('validation::1 $validation');

              if (statusCode == "1") {
                setState(() {
                  showOtpField = true;
                });

                // showToastOverDialog(context, message);
                _showErrorDialog(message!);
                // showGlobalSnackBar(context, message.toString());
                // Optionally show success message
                // ScaffoldMessenger.of(
                //   context,
                // ).showSnackBar(SnackBar(content: Text(message)));
              } else if (statusCode == "3") {
                _showErrorDialog(message!);
              } else if (statusCode == "0") {
                _showErrorDialog(message!);
              } else {
                // OTP not sent
                _showErrorDialog('Failed: ${message.toString()}');
                // showGlobalSnackBar(context, 'Failed: ${message.toString()}');
                // ScaffoldMessenger.of(
                //   context,
                // ).showSnackBar(SnackBar(content: Text('Failed: $message')));
              }
            } catch (e) {
              // JSON decoding error
              _showErrorDialog('Error parsing response');
              // ScaffoldMessenger.of(
              //   context,
              // ).showSnackBar(SnackBar(content: Text('Error parsing response')));
            }
          } else {
            // No response or response is null
            _showErrorDialog('No response from server');
            // ScaffoldMessenger.of(context).showSnackBar(
            //   const SnackBar(content: Text('No response from server')),
            // );
          }
        } else {
          // Failure logic
          AppLogger.d("status false or 0");
        }
      } else {
        throw Exception(
          "API Error: ${response.statusCode} or missing 'response' key",
        );
      }
    } on FormatException catch (fe) {
      AppLogger.e('JSON Format Error: $fe');
    } on TypeError catch (te) {
      AppLogger.e('Type Error: $te');
    } catch (e, stack) {
      AppLogger.e('Unhandled Error: $e\n$stack');
    }
  }

  Future<void> otpVerification(String anmId, String mobile, String otp) async {
    CustomProgressDialog.show(context, ref, message: "Verifying OTP...");
    try {
      final result = await verifyOtp(anmId, mobile, otp);
      final message = result?.data?.message ?? '';
      AppLogger.e("Result:: ${result.toString()}");
      if (!mounted) return;
      CustomProgressDialog.hide(ref);

      switch (message) {
        case 'OTP Matched':
          await MySecurePreferences.writeString('AnmId', anmId);
          await MySecurePreferences.writeString('mobile', mobile);
          await MySecurePreferences.writeString(
            'selectedStateCode',
            selectedStateCode.toString(),
          );
          Navigator.pop(context);
          await SyncState.setLoggedIn(true);

          final syncNotifier = ref.read(syncProvider.notifier);
          final lastStep = await syncNotifier.getLastCompletedStep();
          // await syncNotifier.startSync(startStep: lastStep);
          await syncNotifier.startSync(context, ref, startStep: lastStep);

          break;

        case 'OTP Expired':
          setState(() {
            showOtpField = false;
            otpController.clear();
          });
          _showErrorDialog('OTP Expired');
          break;

        case 'Incorrect OTP':
          _showErrorDialog('Incorrect OTP');
          break;

        default:
          _showErrorDialog(message.isEmpty ? 'Unexpected response' : message);
          break;
      }
    } catch (e, st) {
      // In case verifyOtp throws before we hid

      if (mounted) {
        _showErrorDialog('Something went wrong: $e');
      }

      AppLogger.e("OTP Verification Error", e, st);
    } finally {
      CustomProgressDialog.hide(ref);
    }
  }

  Future<VerifyMobileOtpResponsePojo?> verifyOtp(
    String anmId,
    String mobile,
    String otp,
  ) async {
    final int timeMillis = DateTime.now().millisecondsSinceEpoch;

    final requestPojo = RequestPojo(
      keel: AESUtil.generateInput(
        timeMillis.toString(),
        jsonEncode(
          VerifyMobileOtpRequestPojo(
            mobileNo: mobile,
            userId: int.parse(anmId),
            otpCode: otp,
          ).toJson(),
        ),
      ),
      deel: AESUtil.getDeelHashKey(timeMillis.toString()),
    );

    final response = await userRepo.verifyMobileOtp(
      requestPojo,
      selectedStateCode.toString(),
      RequestType.VERIFY_OTP,
    );

    final encryptedResponse = response?.response;
    if (encryptedResponse == null || encryptedResponse.isEmpty) {
      throw Exception("Encrypted response is null or empty");
    }

    final decryptedJson = AESUtil.getDecryptString(encryptedResponse);
    if (decryptedJson.isEmpty) throw Exception("Decryption failed");

    final Map<String, dynamic> responseData = jsonDecode(decryptedJson);
    AppLogger.d("OTP Verify Response: $responseData");

    return VerifyMobileOtpResponsePojo.fromJson(responseData);
  }

  // Future<GetNhmResponsePojo?> fetchAnmHierarchy(String anmId, String stateCode) async {
  //   final int timeMillis = DateTime.now().millisecondsSinceEpoch;
  //
  //   final requestPojo = RequestPojo(keel: AESUtil.generateInput(timeMillis.toString(),
  //                                   jsonEncode(GetNHMPojo(anmId: anmId, stateCode: stateCode,
  //                                   timeStamp: '').toJson())),
  //                                   deel: AESUtil.getDeelHashKey(timeMillis.toString()));
  //
  //  // AppLogger.d('Request:: $requestPojo');
  //
  //   final response = await userRepo.anmHierarchy(
  //     requestPojo,
  //     selectedStateCode.toString(),
  //     RequestType.GetNHMdetail,
  //   );
  //
  //   AppLogger.d("response:: ${response?.response}");
  //   final encryptedResponse = response?.response;
  //
  //   if (encryptedResponse == null) {
  //     throw Exception("ANM Hierarchy encrypted response is null or empty");
  //   }
  //
  //   final decryptedJson = AESUtil.getDecryptString(encryptedResponse.toString());
  //   if (decryptedJson.isEmpty) throw Exception("Decryption failed");
  //
  //   final Map<String, dynamic> responseData = jsonDecode(decryptedJson);
  //   AppLogger.d("ANM Hierarchy Response: $responseData");
  //
  //   final result = GetNhmResponsePojo.fromJson(responseData);
  //   AppLogger.d('ANM Hierarchy: $result');
  //   return null;
  // }

  // Future<void> otpVerification(String anmId, String mobile, String otp) async {
  //   // opt verify api
  //
  //   // raise request for otp verification
  //   final int timeMillis = DateTime.now().millisecondsSinceEpoch;
  //
  //   final verifyMobileOtpRequestPojo = VerifyMobileOtpRequestPojo(
  //     mobileNo: mobile,
  //     userId: int.parse(anmId),
  //     otpCode: otp,
  //   );
  //
  //   final String jsonPayload = jsonEncode(verifyMobileOtpRequestPojo.toJson());
  //   final String keel = AESUtil.generateInput(
  //     timeMillis.toString(),
  //     jsonPayload,
  //   );
  //   final String deel = AESUtil.getDeelHashKey(timeMillis.toString());
  //   final requestPojo = RequestPojo(keel: keel, deel: deel);
  //
  //   // opt verification response
  //   final response = await userRepo.verifyMobileOtp(
  //     requestPojo,
  //     selectedStateCode.toString(),
  //     RequestType.VERIFY_OTP,
  //   );
  //
  //   final encryptedResponse = response?.response;
  //
  //   if (encryptedResponse == null || encryptedResponse.toString().isEmpty) {
  //     throw Exception("Encrypted response is null or empty");
  //   }
  //
  //   final decryptedJsonString = AESUtil.getDecryptString(encryptedResponse);
  //
  //   if (decryptedJsonString.isEmpty) {
  //     throw Exception("Decryption failed or returned empty data");
  //   }
  //
  //   // Step 3: Convert decrypted JSON string into Map
  //   final Map<String, dynamic> responseData = jsonDecode(decryptedJsonString);
  //
  //   AppLogger.d("Decrypted Data:otpagain $responseData");
  //
  //   final result = VerifyMobileOtpResponsePojo.fromJson(responseData);
  //
  //   final String status = result.status.toString();
  //   final String? statusCode = result.statusCode;
  //   final String? message = result.data?.message;
  //   final String? validation = result.validation?.toString();
  //
  //   AppLogger.d('status::101 $status');
  //   AppLogger.d('statusCode::message $message');
  //   AppLogger.d('statusCode::101 $statusCode');
  //   AppLogger.d('validation::111 $validation');
  //
  //   // Navigator.of(context).pop();
  //
  //   // Future.delayed(Duration(milliseconds: 100), () {
  //   _showErrorDialog(message.toString());
  //   // });
  //   if (message == 'OTP Matched') {
  //     Navigator.pop(context);
  //     // await MySecurePreferences.writeBoolean(isLoggedIn, true);
  //     //  show pop up for ANMHierarchy
  //
  //     final int timeMillis = DateTime.now().millisecondsSinceEpoch;
  //
  //     final getNHMPojo = GetNHMPojo(
  //       anmId: anmId,
  //       stateCode: otp,
  //       timeStamp: '',
  //     );
  //
  //     final String jsonPayload = jsonEncode(getNHMPojo.toJson());
  //     final String keel = AESUtil.generateInput(
  //       timeMillis.toString(),
  //       jsonPayload,
  //     );
  //     final String deel = AESUtil.getDeelHashKey(timeMillis.toString());
  //     final requestPojo = RequestPojo(keel: keel, deel: deel);
  //
  //     // ANMHierarchy response
  //     final encryptedResponse = await userRepo.anmHierarchy(
  //       requestPojo,
  //       selectedStateCode.toString(),
  //       RequestType.GetNHMdetail,
  //     );
  //
  //     if (encryptedResponse == null || encryptedResponse.toString().isEmpty) {
  //       throw Exception("Encrypted response is null or empty");
  //     }
  //
  //     final decryptedJsonString = AESUtil.getDecryptString(
  //       encryptedResponse.toString(),
  //     );
  //
  //     if (decryptedJsonString.isEmpty) {
  //       throw Exception("Decryption failed or returned empty data");
  //     }
  //
  //     // Step 3: Convert decrypted JSON string into Map
  //     final Map<String, dynamic> responseData = jsonDecode(decryptedJsonString);
  //
  //     AppLogger.d("Decrypted Data:otpagain $responseData");
  //
  //     final result = GetNhmResponsePojo.fromJson(responseData);
  //
  //     AppLogger.d('ANM Hirarchy: $result');
  //   }
  //
  //   if (message == 'OTP Expired') {
  //     setState(() {
  //       showOtpField = false;
  //       otpController.clear();
  //     });
  //   }
  //
  //   //
  // }

  void _showErrorDialog(String message) {
    final local = AppLocalizations.of(context)!;
    CustomProgressDialog.showSafeDialog(
      context: context,
      ref: ref,
      builder: (_) => AlertDialog(
        title:  Text(local.app_name),
        content:  Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    // final local = AppLocalizations.of(context)!;
    // showDialog(
    //   context: context,
    //   builder: (_) => AlertDialog(
    //     title: Text(local.app_name),
    //     content: Text(message),
    //     actions: [
    //       TextButton(
    //         onPressed: () => Navigator.pop(context),
    //         child: const Text('OK'),
    //       ),
    //     ],
    //   ),
    // );
  }




  void showGlobalSnackBar(BuildContext context, String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      Navigator.of(context, rootNavigator: true).context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return SizedBox(
      width: 400,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(5),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Dropdown
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: selectedStateCode == 0 ? null : selectedStateCode,
                isExpanded: true,
                items: [
                  const DropdownMenuItem(
                    value: 0,
                    child: Text(
                      '--Select--',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  ...stateList
                      .where((state) => state.code != 0)
                      .map(
                        (state) => DropdownMenuItem<int>(
                          value: state.code,
                          child: Text(
                            state.stateNameEn,
                            style: const TextStyle(
                              color: Colors.black,
                            ), // dropdown list color
                          ),
                        ),
                      ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedStateCode = value ?? 0;
                  });
                },
                selectedItemBuilder: (context) {
                  return [
                    const Text(
                      '--Select--',
                      style: TextStyle(color: Colors.white),
                    ),
                    ...stateList
                        .where((state) => state.code != 0)
                        .map(
                          (state) => Text(
                            state.stateNameEn,
                            style: const TextStyle(
                              color: Colors.white,
                            ), // 👈 selected item white
                          ),
                        )
                        .toList(),
                  ];
                },
                dropdownColor: Colors.white,
                // dropdown background
                iconEnabledColor: Colors.white,
                decoration: InputDecoration(
                  labelText: local.select_state,
                  labelStyle: const TextStyle(color: Colors.white),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ANMID Field
              TextField(
                controller: anmidController,
                keyboardType: TextInputType.phone,
                maxLength: 5,
                style: const TextStyle(color: Colors.white),
                // 👈 Input text color
                decoration: InputDecoration(
                  labelText: local.lb_ls_eanmid,
                  labelStyle: const TextStyle(color: Colors.white),
                  counterStyle: const TextStyle(color: Colors.white),
                  // 👈 Max length counter text
                  filled: true,
                  fillColor: Colors.transparent,
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Mobile Number Field
              TextField(
                controller: mobileController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: local.enter_mobile_number,
                  prefixText: '+91 ',
                  prefixStyle: const TextStyle(color: Colors.white),

                  // 👈 prefix color
                  labelStyle: const TextStyle(color: Colors.white),
                  counterStyle: const TextStyle(color: Colors.white),
                  // 👈 Max length counter text
                  filled: true,
                  fillColor: Colors.transparent,
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ✅ OTP Field (Shown only when status == 1)
              if (showOtpField)
                Column(
                  children: [
                    TextField(
                      controller: otpController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      obscureText: true,
                      // 👈 Hides the entered text
                      style: const TextStyle(color: Colors.white),
                      cursorColor: Colors.white,
                      decoration: InputDecoration(
                        labelText: 'Enter OTP',
                        labelStyle: const TextStyle(color: Colors.white),
                        counterStyle: const TextStyle(color: Colors.white),
                        filled: true,
                        fillColor: Colors.transparent,
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: Colors.white),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.white,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),

              if (statusCode == "1")
                Text(
                  local.otp_label_anm_mobile(_mobile),
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              const SizedBox(height: 16),

              // Buttons in one line
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Submit Button
                  ElevatedButton(
                    onPressed: _handleSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      showOtpField ? 'VERIFY OTP' : 'SUBMIT',
                      style: const TextStyle(fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Reset and Cancel Buttons in a Row
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _handleReset,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text(
                            'RESET',
                            style: TextStyle(fontSize: 14),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text(
                            'CANCEL',
                            style: TextStyle(fontSize: 14),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
