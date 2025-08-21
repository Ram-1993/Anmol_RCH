import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_te.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('ka'),
    Locale('te')
  ];

  /// No description provided for @app_name.
  ///
  /// In en, this message translates to:
  /// **'ANMOL'**
  String get app_name;

  /// No description provided for @anm_login.
  ///
  /// In en, this message translates to:
  /// **'ANM Login'**
  String get anm_login;

  /// No description provided for @hello_world.
  ///
  /// In en, this message translates to:
  /// **'Hello world!'**
  String get hello_world;

  /// No description provided for @action_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get action_settings;

  /// No description provided for @select_language.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get select_language;

  /// No description provided for @signature.
  ///
  /// In en, this message translates to:
  /// **'='**
  String get signature;

  /// No description provided for @smsno.
  ///
  /// In en, this message translates to:
  /// **'7860005444'**
  String get smsno;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'DashBoard'**
  String get dashboard;

  /// No description provided for @rch_register.
  ///
  /// In en, this message translates to:
  /// **'RCH Register'**
  String get rch_register;

  /// No description provided for @vhnd.
  ///
  /// In en, this message translates to:
  /// **'VHND'**
  String get vhnd;

  /// No description provided for @eligible_couple.
  ///
  /// In en, this message translates to:
  /// **'Eligible Couple'**
  String get eligible_couple;

  /// No description provided for @pregnant_woman.
  ///
  /// In en, this message translates to:
  /// **'Pregnant Women'**
  String get pregnant_woman;

  /// No description provided for @child_care.
  ///
  /// In en, this message translates to:
  /// **'Child Care'**
  String get child_care;

  /// No description provided for @councelling.
  ///
  /// In en, this message translates to:
  /// **'Counselling'**
  String get councelling;

  /// No description provided for @video_councelling.
  ///
  /// In en, this message translates to:
  /// **'Counselling and Education'**
  String get video_councelling;

  /// No description provided for @work_plan.
  ///
  /// In en, this message translates to:
  /// **'Work Plan'**
  String get work_plan;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @ecreg.
  ///
  /// In en, this message translates to:
  /// **'Eligible Couple Registration'**
  String get ecreg;

  /// No description provided for @village.
  ///
  /// In en, this message translates to:
  /// **'Village'**
  String get village;

  /// No description provided for @asha.
  ///
  /// In en, this message translates to:
  /// **'ASHA Name'**
  String get asha;

  /// No description provided for @distt.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get distt;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @phc.
  ///
  /// In en, this message translates to:
  /// **'PHC/CHC'**
  String get phc;

  /// No description provided for @subcenter.
  ///
  /// In en, this message translates to:
  /// **'Sub Center'**
  String get subcenter;

  /// No description provided for @rchsrno.
  ///
  /// In en, this message translates to:
  /// **'Sr. No. of EC in RCH Register'**
  String get rchsrno;

  /// No description provided for @crchsrno.
  ///
  /// In en, this message translates to:
  /// **'Sr. No. of Child in RCH Register'**
  String get crchsrno;

  /// No description provided for @rchsrnopw.
  ///
  /// In en, this message translates to:
  /// **'Sr. No. of PW in RCH Register'**
  String get rchsrnopw;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name of Woman'**
  String get name;

  /// No description provided for @total_mben_qrcode_mapped.
  ///
  /// In en, this message translates to:
  /// **'Women mapped with QR-Code:'**
  String get total_mben_qrcode_mapped;

  /// No description provided for @total_cben_qrcode_mapped.
  ///
  /// In en, this message translates to:
  /// **'Child mapped with QR-Code:'**
  String get total_cben_qrcode_mapped;

  /// No description provided for @lb_al_qr_code_search.
  ///
  /// In en, this message translates to:
  /// **'Search by Name, Mobile, RCH ID'**
  String get lb_al_qr_code_search;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Current Age (in yrs)'**
  String get age;

  /// No description provided for @mage.
  ///
  /// In en, this message translates to:
  /// **'Age at Marriage (in yrs)'**
  String get mage;

  /// No description provided for @adhar_details.
  ///
  /// In en, this message translates to:
  /// **'Aadhaar Card Details'**
  String get adhar_details;

  /// No description provided for @adhar.
  ///
  /// In en, this message translates to:
  /// **'Aadhaar Number'**
  String get adhar;

  /// No description provided for @enrollment.
  ///
  /// In en, this message translates to:
  /// **'Enrollment Number'**
  String get enrollment;

  /// No description provided for @ni.
  ///
  /// In en, this message translates to:
  /// **'Not Available'**
  String get ni;

  /// No description provided for @bank_details.
  ///
  /// In en, this message translates to:
  /// **'Bank Account Details'**
  String get bank_details;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @bank_name.
  ///
  /// In en, this message translates to:
  /// **'Bank Name'**
  String get bank_name;

  /// No description provided for @branch.
  ///
  /// In en, this message translates to:
  /// **'Branch Name'**
  String get branch;

  /// No description provided for @account_no.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get account_no;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **' Next'**
  String get next;

  /// No description provided for @hdetails.
  ///
  /// In en, this message translates to:
  /// **'Husband Details'**
  String get hdetails;

  /// No description provided for @na.
  ///
  /// In en, this message translates to:
  /// **'NA'**
  String get na;

  /// No description provided for @hname.
  ///
  /// In en, this message translates to:
  /// **'Name of Husband'**
  String get hname;

  /// No description provided for @hadhar.
  ///
  /// In en, this message translates to:
  /// **'Aadhar Card Details - Husband'**
  String get hadhar;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @whose_mobile.
  ///
  /// In en, this message translates to:
  /// **'Whose Mobile Number'**
  String get whose_mobile;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobile;

  /// No description provided for @landline.
  ///
  /// In en, this message translates to:
  /// **'LandLine Number'**
  String get landline;

  /// No description provided for @religion.
  ///
  /// In en, this message translates to:
  /// **'Religion'**
  String get religion;

  /// No description provided for @social_group.
  ///
  /// In en, this message translates to:
  /// **'Caste'**
  String get social_group;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @myear.
  ///
  /// In en, this message translates to:
  /// **'Marriage Year'**
  String get myear;

  /// No description provided for @bpl_status.
  ///
  /// In en, this message translates to:
  /// **'Economic Status'**
  String get bpl_status;

  /// No description provided for @apl.
  ///
  /// In en, this message translates to:
  /// **'APL'**
  String get apl;

  /// No description provided for @bpl.
  ///
  /// In en, this message translates to:
  /// **'BPL'**
  String get bpl;

  /// No description provided for @total_born.
  ///
  /// In en, this message translates to:
  /// **'Total No. of Children Born'**
  String get total_born;

  /// No description provided for @son.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get son;

  /// No description provided for @daughter.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get daughter;

  /// No description provided for @live_child.
  ///
  /// In en, this message translates to:
  /// **'No. of Live Children'**
  String get live_child;

  /// No description provided for @youngest_child.
  ///
  /// In en, this message translates to:
  /// **'Details of Youngest Child'**
  String get youngest_child;

  /// No description provided for @age_year.
  ///
  /// In en, this message translates to:
  /// **'Age (Years)'**
  String get age_year;

  /// No description provided for @age_month.
  ///
  /// In en, this message translates to:
  /// **'Age (Months)'**
  String get age_month;

  /// No description provided for @csex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get csex;

  /// No description provided for @boy.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get boy;

  /// No description provided for @girl.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get girl;

  /// No description provided for @sterlie.
  ///
  /// In en, this message translates to:
  /// **'Is the EC Infertile ?'**
  String get sterlie;

  /// No description provided for @refer.
  ///
  /// In en, this message translates to:
  /// **'Name of Referral Facility'**
  String get refer;

  /// No description provided for @pvtg_tagging.
  ///
  /// In en, this message translates to:
  /// **' PVTG Tagging'**
  String get pvtg_tagging;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @visit_date.
  ///
  /// In en, this message translates to:
  /// **'Date of Visit'**
  String get visit_date;

  /// No description provided for @visit_date1.
  ///
  /// In en, this message translates to:
  /// **'Please enter Date of Visit'**
  String get visit_date1;

  /// No description provided for @pregnant.
  ///
  /// In en, this message translates to:
  /// **'Woman is Pregnant ?'**
  String get pregnant;

  /// No description provided for @notknow.
  ///
  /// In en, this message translates to:
  /// **'Don\\\'t Know'**
  String get notknow;

  /// No description provided for @method.
  ///
  /// In en, this message translates to:
  /// **'Is any Method of Contraception being used?'**
  String get method;

  /// No description provided for @fplanning.
  ///
  /// In en, this message translates to:
  /// **'Method of Contraception '**
  String get fplanning;

  /// No description provided for @methodother.
  ///
  /// In en, this message translates to:
  /// **'Any Other Method'**
  String get methodother;

  /// No description provided for @pregnancy_test.
  ///
  /// In en, this message translates to:
  /// **'Is Pregnancy Test done'**
  String get pregnancy_test;

  /// No description provided for @test_result.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy Test Result'**
  String get test_result;

  /// No description provided for @start_date.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get start_date;

  /// No description provided for @cont.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get cont;

  /// No description provided for @select_state.
  ///
  /// In en, this message translates to:
  /// **'Select State'**
  String get select_state;

  /// No description provided for @lb_ls_eanmid.
  ///
  /// In en, this message translates to:
  /// **'Enter ANM ID'**
  String get lb_ls_eanmid;

  /// No description provided for @please_select_state.
  ///
  /// In en, this message translates to:
  /// **'Please select state'**
  String get please_select_state;

  /// No description provided for @lb_ma_peanmid.
  ///
  /// In en, this message translates to:
  /// **'Please enter ANM ID'**
  String get lb_ma_peanmid;

  /// No description provided for @correct_mobile.
  ///
  /// In en, this message translates to:
  /// **'Please enter correct mobile number'**
  String get correct_mobile;

  /// No description provided for @please_enter_mobile_number.
  ///
  /// In en, this message translates to:
  /// **'Please enter mobile number.'**
  String get please_enter_mobile_number;

  /// No description provided for @please_enter_otp.
  ///
  /// In en, this message translates to:
  /// **'Please enter OTP'**
  String get please_enter_otp;

  /// No description provided for @otp_not_sent.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid mobile number'**
  String get otp_not_sent;

  /// No description provided for @entered_otp_expired.
  ///
  /// In en, this message translates to:
  /// **'Entered OTP expired'**
  String get entered_otp_expired;

  /// No description provided for @get_otp.
  ///
  /// In en, this message translates to:
  /// **'Get OTP'**
  String get get_otp;

  /// No description provided for @enter_otp.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get enter_otp;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'SUBMIT'**
  String get submit;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'RESET'**
  String get reset;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'CANCEl'**
  String get cancel;

  /// No description provided for @unauthorized_user.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized User.'**
  String get unauthorized_user;

  /// No description provided for @otp_label_anm_mobile.
  ///
  /// In en, this message translates to:
  /// **'An OTP has been sent on mobile number {mobileNo} registered with ANM ID.'**
  String otp_label_anm_mobile(Object mobileNo);

  /// No description provided for @enter_mobile_number.
  ///
  /// In en, this message translates to:
  /// **'Enter mobile number'**
  String get enter_mobile_number;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'hi', 'ka', 'te'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'hi': return AppLocalizationsHi();
    case 'ka': return AppLocalizationsKa();
    case 'te': return AppLocalizationsTe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
