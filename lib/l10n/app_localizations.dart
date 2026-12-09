import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @campusEvents.
  ///
  /// In id, this message translates to:
  /// **'Kegiatan Kampus'**
  String get campusEvents;

  /// No description provided for @register.
  ///
  /// In id, this message translates to:
  /// **'Daftar'**
  String get register;

  /// No description provided for @cancelRegistration.
  ///
  /// In id, this message translates to:
  /// **'Batalkan Pendaftaran'**
  String get cancelRegistration;

  /// No description provided for @registrationSummary.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan Pendaftaran'**
  String get registrationSummary;

  /// No description provided for @studentName.
  ///
  /// In id, this message translates to:
  /// **'Nama Mahasiswa'**
  String get studentName;

  /// No description provided for @eventName.
  ///
  /// In id, this message translates to:
  /// **'Nama Kegiatan'**
  String get eventName;

  /// No description provided for @description.
  ///
  /// In id, this message translates to:
  /// **'Deskripsi'**
  String get description;

  /// No description provided for @joinedEvents.
  ///
  /// In id, this message translates to:
  /// **'Kegiatan Diikuti'**
  String get joinedEvents;

  /// No description provided for @location.
  ///
  /// In id, this message translates to:
  /// **'Lokasi'**
  String get location;

  /// No description provided for @darkMode.
  ///
  /// In id, this message translates to:
  /// **'Mode Gelap'**
  String get darkMode;

  /// No description provided for @enterStudentName.
  ///
  /// In id, this message translates to:
  /// **'Masukkan nama mahasiswa'**
  String get enterStudentName;

  /// No description provided for @enterPortal.
  ///
  /// In id, this message translates to:
  /// **'Masuk Portal Kegiatan'**
  String get enterPortal;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Pendaftaran Kegiatan Kampus'**
  String get welcomeSubtitle;

  /// No description provided for @eventDetail.
  ///
  /// In id, this message translates to:
  /// **'Detail Kegiatan'**
  String get eventDetail;

  /// No description provided for @profileSettings.
  ///
  /// In id, this message translates to:
  /// **'Profil & Pengaturan'**
  String get profileSettings;

  /// No description provided for @language.
  ///
  /// In id, this message translates to:
  /// **'Bahasa'**
  String get language;

  /// No description provided for @getLocation.
  ///
  /// In id, this message translates to:
  /// **'Ambil Lokasi'**
  String get getLocation;

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @noRegistrations.
  ///
  /// In id, this message translates to:
  /// **'Belum ada kegiatan yang diikuti'**
  String get noRegistrations;

  /// No description provided for @studentIdentity.
  ///
  /// In id, this message translates to:
  /// **'Identitas Mahasiswa'**
  String get studentIdentity;

  /// No description provided for @nameLabel.
  ///
  /// In id, this message translates to:
  /// **'Nama'**
  String get nameLabel;

  /// No description provided for @statusRegistered.
  ///
  /// In id, this message translates to:
  /// **'Terdaftar'**
  String get statusRegistered;

  /// No description provided for @statusNotRegistered.
  ///
  /// In id, this message translates to:
  /// **'Belum terdaftar'**
  String get statusNotRegistered;

  /// No description provided for @registeredSuccess.
  ///
  /// In id, this message translates to:
  /// **'Pendaftaran berhasil'**
  String get registeredSuccess;

  /// No description provided for @registeredOffline.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan di perangkat, gagal dikirim ke server'**
  String get registeredOffline;

  /// No description provided for @cancelledSuccess.
  ///
  /// In id, this message translates to:
  /// **'Pendaftaran dibatalkan'**
  String get cancelledSuccess;

  /// No description provided for @deletedSuccess.
  ///
  /// In id, this message translates to:
  /// **'Kegiatan dihapus'**
  String get deletedSuccess;

  /// No description provided for @loadFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal memuat data kegiatan'**
  String get loadFailed;

  /// No description provided for @retry.
  ///
  /// In id, this message translates to:
  /// **'Coba Lagi'**
  String get retry;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
