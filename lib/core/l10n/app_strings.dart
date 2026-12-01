import 'app_strings_base.dart';
import 'app_strings_ar.dart';
import 'app_strings_en.dart';

class AppStrings {
  static AppStringsBase i = AppStringsAr();
  static String languageCode = 'ar';

  static void setLocale(String languageCode) {
    AppStrings.languageCode = languageCode;
    if (languageCode == 'en') {
      i = AppStringsEn();
    } else {
      i = AppStringsAr();
    }
  }

  static String get appName => i.appName;
  static String get welcomeToShafeea => i.welcomeToShafeea;
  static String get platformDescription => i.platformDescription;
  static String get login => i.login;
  static String get createAccount => i.createAccount;
  static String get requestSession => i.requestSession;
  static String get accept => i.accept;
  static String get reject => i.reject;
  static String get sessionStarted => i.sessionStarted;
  static String get sessionEnded => i.sessionEnded;
  static String get incomingCall => i.incomingCall;
  static String get online => i.online;
  static String get offline => i.offline;
  static String get errorMarking => i.errorMarking;
  static String get memorization => i.memorization;
  static String get revision => i.revision;
  static String get userSignedInNavigateToHome => i.userSignedInNavigateToHome;
  static String get userNotSignedInNavigateToWelcome =>
      i.userNotSignedInNavigateToWelcome;
  static String get shafiAcademy => i.shafiAcademy;
  static String get welcomeToShafiAcademy => i.welcomeToShafiAcademy;
  static String get integratedEducationPlatformDescription =>
      i.integratedEducationPlatformDescription;
  static String get signIn => i.signIn;
  static String get createNewStudentAccount => i.createNewStudentAccount;
  static String get basicInformation => i.basicInformation;
  static String get threePartName => i.threePartName;
  static String get briefBio => i.briefBio;
  static String get loginDetails => i.loginDetails;
  static String get email => i.email;
  static String get username => i.username;
  static String get usernameRequired => i.usernameRequired;
  static String get usernameAlreadyTaken => i.usernameAlreadyTaken;
  static String get password => i.password;
  static String get confirmPassword => i.confirmPassword;
  static String get confirmPasswordRequired => i.confirmPasswordRequired;
  static String get passwordsDoNotMatch => i.passwordsDoNotMatch;
  static String get personalInformation => i.personalInformation;
  static String get dateOfBirth => i.dateOfBirth;
  static String get placeOfBirth => i.placeOfBirth;
  static String get countryOfResidence => i.countryOfResidence;
  static String get contactTitle => i.contactTitle;
  static String get phoneNumber => i.phoneNumber;
  static String get whatsapp => i.whatsapp;
  static String get preferredContactTime => i.preferredContactTime;
  static String get educationInfo => i.educationInfo;
  static String get educationTypeQualification => i.educationTypeQualification;
  static String get previousMemorizationPages => i.previousMemorizationPages;
  static String get joinShafaaPlatform => i.joinShafaaPlatform;
  static String get enterDetailsToCreateAccount =>
      i.enterDetailsToCreateAccount;
  static String get genderLabel => i.genderLabel;
  static String get genderMale => i.genderMale;
  static String get genderFemale => i.genderFemale;
  static String get registerAccount => i.registerAccount;
  static String get checkingAvailability => i.checkingAvailability;
  static String get usernameAvailable => i.usernameAvailable;
  static String get accountCreatedPleaseLogin => i.accountCreatedPleaseLogin;
  static String get registrationError => i.registrationError;
  static String get newStudent => i.newStudent;
  static String get loadingSchools => i.loadingSchools;
  static String get schoolLabel => i.schoolLabel;
  static String get independentNoSchool => i.independentNoSchool;
  static String get invalidEmailOrPhone => i.invalidEmailOrPhone;
  static String get phoneOrEmail => i.phoneOrEmail;
  static String get passwordResetLinkSentToEmail =>
      i.passwordResetLinkSentToEmail;
  static String get setButton => i.setButton;
  static String get changeAccount => i.changeAccount;
  static String get enterEmailOrUsername => i.enterEmailOrUsername;
  static String get invalidEmail => i.invalidEmail;
  static String get invalidEmailOrUsername => i.invalidEmailOrUsername;
  static String get emailOrUsername => i.emailOrUsername;
  static String get passwordTooShort => i.passwordTooShort;
  static String get loggedIn => i.loggedIn;
  static String get somethingWentWrong => i.somethingWentWrong;
  static String get forgotPasswordQuestion => i.forgotPasswordQuestion;
  static String get activationLinkResent => i.activationLinkResent;
  static String get failedToSend => i.failedToSend;
  static String get confirmYourEmail => i.confirmYourEmail;
  static String get weSentActivationLinkToEmail =>
      i.weSentActivationLinkToEmail;
  static String get clickLinkInEmailToContinue => i.clickLinkInEmailToContinue;
  static String get waitingForConfirmationCheckInboxAndSpam =>
      i.waitingForConfirmationCheckInboxAndSpam;
  static String get sendingEllipsis => i.sendingEllipsis;
  static String get resendActivationLink => i.resendActivationLink;
  static String get iveVerifiedRefreshStatus => i.iveVerifiedRefreshStatus;
  static String get logOut => i.logOut;
  static String get pleaseConfirmNewPassword => i.pleaseConfirmNewPassword;
  static String get passwordsDoNotMatch2 => i.passwordsDoNotMatch2;
  static String get passwordChangedSuccessfully =>
      i.passwordChangedSuccessfully;
  static String get failedToChangePassword => i.failedToChangePassword;
  static String get changePassword => i.changePassword;
  static String get currentPassword => i.currentPassword;
  static String get enterCurrentPassword => i.enterCurrentPassword;
  static String get pleaseEnterCurrentPassword => i.pleaseEnterCurrentPassword;
  static String get newPassword => i.newPassword;
  static String get enterNewPassword => i.enterNewPassword;
  static String get pleaseEnterNewPassword => i.pleaseEnterNewPassword;
  static String get passwordMustBeAtLeast6Chars =>
      i.passwordMustBeAtLeast6Chars;
  static String get confirmNewPassword => i.confirmNewPassword;
  static String get reenterNewPassword => i.reenterNewPassword;
  static String get cancel => i.cancel;
  static String get pleaseEnterEmailFirst => i.pleaseEnterEmailFirst;
  static String get loginFailed => i.loginFailed;
  static String get passwordResetLinkSent => i.passwordResetLinkSent;
  static String get failedToSendResetLink => i.failedToSendResetLink;
  static String get enterEmailOrUsername2 => i.enterEmailOrUsername2;
  static String get pleaseEnterEmailOrUsername => i.pleaseEnterEmailOrUsername;
  static String get enterPassword => i.enterPassword;
  static String get pleaseEnterPassword => i.pleaseEnterPassword;
  static String get rememberPassword => i.rememberPassword;
  static String get logoutFailed => i.logoutFailed;
  static String get confirmLogoutFromApp => i.confirmLogoutFromApp;
  static String get deleteStoredLoginData => i.deleteStoredLoginData;
  static String get savedUsernameAndPasswordWillBeDeleted =>
      i.savedUsernameAndPasswordWillBeDeleted;
  static String get stay => i.stay;
  static String get signedOutCredentialsRemoved =>
      i.signedOutCredentialsRemoved;
  static String get signedOut => i.signedOut;
  static String get errorTypes => i.errorTypes;
  static String get countLabel => i.countLabel;
  static String get close => i.close;
  static String get fromLabel => i.fromLabel;
  static String get toLabel => i.toLabel;
  static String get surahLabel => i.surahLabel;
  static String get pageLabel => i.pageLabel;
  static String get ayahLabel => i.ayahLabel;
  static String get loadingQuranData => i.loadingQuranData;
  static String get failedToLoadQuranData => i.failedToLoadQuranData;
  static String get resetSelection => i.resetSelection;
  static String get chooseMemorizationRange => i.chooseMemorizationRange;
  static String get tapToSelectRangeInstruction =>
      i.tapToSelectRangeInstruction;
  static String get numberOfPagesLabel => i.numberOfPagesLabel;
  static String get noRangeSelectedYet => i.noRangeSelectedYet;
  static String get confirm => i.confirm;
  static String get criteria => i.criteria;
  static String get amountMemorized => i.amountMemorized;
  static String get timePeriod => i.timePeriod;
  static String get timePeriodLabel => i.timePeriodLabel;
  static String get weekLabel => i.weekLabel;
  static String get timeRangeMonth => i.timeRangeMonth;
  static String get timeRangeQuarter => i.timeRangeQuarter;
  static String get timeRangeYear => i.timeRangeYear;
  static String get memorizationRange => i.memorizationRange;
  static String get unitPage => i.unitPage;
  static String get unitHizb => i.unitHizb;
  static String get unitJuz => i.unitJuz;
  static String get unitEntireMushaf => i.unitEntireMushaf;
  static String get trackingTypeLabel => i.trackingTypeLabel;
  static String get trackingMemorization => i.trackingMemorization;
  static String get trackingReview => i.trackingReview;
  static String get trackingRecitation => i.trackingRecitation;
  static String get monthJanuary => i.monthJanuary;
  static String get monthFebruary => i.monthFebruary;
  static String get monthMarch => i.monthMarch;
  static String get monthApril => i.monthApril;
  static String get monthMay => i.monthMay;
  static String get monthJune => i.monthJune;
  static String get monthJuly => i.monthJuly;
  static String get monthAugust => i.monthAugust;
  static String get monthSeptember => i.monthSeptember;
  static String get monthOctober => i.monthOctober;
  static String get monthNovember => i.monthNovember;
  static String get monthDecember => i.monthDecember;
  static String get noDataToDisplay => i.noDataToDisplay;
  static String get interactiveRecitationSession =>
      i.interactiveRecitationSession;
  static String get detailsLabel => i.detailsLabel;
  static String get typeHeader => i.typeHeader;
  static String get plannedLabel => i.plannedLabel;
  static String get actualLabel => i.actualLabel;
  static String get progressLabel => i.progressLabel;
  static String get gapLabel => i.gapLabel;
  static String get qualityLabel => i.qualityLabel;
  static String get closeButton => i.closeButton;
  static String get errorLoadingVersesData => i.errorLoadingVersesData;
  static String get noMistakesRecordedForTask => i.noMistakesRecordedForTask;
  static String get retryButton => i.retryButton;
  static String get helloImranGreeting => i.helloImranGreeting;
  static String get onlineRecitation => i.onlineRecitation;
  static String get recitationRequestSentToTeacher =>
      i.recitationRequestSentToTeacher;
  static String get reportLabel => i.reportLabel;
  static String get backLabel => i.backLabel;
  static String get indexLabel => i.indexLabel;
  static String get viewMistakesLabel => i.viewMistakesLabel;
  static String get moreLabel => i.moreLabel;
  static String get studentPerformanceAnalysisTitle =>
      i.studentPerformanceAnalysisTitle;
  static String get viewErrorStatisticsSubtitle =>
      i.viewErrorStatisticsSubtitle;
  static String get halaqaNameAlNoor => i.halaqaNameAlNoor;
  static String get halaqaNameAlFurqan => i.halaqaNameAlFurqan;
  static String get defaultFollowUpPlanName => i.defaultFollowUpPlanName;
  static String get studentPersonalProgressPlanDescription =>
      i.studentPersonalProgressPlanDescription;
  static String get studyPlanTypeDaily => i.studyPlanTypeDaily;
  static String get followUpPlan => i.followUpPlan;
  static String get followUpPlanTypeLabel => i.followUpPlanTypeLabel;
  static String get myProfileLabel => i.myProfileLabel;
  static String get myDailyPortionLabel => i.myDailyPortionLabel;
  static String get settingsLabel => i.settingsLabel;
  static String get trialModeUnderReviewMessage =>
      i.trialModeUnderReviewMessage;
  static String get latestAlertsTitle => i.latestAlertsTitle;
  static String get noNewAlertsMessage => i.noNewAlertsMessage;
  static String get todaysTasksTitle => i.todaysTasksTitle;
  static String get configurePlanTooltip => i.configurePlanTooltip;
  static String get accountUnderReviewSetPlanMessage =>
      i.accountUnderReviewSetPlanMessage;
  static String get startSetUpMemorizationPlanButton =>
      i.startSetUpMemorizationPlanButton;
  static String get tapHereCreateDailyReviewPlan =>
      i.tapHereCreateDailyReviewPlan;
  static String get tapHereCustomizeDailyReviewPlan =>
      i.tapHereCustomizeDailyReviewPlan;
  static String get configureFollowUpPlan => i.configureFollowUpPlan;
  static String get fromLabel2 => i.fromLabel2;
  static String get untilLabel => i.untilLabel;
  static String get surahLabel2 => i.surahLabel2;
  static String get pageLabel2 => i.pageLabel2;
  static String get ayahLabel2 => i.ayahLabel2;
  static String get profileTitle => i.profileTitle;
  static String get failedLoadDetails => i.failedLoadDetails;
  static String get accountUnderReviewNotice => i.accountUnderReviewNotice;
  static String get emailLabel => i.emailLabel;
  static String get whatsappNumberLabel => i.whatsappNumberLabel;
  static String get nationalityLabel => i.nationalityLabel;
  static String get cityLabel => i.cityLabel;
  static String get educationLevelLabel => i.educationLevelLabel;
  static String get editDetails => i.editDetails;
  static String get studentCircleTitle => i.studentCircleTitle;
  static String get progressPlanTitle => i.progressPlanTitle;
  static String get performanceIndicatorsTitle => i.performanceIndicatorsTitle;
  static String get performanceSegmentLabel => i.performanceSegmentLabel;
  static String get addStudyPlanButton => i.addStudyPlanButton;
  static String get cancelButton => i.cancelButton;
  static String get confirmAcceptanceTitle => i.confirmAcceptanceTitle;
  static String get confirmAcceptanceQuestion => i.confirmAcceptanceQuestion;
  static String get acceptButtonLabel => i.acceptButtonLabel;
  static String get averageLabel => i.averageLabel;
  static String get highestValueLabel => i.highestValueLabel;
  static String get lowestValueLabel => i.lowestValueLabel;
  static String get actualExecutedLegend => i.actualExecutedLegend;
  static String get noDataAvailable => i.noDataAvailable;
  static String get plannedAverageLabel => i.plannedAverageLabel;
  static String get actualAverageLabel => i.actualAverageLabel;
  static String get varianceRateLabel => i.varianceRateLabel;
  static String get studentHalaqaTitle => i.studentHalaqaTitle;
  static String get detailsLabel2 => i.detailsLabel2;
  static String get recitationTypeHeader => i.recitationTypeHeader;
  static String get unitHeader => i.unitHeader;
  static String get quantityHeader => i.quantityHeader;
  static String get dataManagementTitle => i.dataManagementTitle;
  static String get exportTabLabel => i.exportTabLabel;
  static String get importTabLabel => i.importTabLabel;
  static String get dataExportSuccessMessage => i.dataExportSuccessMessage;
  static String get dataToExportTitle => i.dataToExportTitle;
  static String get fileFormatTitle => i.fileFormatTitle;
  static String get exportingInProgressText => i.exportingInProgressText;
  static String get exportDataButton => i.exportDataButton;
  static String get dataFileTitle => i.dataFileTitle;
  static String get chooseFilePrompt => i.chooseFilePrompt;
  static String get fileSelectedReadyForImport => i.fileSelectedReadyForImport;
  static String get onConflictDuplicateDataTitle =>
      i.onConflictDuplicateDataTitle;
  static String get importingInProgressText => i.importingInProgressText;
  static String get startImportButton => i.startImportButton;
  static String get faqTitle => i.faqTitle;
  static String get requestSupportTagLabel => i.requestSupportTagLabel;
  static String get noFaqsFound => i.noFaqsFound;
  static String get privacyPolicy => i.privacyPolicy;
  static String get noPrivacyPolicyFound => i.noPrivacyPolicyFound;
  static String get fullDetails => i.fullDetails;
  static String get accountManagement => i.accountManagement;
  static String get editContactInfo => i.editContactInfo;
  static String get activeSessions => i.activeSessions;
  static String get noOtherActiveSessions => i.noOtherActiveSessions;
  static String get thisDeviceBullet => i.thisDeviceBullet;
  static String get appearance => i.appearance;
  static String get account => i.account;
  static String get accountSubtitle => i.accountSubtitle;
  static String get notificationsAndAlerts => i.notificationsAndAlerts;
  static String get enableNotifications => i.enableNotifications;
  static String get receiveLessonAndUpdateAlerts =>
      i.receiveLessonAndUpdateAlerts;
  static String get dataCenter => i.dataCenter;
  static String get importExportAppData => i.importExportAppData;
  static String get supportAndPrivacy => i.supportAndPrivacy;
  static String get dataAnalysis => i.dataAnalysis;
  static String get contributeToImproveApp => i.contributeToImproveApp;
  static String get termsOfUse => i.termsOfUse;
  static String get helpAndSupport => i.helpAndSupport;
  static String get noTermsOfUseFound => i.noTermsOfUseFound;
  static String get followUpData => i.followUpData;
  static String get ignoreOption => i.ignoreOption;
  static String get overwriteOption => i.overwriteOption;
  static String get ticketSubmittedSuccessfully =>
      i.ticketSubmittedSuccessfully;
  static String get ticketSubmissionFailed => i.ticketSubmissionFailed;
  static String get submitNewTicket => i.submitNewTicket;
  static String get subjectLabel => i.subjectLabel;
  static String get enterTicketSubjectHint => i.enterTicketSubjectHint;
  static String get pleaseEnterSubjectError => i.pleaseEnterSubjectError;
  static String get messageLabel => i.messageLabel;
  static String get enterTicketDetailsHint => i.enterTicketDetailsHint;
  static String get pleaseEnterMessageError => i.pleaseEnterMessageError;
  static String get sendButton => i.sendButton;
  static String get lightThemeLabel => i.lightThemeLabel;
  static String get darkThemeLabel => i.darkThemeLabel;
  static String get readingThemeLabel => i.readingThemeLabel;
}
