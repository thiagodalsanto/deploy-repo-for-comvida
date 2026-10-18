import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[Locale('pt')];

  /// No description provided for @appOfflineModeInfo.
  ///
  /// In pt, this message translates to:
  /// **'Sem conexão à Internet!'**
  String get appOfflineModeInfo;

  /// No description provided for @errorUnknown.
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro desconhecido! Por favor, tente novamente.'**
  String get errorUnknown;

  /// No description provided for @errorCouldNotOpenExternalResource.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir o recurso externo.'**
  String get errorCouldNotOpenExternalResource;

  /// No description provided for @errorStartDateAfterEndDate.
  ///
  /// In pt, this message translates to:
  /// **'Data de início posterior à data de fim.'**
  String get errorStartDateAfterEndDate;

  /// No description provided for @errorCouldNotOpenAttachment.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir o anexo.'**
  String get errorCouldNotOpenAttachment;

  /// No description provided for @errorCouldNotLoadData.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar os dados.'**
  String get errorCouldNotLoadData;

  /// No description provided for @errorCouldNotLoadVideo.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar o vídeo.'**
  String get errorCouldNotLoadVideo;

  /// No description provided for @errorCouldNotLoadAudio.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar o aúdio.'**
  String get errorCouldNotLoadAudio;

  /// No description provided for @labelWelcome.
  ///
  /// In pt, this message translates to:
  /// **'Bem-vindo'**
  String get labelWelcome;

  /// No description provided for @labelYes.
  ///
  /// In pt, this message translates to:
  /// **'Sim'**
  String get labelYes;

  /// No description provided for @labelNo.
  ///
  /// In pt, this message translates to:
  /// **'Não'**
  String get labelNo;

  /// No description provided for @labelMenu.
  ///
  /// In pt, this message translates to:
  /// **'Menu'**
  String get labelMenu;

  /// No description provided for @labelClose.
  ///
  /// In pt, this message translates to:
  /// **'Fechar'**
  String get labelClose;

  /// No description provided for @labelPrevious.
  ///
  /// In pt, this message translates to:
  /// **'Anterior'**
  String get labelPrevious;

  /// No description provided for @labelNext.
  ///
  /// In pt, this message translates to:
  /// **'Próximo'**
  String get labelNext;

  /// No description provided for @labelNoAnswer.
  ///
  /// In pt, this message translates to:
  /// **'Não responder'**
  String get labelNoAnswer;

  /// No description provided for @labelSubmit.
  ///
  /// In pt, this message translates to:
  /// **'Submeter'**
  String get labelSubmit;

  /// No description provided for @labelActions.
  ///
  /// In pt, this message translates to:
  /// **'Ações'**
  String get labelActions;

  /// No description provided for @labelAdd.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar'**
  String get labelAdd;

  /// No description provided for @labelEdit.
  ///
  /// In pt, this message translates to:
  /// **'Editar'**
  String get labelEdit;

  /// No description provided for @labelDelete.
  ///
  /// In pt, this message translates to:
  /// **'Eliminar'**
  String get labelDelete;

  /// No description provided for @labelSave.
  ///
  /// In pt, this message translates to:
  /// **'Guardar'**
  String get labelSave;

  /// No description provided for @labelClean.
  ///
  /// In pt, this message translates to:
  /// **'Limpar'**
  String get labelClean;

  /// No description provided for @labelApply.
  ///
  /// In pt, this message translates to:
  /// **'Aplicar'**
  String get labelApply;

  /// No description provided for @labelCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get labelCancel;

  /// No description provided for @labelDetails.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes'**
  String get labelDetails;

  /// No description provided for @labelDismiss.
  ///
  /// In pt, this message translates to:
  /// **'Dispensar'**
  String get labelDismiss;

  /// No description provided for @labelConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get labelConfirm;

  /// No description provided for @labelCreate.
  ///
  /// In pt, this message translates to:
  /// **'Criar'**
  String get labelCreate;

  /// No description provided for @labelOpenExternalResource.
  ///
  /// In pt, this message translates to:
  /// **'Abrir recurso externo'**
  String get labelOpenExternalResource;

  /// No description provided for @labelPressForDetails.
  ///
  /// In pt, this message translates to:
  /// **'Pressione para mais detalhes'**
  String get labelPressForDetails;

  /// No description provided for @labelPressForAnswer.
  ///
  /// In pt, this message translates to:
  /// **'Pressione para ver a resposta'**
  String get labelPressForAnswer;

  /// No description provided for @labelPressToVisitWebsite.
  ///
  /// In pt, this message translates to:
  /// **'Pressione para visitar o site'**
  String get labelPressToVisitWebsite;

  /// No description provided for @labelUnnamed.
  ///
  /// In pt, this message translates to:
  /// **'Sem nome'**
  String get labelUnnamed;

  /// No description provided for @labelNotApplicable.
  ///
  /// In pt, this message translates to:
  /// **'N/A'**
  String get labelNotApplicable;

  /// No description provided for @labelAnswer.
  ///
  /// In pt, this message translates to:
  /// **'Resposta'**
  String get labelAnswer;

  /// No description provided for @labelOptions.
  ///
  /// In pt, this message translates to:
  /// **'Opções'**
  String get labelOptions;

  /// No description provided for @labelProblemNumber.
  ///
  /// In pt, this message translates to:
  /// **'Problema {number}'**
  String labelProblemNumber(Object number);

  /// No description provided for @labelCreatedAgo.
  ///
  /// In pt, this message translates to:
  /// **'Criado {timeAgo}'**
  String labelCreatedAgo(String timeAgo);

  /// No description provided for @labelAddedAgo.
  ///
  /// In pt, this message translates to:
  /// **'Adicionado {timeAgo}'**
  String labelAddedAgo(String timeAgo);

  /// No description provided for @labelStartedAgo.
  ///
  /// In pt, this message translates to:
  /// **'Iniciado {timeAgo}'**
  String labelStartedAgo(String timeAgo);

  /// No description provided for @labelFinishedAgo.
  ///
  /// In pt, this message translates to:
  /// **'Finalizado {timeAgo}'**
  String labelFinishedAgo(String timeAgo);

  /// No description provided for @labelCurrentOfN.
  ///
  /// In pt, this message translates to:
  /// **'{current} de {n}'**
  String labelCurrentOfN(int current, int n);

  /// No description provided for @datetimeIntervalToday.
  ///
  /// In pt, this message translates to:
  /// **'Hoje'**
  String get datetimeIntervalToday;

  /// No description provided for @datetimeIntervalYesterday.
  ///
  /// In pt, this message translates to:
  /// **'Ontem'**
  String get datetimeIntervalYesterday;

  /// No description provided for @datetimeIntervalLastWeek.
  ///
  /// In pt, this message translates to:
  /// **'Última semana'**
  String get datetimeIntervalLastWeek;

  /// No description provided for @datetimeIntervalLastMonth.
  ///
  /// In pt, this message translates to:
  /// **'Último mês'**
  String get datetimeIntervalLastMonth;

  /// No description provided for @datetimeIntervalCustom.
  ///
  /// In pt, this message translates to:
  /// **'Personalizado'**
  String get datetimeIntervalCustom;

  /// No description provided for @listFilters.
  ///
  /// In pt, this message translates to:
  /// **'Filtros'**
  String get listFilters;

  /// No description provided for @listFilterInterval.
  ///
  /// In pt, this message translates to:
  /// **'Intervalo'**
  String get listFilterInterval;

  /// No description provided for @listFilterStartDate.
  ///
  /// In pt, this message translates to:
  /// **'Data de início'**
  String get listFilterStartDate;

  /// No description provided for @listFilterEndDate.
  ///
  /// In pt, this message translates to:
  /// **'Data de fim'**
  String get listFilterEndDate;

  /// No description provided for @navigationProgressLabel.
  ///
  /// In pt, this message translates to:
  /// **'Progresso'**
  String get navigationProgressLabel;

  /// No description provided for @navigationGoalsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Metas'**
  String get navigationGoalsLabel;

  /// No description provided for @navigationDiaryLabel.
  ///
  /// In pt, this message translates to:
  /// **'Diário'**
  String get navigationDiaryLabel;

  /// No description provided for @navigationRemindersLabel.
  ///
  /// In pt, this message translates to:
  /// **'Lembretes'**
  String get navigationRemindersLabel;

  /// No description provided for @drawerOptionTestimonialsSurvivors.
  ///
  /// In pt, this message translates to:
  /// **'Testemunhos de sobreviventes'**
  String get drawerOptionTestimonialsSurvivors;

  /// No description provided for @drawerOptionTestimonialsCaregivers.
  ///
  /// In pt, this message translates to:
  /// **'Testemunhos de cuidadores'**
  String get drawerOptionTestimonialsCaregivers;

  /// No description provided for @drawerOptionTestimonialsFavorites.
  ///
  /// In pt, this message translates to:
  /// **'Testemunhos favoritos'**
  String get drawerOptionTestimonialsFavorites;

  /// No description provided for @drawerOptionGlossary.
  ///
  /// In pt, this message translates to:
  /// **'Glossário'**
  String get drawerOptionGlossary;

  /// No description provided for @drawerOptionCommonQuestions.
  ///
  /// In pt, this message translates to:
  /// **'Perguntas Frequentes'**
  String get drawerOptionCommonQuestions;

  /// No description provided for @drawerOptionUsefulLinks.
  ///
  /// In pt, this message translates to:
  /// **'Páginas web úteis'**
  String get drawerOptionUsefulLinks;

  /// No description provided for @drawerOptionOnboarding.
  ///
  /// In pt, this message translates to:
  /// **'Guia inicial'**
  String get drawerOptionOnboarding;

  /// No description provided for @drawerOptionSettings.
  ///
  /// In pt, this message translates to:
  /// **'Definições'**
  String get drawerOptionSettings;

  /// No description provided for @drawerOptionLogout.
  ///
  /// In pt, this message translates to:
  /// **'Terminar sessão'**
  String get drawerOptionLogout;

  /// No description provided for @authLogin.
  ///
  /// In pt, this message translates to:
  /// **'Iniciar Sessão'**
  String get authLogin;

  /// No description provided for @authSignUp.
  ///
  /// In pt, this message translates to:
  /// **'Criar Conta'**
  String get authSignUp;

  /// No description provided for @authSelectUserType.
  ///
  /// In pt, this message translates to:
  /// **'Eu sou um...'**
  String get authSelectUserType;

  /// No description provided for @authUserTypeSurvivor.
  ///
  /// In pt, this message translates to:
  /// **'Sobrevivente'**
  String get authUserTypeSurvivor;

  /// No description provided for @authUserTypeCaregiver.
  ///
  /// In pt, this message translates to:
  /// **'Familiar / Cuidador'**
  String get authUserTypeCaregiver;

  /// No description provided for @authUserFieldEmail.
  ///
  /// In pt, this message translates to:
  /// **'Endereço de e-mail'**
  String get authUserFieldEmail;

  /// No description provided for @authUserFieldPassword.
  ///
  /// In pt, this message translates to:
  /// **'Palavra-passe'**
  String get authUserFieldPassword;

  /// No description provided for @authSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Sessão iniciada com sucesso!'**
  String get authSuccess;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In pt, this message translates to:
  /// **'Credenciais inválidas!'**
  String get authInvalidCredentials;

  /// No description provided for @authExpired.
  ///
  /// In pt, this message translates to:
  /// **'Sessão expirada!'**
  String get authExpired;

  /// No description provided for @authUserTypeNotSupporter.
  ///
  /// In pt, this message translates to:
  /// **'Tipo de utilizador não suportado!'**
  String get authUserTypeNotSupporter;

  /// No description provided for @userTypeSurvivor.
  ///
  /// In pt, this message translates to:
  /// **'Sobrevivente'**
  String get userTypeSurvivor;

  /// No description provided for @userTypeCaregiver.
  ///
  /// In pt, this message translates to:
  /// **'Cuidador'**
  String get userTypeCaregiver;

  /// No description provided for @userTypeHealthcareProfessional.
  ///
  /// In pt, this message translates to:
  /// **'Profissional de saúde'**
  String get userTypeHealthcareProfessional;

  /// No description provided for @userTypeAdmin.
  ///
  /// In pt, this message translates to:
  /// **'Administrador'**
  String get userTypeAdmin;

  /// No description provided for @userGenderMale.
  ///
  /// In pt, this message translates to:
  /// **'Masculino'**
  String get userGenderMale;

  /// No description provided for @userGenderFemale.
  ///
  /// In pt, this message translates to:
  /// **'Feminino'**
  String get userGenderFemale;

  /// No description provided for @userGenderOther.
  ///
  /// In pt, this message translates to:
  /// **'Outro'**
  String get userGenderOther;

  /// No description provided for @signUpPasswordHintHasMinLengthEight.
  ///
  /// In pt, this message translates to:
  /// **'Contém pelo menos 8 caracteres'**
  String get signUpPasswordHintHasMinLengthEight;

  /// No description provided for @signUpPasswordHintHasOneLowercase.
  ///
  /// In pt, this message translates to:
  /// **'Contém pelo menos 1 carácter minúsculo'**
  String get signUpPasswordHintHasOneLowercase;

  /// No description provided for @signUpPasswordHintHasOneUppercase.
  ///
  /// In pt, this message translates to:
  /// **'Contém pelo menos 1 carácter maiúsculo'**
  String get signUpPasswordHintHasOneUppercase;

  /// No description provided for @signUpPasswordHintHasOneNumber.
  ///
  /// In pt, this message translates to:
  /// **'Contém pelo menos 1 número'**
  String get signUpPasswordHintHasOneNumber;

  /// No description provided for @signUpPasswordHintHasOneSymbol.
  ///
  /// In pt, this message translates to:
  /// **'Contém pelo menos 1 carácter especial'**
  String get signUpPasswordHintHasOneSymbol;

  /// No description provided for @signUpPasswordErrorPasswordRequirementsNotMeet.
  ///
  /// In pt, this message translates to:
  /// **'A palavra-passe não cumpre os requisitos.'**
  String get signUpPasswordErrorPasswordRequirementsNotMeet;

  /// No description provided for @signUpAgeGroupLessThan21.
  ///
  /// In pt, this message translates to:
  /// **'Menos de 21 anos'**
  String get signUpAgeGroupLessThan21;

  /// No description provided for @signUpAgeGroupBetween21And30.
  ///
  /// In pt, this message translates to:
  /// **'Entre os 21 e os 30 anos'**
  String get signUpAgeGroupBetween21And30;

  /// No description provided for @signUpAgeGroupBetween31And40.
  ///
  /// In pt, this message translates to:
  /// **'Entre os 31 e os 40 anos'**
  String get signUpAgeGroupBetween31And40;

  /// No description provided for @signUpAgeGroupBetween41And50.
  ///
  /// In pt, this message translates to:
  /// **'Entre os 41 e os 50 anos'**
  String get signUpAgeGroupBetween41And50;

  /// No description provided for @signUpAgeGroupBetween51And60.
  ///
  /// In pt, this message translates to:
  /// **'Entre os 51 e os 60 anos'**
  String get signUpAgeGroupBetween51And60;

  /// No description provided for @signUpAgeGroupBetween61And70.
  ///
  /// In pt, this message translates to:
  /// **'Entre os 61 e os 70 anos'**
  String get signUpAgeGroupBetween61And70;

  /// No description provided for @signUpAgeGroupBetween71And80.
  ///
  /// In pt, this message translates to:
  /// **'Entre os 71 e os 80 anos'**
  String get signUpAgeGroupBetween71And80;

  /// No description provided for @signUpAgeGroupMoreThan80.
  ///
  /// In pt, this message translates to:
  /// **'Mais de 80 anos'**
  String get signUpAgeGroupMoreThan80;

  /// No description provided for @signUpStepEmailTitle.
  ///
  /// In pt, this message translates to:
  /// **'Indique o seu e-mail'**
  String get signUpStepEmailTitle;

  /// No description provided for @signUpStepEmailLabel.
  ///
  /// In pt, this message translates to:
  /// **'Endereço de e-mail'**
  String get signUpStepEmailLabel;

  /// No description provided for @signUpStepPasswordTitle.
  ///
  /// In pt, this message translates to:
  /// **'Indique a sua palavra-passe'**
  String get signUpStepPasswordTitle;

  /// No description provided for @signUpStepPasswordSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, crie uma palavra-passe segura respeitando os critérios abaixo.'**
  String get signUpStepPasswordSubtitle;

  /// No description provided for @signUpStepPasswordLabel.
  ///
  /// In pt, this message translates to:
  /// **'Palavra-passe'**
  String get signUpStepPasswordLabel;

  /// No description provided for @signUpStepPrivacyTitle.
  ///
  /// In pt, this message translates to:
  /// **'Política de privacidade'**
  String get signUpStepPrivacyTitle;

  /// No description provided for @signUpStepNameTitle.
  ///
  /// In pt, this message translates to:
  /// **'Indique o seu nome'**
  String get signUpStepNameTitle;

  /// No description provided for @signUpStepNameLabel.
  ///
  /// In pt, this message translates to:
  /// **'Primeiro e último nome'**
  String get signUpStepNameLabel;

  /// No description provided for @signUpStepAgeGroupTitle.
  ///
  /// In pt, this message translates to:
  /// **'Indique a sua faixa etária'**
  String get signUpStepAgeGroupTitle;

  /// No description provided for @signUpStepGenderTitle.
  ///
  /// In pt, this message translates to:
  /// **'Indique o seu género'**
  String get signUpStepGenderTitle;

  /// No description provided for @signUpStepLastStrokeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Indique quando teve o seu último AVC'**
  String get signUpStepLastStrokeTitle;

  /// No description provided for @signUpStepMoreThanOneStrokeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Indique se já teve mais de 1 AVC'**
  String get signUpStepMoreThanOneStrokeTitle;

  /// No description provided for @signUpStepAutonomyLevelTitle.
  ///
  /// In pt, this message translates to:
  /// **'Indique o seu nível de autonomia'**
  String get signUpStepAutonomyLevelTitle;

  /// No description provided for @signUpStepReviewTitle.
  ///
  /// In pt, this message translates to:
  /// **'Confirme os seus dados'**
  String get signUpStepReviewTitle;

  /// No description provided for @signUpEmailConflict.
  ///
  /// In pt, this message translates to:
  /// **'Endereço de e-mail já está a ser utilizado!'**
  String get signUpEmailConflict;

  /// No description provided for @signUpSurvivorSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Sobrevivente criado com sucesso!'**
  String get signUpSurvivorSuccess;

  /// No description provided for @signUpCaregiverSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Cuidador criado com sucesso!'**
  String get signUpCaregiverSuccess;

  /// No description provided for @signUpStepLabel.
  ///
  /// In pt, this message translates to:
  /// **'Etapa {current} de {n}'**
  String signUpStepLabel(int current, int n);

  /// No description provided for @survivorLastStroke.
  ///
  /// In pt, this message translates to:
  /// **'Data do último AVC'**
  String get survivorLastStroke;

  /// No description provided for @survivorMoreThanOneStroke.
  ///
  /// In pt, this message translates to:
  /// **'Já teve mais do que um AVC?'**
  String get survivorMoreThanOneStroke;

  /// No description provided for @survivorAutonomyLevel.
  ///
  /// In pt, this message translates to:
  /// **'Nível de autonomia'**
  String get survivorAutonomyLevel;

  /// No description provided for @survivorLastStrokeLessThan1Month.
  ///
  /// In pt, this message translates to:
  /// **'Há menos de 1 mês'**
  String get survivorLastStrokeLessThan1Month;

  /// No description provided for @survivorLastStrokeLessThan3Months.
  ///
  /// In pt, this message translates to:
  /// **'Há menos de 3 meses'**
  String get survivorLastStrokeLessThan3Months;

  /// No description provided for @survivorLastStrokeLessThan6Months.
  ///
  /// In pt, this message translates to:
  /// **'Há menos de 6 meses'**
  String get survivorLastStrokeLessThan6Months;

  /// No description provided for @survivorLastStrokeLessThan1Year.
  ///
  /// In pt, this message translates to:
  /// **'Há menos de 1 ano'**
  String get survivorLastStrokeLessThan1Year;

  /// No description provided for @survivorLastStrokeLessThan2Years.
  ///
  /// In pt, this message translates to:
  /// **'Há menos de 2 anos'**
  String get survivorLastStrokeLessThan2Years;

  /// No description provided for @survivorLastStrokeMoreThan2Years.
  ///
  /// In pt, this message translates to:
  /// **'Há mais de 2 anos'**
  String get survivorLastStrokeMoreThan2Years;

  /// No description provided for @survivorAutonomyLevelNoSymptoms.
  ///
  /// In pt, this message translates to:
  /// **'Sem sintomas'**
  String get survivorAutonomyLevelNoSymptoms;

  /// No description provided for @survivorAutonomyLevelNoSymptomsDescription.
  ///
  /// In pt, this message translates to:
  /// **'Não apresenta sintomas de AVC.'**
  String get survivorAutonomyLevelNoSymptomsDescription;

  /// No description provided for @survivorAutonomyLevelSymptomsWithoutSignificantDisability.
  ///
  /// In pt, this message translates to:
  /// **'Sintomas sem incapacidade significativa'**
  String get survivorAutonomyLevelSymptomsWithoutSignificantDisability;

  /// No description provided for @survivorAutonomyLevelSymptomsWithoutSignificantDisabilityDescription.
  ///
  /// In pt, this message translates to:
  /// **'É capaz de realizar todas as atividades apesar de apresentar sintomas.'**
  String
  get survivorAutonomyLevelSymptomsWithoutSignificantDisabilityDescription;

  /// No description provided for @survivorAutonomyLevelMildDisability.
  ///
  /// In pt, this message translates to:
  /// **'Incapacidade leve'**
  String get survivorAutonomyLevelMildDisability;

  /// No description provided for @survivorAutonomyLevelMildDisabilityDescription.
  ///
  /// In pt, this message translates to:
  /// **'Tem dificuldade em realizar algumas atividades, porém, é independente no auto-cuidado.'**
  String get survivorAutonomyLevelMildDisabilityDescription;

  /// No description provided for @survivorAutonomyLevelModerateDisability.
  ///
  /// In pt, this message translates to:
  /// **'Incapacidade moderada'**
  String get survivorAutonomyLevelModerateDisability;

  /// No description provided for @survivorAutonomyLevelModerateDisabilityDescription.
  ///
  /// In pt, this message translates to:
  /// **'Requer alguma ajuda, porém, é capaz de andar sem ajuda (pode usar auxiliar como bengala ou andarilho).'**
  String get survivorAutonomyLevelModerateDisabilityDescription;

  /// No description provided for @survivorAutonomyLevelMajorDisability.
  ///
  /// In pt, this message translates to:
  /// **'Incapacidade grave'**
  String get survivorAutonomyLevelMajorDisability;

  /// No description provided for @survivorAutonomyLevelMajorDisabilityDescription.
  ///
  /// In pt, this message translates to:
  /// **'Não consegue andar e realizar atividades de auto-cuidado.'**
  String get survivorAutonomyLevelMajorDisabilityDescription;

  /// No description provided for @survivorAutonomyLevelSevereDisability.
  ///
  /// In pt, this message translates to:
  /// **'Incapacidade severa'**
  String get survivorAutonomyLevelSevereDisability;

  /// No description provided for @survivorAutonomyLevelSevereDisabilityDescription.
  ///
  /// In pt, this message translates to:
  /// **'Imobilizado/a na cama.'**
  String get survivorAutonomyLevelSevereDisabilityDescription;

  /// No description provided for @onboardingTitle.
  ///
  /// In pt, this message translates to:
  /// **'Introdução'**
  String get onboardingTitle;

  /// No description provided for @onboardingView.
  ///
  /// In pt, this message translates to:
  /// **'Visualizar introdução'**
  String get onboardingView;

  /// No description provided for @onboardingWhatIsAStrokeTitle.
  ///
  /// In pt, this message translates to:
  /// **'O que é um AVC?'**
  String get onboardingWhatIsAStrokeTitle;

  /// No description provided for @onboardingWhatIsEssentialAboutStrokeTitle.
  ///
  /// In pt, this message translates to:
  /// **'O que é essencial sobre o AVC'**
  String get onboardingWhatIsEssentialAboutStrokeTitle;

  /// No description provided for @onboardingAccessibilityTitle.
  ///
  /// In pt, this message translates to:
  /// **'Acessibilidade'**
  String get onboardingAccessibilityTitle;

  /// No description provided for @onboardingAccessibilityHint.
  ///
  /// In pt, this message translates to:
  /// **'Personalize as definições de acessibilidade do seu dispositivo para que este melhor se adapte aos seus desafios atuais.'**
  String get onboardingAccessibilityHint;

  /// No description provided for @onboardingOpenSettingsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Abrir definições'**
  String get onboardingOpenSettingsLabel;

  /// No description provided for @onboardingPlatformNotSupported.
  ///
  /// In pt, this message translates to:
  /// **'A plataforma não é suportada.'**
  String get onboardingPlatformNotSupported;

  /// No description provided for @fieldMarketingLabel.
  ///
  /// In pt, this message translates to:
  /// **'E-mails de marketing'**
  String get fieldMarketingLabel;

  /// No description provided for @fieldEmailLabel.
  ///
  /// In pt, this message translates to:
  /// **'E-mail'**
  String get fieldEmailLabel;

  /// No description provided for @fieldNameLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nome'**
  String get fieldNameLabel;

  /// No description provided for @fieldAgeGroupLabel.
  ///
  /// In pt, this message translates to:
  /// **'Faixa etária'**
  String get fieldAgeGroupLabel;

  /// No description provided for @fieldGenderLabel.
  ///
  /// In pt, this message translates to:
  /// **'Género'**
  String get fieldGenderLabel;

  /// No description provided for @fieldLastStrokeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Último AVC'**
  String get fieldLastStrokeLabel;

  /// No description provided for @fieldMoreThanOneStrokeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Mais de 1 AVC'**
  String get fieldMoreThanOneStrokeLabel;

  /// No description provided for @fieldAutonomyLevelLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nível de autonomia'**
  String get fieldAutonomyLevelLabel;

  /// No description provided for @fieldCreatedAtLabel.
  ///
  /// In pt, this message translates to:
  /// **'Registado em'**
  String get fieldCreatedAtLabel;

  /// No description provided for @fieldUpdatedAtLabel.
  ///
  /// In pt, this message translates to:
  /// **'Atualizado em'**
  String get fieldUpdatedAtLabel;

  /// No description provided for @progressTitle.
  ///
  /// In pt, this message translates to:
  /// **'Progresso'**
  String get progressTitle;

  /// No description provided for @progressHeader.
  ///
  /// In pt, this message translates to:
  /// **'Acompanhe o seu progresso!'**
  String get progressHeader;

  /// No description provided for @progressCardActiveGoalsTitle.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =0{Metas ativas} =1{Meta ativa} other{Metas ativas}}'**
  String progressCardActiveGoalsTitle(int count);

  /// No description provided for @progressCardAchievedGoalsTitle.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =0{Metas atingidas} =1{Meta atingida} other{Metas atingidas}}'**
  String progressCardAchievedGoalsTitle(int count);

  /// No description provided for @progressCardAchievedGoalsSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'De um total de {total}'**
  String progressCardAchievedGoalsSubtitle(int total);

  /// No description provided for @progressCardTotalRemindersTitle.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =0{Lembretes registados} =1{Lembrete registado} other{Lembretes registados}}'**
  String progressCardTotalRemindersTitle(int count);

  /// No description provided for @progressCardDiaryEntriesTitle.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =0{Entradas no diário} =1{Entrada no diário} other{Entradas no diário}}'**
  String progressCardDiaryEntriesTitle(int count);

  /// No description provided for @progressCardDiaryEntriesSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Este mês'**
  String get progressCardDiaryEntriesSubtitle;

  /// No description provided for @goalsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Metas'**
  String get goalsTitle;

  /// No description provided for @goalsShowOnlyAchieved.
  ///
  /// In pt, this message translates to:
  /// **'Mostrar apenas metas atingidas'**
  String get goalsShowOnlyAchieved;

  /// No description provided for @goalsNewLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nova meta'**
  String get goalsNewLabel;

  /// No description provided for @goalsEditLabel.
  ///
  /// In pt, this message translates to:
  /// **'Editar meta'**
  String get goalsEditLabel;

  /// No description provided for @goalsCreateEntryHeader.
  ///
  /// In pt, this message translates to:
  /// **'Defina a sua próxima meta...'**
  String get goalsCreateEntryHeader;

  /// No description provided for @goalsCreateSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Meta registada com sucesso!'**
  String get goalsCreateSuccessMessage;

  /// No description provided for @goalsEditSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Meta editada com sucesso!'**
  String get goalsEditSuccessMessage;

  /// No description provided for @goalsEdit.
  ///
  /// In pt, this message translates to:
  /// **'Editar meta'**
  String get goalsEdit;

  /// No description provided for @goalsDelete.
  ///
  /// In pt, this message translates to:
  /// **'Eliminar meta'**
  String get goalsDelete;

  /// No description provided for @goalsDeleteConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Tem a certeza que pretende eliminar esta meta?'**
  String get goalsDeleteConfirm;

  /// No description provided for @goalsDeleteSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Meta eliminada com sucesso!'**
  String get goalsDeleteSuccessMessage;

  /// No description provided for @goalsNextStep.
  ///
  /// In pt, this message translates to:
  /// **'Avançar etapa'**
  String get goalsNextStep;

  /// No description provided for @goalsNextStepConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Tem a certeza que pretende avançar para a próxima etapa?'**
  String get goalsNextStepConfirm;

  /// No description provided for @goalsNextStepSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Etapa avançads com sucesso!'**
  String get goalsNextStepSuccessMessage;

  /// No description provided for @goalsNoNextStep.
  ///
  /// In pt, this message translates to:
  /// **'Não há mais etapas para avançar!'**
  String get goalsNoNextStep;

  /// No description provided for @goalsTabDetails.
  ///
  /// In pt, this message translates to:
  /// **'Meta'**
  String get goalsTabDetails;

  /// No description provided for @goalsTabMotivations.
  ///
  /// In pt, this message translates to:
  /// **'Motivações'**
  String get goalsTabMotivations;

  /// No description provided for @goalsTabSteps.
  ///
  /// In pt, this message translates to:
  /// **'Etapas'**
  String get goalsTabSteps;

  /// No description provided for @goalsFieldGoalLabel.
  ///
  /// In pt, this message translates to:
  /// **'Meta'**
  String get goalsFieldGoalLabel;

  /// No description provided for @goalsFieldStartedAtLabel.
  ///
  /// In pt, this message translates to:
  /// **'Data de início'**
  String get goalsFieldStartedAtLabel;

  /// No description provided for @goalsFieldFinishedAtLabel.
  ///
  /// In pt, this message translates to:
  /// **'Data de fim'**
  String get goalsFieldFinishedAtLabel;

  /// No description provided for @goalsFieldCurrentStep.
  ///
  /// In pt, this message translates to:
  /// **'Etapa atual'**
  String get goalsFieldCurrentStep;

  /// No description provided for @goalsFieldFinishedSteps.
  ///
  /// In pt, this message translates to:
  /// **'Etapas atingidos'**
  String get goalsFieldFinishedSteps;

  /// No description provided for @goalsFieldDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Descrição'**
  String get goalsFieldDescriptionLabel;

  /// No description provided for @goalsFieldStepDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Descrição etapa'**
  String get goalsFieldStepDescriptionLabel;

  /// No description provided for @goalsFieldStepNumberLabel.
  ///
  /// In pt, this message translates to:
  /// **'Etapa número'**
  String get goalsFieldStepNumberLabel;

  /// No description provided for @goalsFieldNotesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Notas'**
  String get goalsFieldNotesLabel;

  /// No description provided for @goalsAddMotivation.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar motivação'**
  String get goalsAddMotivation;

  /// No description provided for @goalsMotivationsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Motivações'**
  String get goalsMotivationsTitle;

  /// No description provided for @goalsMotivationsNewLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nova motivação'**
  String get goalsMotivationsNewLabel;

  /// No description provided for @goalsMotivationsEditLabel.
  ///
  /// In pt, this message translates to:
  /// **'Editar motivação'**
  String get goalsMotivationsEditLabel;

  /// No description provided for @goalsMotivationsCreateEntryHeader.
  ///
  /// In pt, this message translates to:
  /// **'Defina o que o motiva...'**
  String get goalsMotivationsCreateEntryHeader;

  /// No description provided for @goalsMotivationsCreateSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Motivação registada com sucesso!'**
  String get goalsMotivationsCreateSuccessMessage;

  /// No description provided for @goalsMotivationsEditSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Motivação editada com sucesso!'**
  String get goalsMotivationsEditSuccessMessage;

  /// No description provided for @goalsMotivationsDelete.
  ///
  /// In pt, this message translates to:
  /// **'Eliminar motivação'**
  String get goalsMotivationsDelete;

  /// No description provided for @goalsMotivationsDeleteConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Tem a certeza que pretende eliminar esta motivação?'**
  String get goalsMotivationsDeleteConfirm;

  /// No description provided for @goalsMotivationsDeleteSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Motivação eliminada com sucesso!'**
  String get goalsMotivationsDeleteSuccessMessage;

  /// No description provided for @goalsAddStep.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar etapa'**
  String get goalsAddStep;

  /// No description provided for @goalsStepsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Etapas'**
  String get goalsStepsTitle;

  /// No description provided for @goalsStepsNewLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nova etapa'**
  String get goalsStepsNewLabel;

  /// No description provided for @goalsStepsEditLabel.
  ///
  /// In pt, this message translates to:
  /// **'Editar etapa'**
  String get goalsStepsEditLabel;

  /// No description provided for @goalsStepsCreateEntryHeader.
  ///
  /// In pt, this message translates to:
  /// **'Defina o seu próximo passo...'**
  String get goalsStepsCreateEntryHeader;

  /// No description provided for @goalsStepsCreateSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Etapa registada com sucesso!'**
  String get goalsStepsCreateSuccessMessage;

  /// No description provided for @goalsStepsEditSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Etapa editada com sucesso!'**
  String get goalsStepsEditSuccessMessage;

  /// No description provided for @goalsStepsDelete.
  ///
  /// In pt, this message translates to:
  /// **'Eliminar etapa'**
  String get goalsStepsDelete;

  /// No description provided for @goalsStepsDeleteConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Tem a certeza que pretende eliminar esta etapa?'**
  String get goalsStepsDeleteConfirm;

  /// No description provided for @goalsStepsDeleteSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Etapa eliminada com sucesso!'**
  String get goalsStepsDeleteSuccessMessage;

  /// No description provided for @goalsStepsMoveUpLabel.
  ///
  /// In pt, this message translates to:
  /// **'Mover etapa para cima'**
  String get goalsStepsMoveUpLabel;

  /// No description provided for @goalsStepsMoveUpConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Tem a certeza que pretende mover esta etapa para cima?'**
  String get goalsStepsMoveUpConfirm;

  /// No description provided for @goalsStepsMoveDownLabel.
  ///
  /// In pt, this message translates to:
  /// **'Mover etapa para baixo'**
  String get goalsStepsMoveDownLabel;

  /// No description provided for @goalsStepsMoveDownConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Tem a certeza que pretende mover esta etapa para baixo?'**
  String get goalsStepsMoveDownConfirm;

  /// No description provided for @goalsStepsMoveSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Etapa movida com sucesso!'**
  String get goalsStepsMoveSuccessMessage;

  /// No description provided for @goalsStepCreateDiaryEntry.
  ///
  /// In pt, this message translates to:
  /// **'Criar entrada no diário'**
  String get goalsStepCreateDiaryEntry;

  /// No description provided for @goalsStepsCreateDiaryEntrySuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Entrada registada com sucesso!'**
  String get goalsStepsCreateDiaryEntrySuccessMessage;

  /// No description provided for @diaryTitle.
  ///
  /// In pt, this message translates to:
  /// **'Diário'**
  String get diaryTitle;

  /// No description provided for @diaryEntryNewLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nova entrada'**
  String get diaryEntryNewLabel;

  /// No description provided for @diaryEntryEditLabel.
  ///
  /// In pt, this message translates to:
  /// **'Editar entrada'**
  String get diaryEntryEditLabel;

  /// No description provided for @diaryCreateEntryHeader.
  ///
  /// In pt, this message translates to:
  /// **'Registe aqui o seu dia...'**
  String get diaryCreateEntryHeader;

  /// No description provided for @diaryEntryCreateSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Entrada registada com sucesso!'**
  String get diaryEntryCreateSuccessMessage;

  /// No description provided for @diaryEntryEditSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Entrada editada com sucesso!'**
  String get diaryEntryEditSuccessMessage;

  /// No description provided for @diaryEntryDelete.
  ///
  /// In pt, this message translates to:
  /// **'Eliminar entrada'**
  String get diaryEntryDelete;

  /// No description provided for @diaryEntryDeleteConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Tem a certeza que pretende eliminar esta entrada?'**
  String get diaryEntryDeleteConfirm;

  /// No description provided for @diaryEntryDeleteSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Entrada eliminada com sucesso!'**
  String get diaryEntryDeleteSuccessMessage;

  /// No description provided for @diaryAttachments.
  ///
  /// In pt, this message translates to:
  /// **'Anexos'**
  String get diaryAttachments;

  /// No description provided for @diaryAttachFile.
  ///
  /// In pt, this message translates to:
  /// **'Anexar ficheiro'**
  String get diaryAttachFile;

  /// No description provided for @diaryAttachmentDelete.
  ///
  /// In pt, this message translates to:
  /// **'Eliminar anexo'**
  String get diaryAttachmentDelete;

  /// No description provided for @diaryAttachmentDeleteConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Tem a certeza que pretende eliminar este anexo?'**
  String get diaryAttachmentDeleteConfirm;

  /// No description provided for @diaryAttachmentDeleteSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Anexo eliminado com sucesso!'**
  String get diaryAttachmentDeleteSuccessMessage;

  /// No description provided for @diaryAttachmentAddSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Anexo adicionado com sucesso!'**
  String get diaryAttachmentAddSuccessMessage;

  /// No description provided for @diaryFieldCategoryLabel.
  ///
  /// In pt, this message translates to:
  /// **'Categoria'**
  String get diaryFieldCategoryLabel;

  /// No description provided for @diaryFieldTypeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get diaryFieldTypeLabel;

  /// No description provided for @diaryFieldNotesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Notas'**
  String get diaryFieldNotesLabel;

  /// No description provided for @diaryFieldEntryLabel.
  ///
  /// In pt, this message translates to:
  /// **'Entrada'**
  String get diaryFieldEntryLabel;

  /// No description provided for @diaryExtraFieldSystolicBloodPressureLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pressão arterial sistólica'**
  String get diaryExtraFieldSystolicBloodPressureLabel;

  /// No description provided for @diaryExtraFieldDiastolicBloodPressureLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pressão arterial diastólica'**
  String get diaryExtraFieldDiastolicBloodPressureLabel;

  /// No description provided for @diaryExtraFieldBloodPressureUnitLabel.
  ///
  /// In pt, this message translates to:
  /// **'mmHg'**
  String get diaryExtraFieldBloodPressureUnitLabel;

  /// No description provided for @diaryExtraFieldFatigueStateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Estado de fadiga'**
  String get diaryExtraFieldFatigueStateLabel;

  /// No description provided for @diaryExtraFieldConquestLabel.
  ///
  /// In pt, this message translates to:
  /// **'Conquista'**
  String get diaryExtraFieldConquestLabel;

  /// No description provided for @diaryExtraFieldFeedingDifficultyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Dificuldade sentida'**
  String get diaryExtraFieldFeedingDifficultyLabel;

  /// No description provided for @diaryExtraFieldDrugNameLabel.
  ///
  /// In pt, this message translates to:
  /// **'Medicamento'**
  String get diaryExtraFieldDrugNameLabel;

  /// No description provided for @diaryExtraFieldDrugTakenLabel.
  ///
  /// In pt, this message translates to:
  /// **'Medicação tomada'**
  String get diaryExtraFieldDrugTakenLabel;

  /// No description provided for @diaryExtraFieldProgressLabel.
  ///
  /// In pt, this message translates to:
  /// **'Progresso'**
  String get diaryExtraFieldProgressLabel;

  /// No description provided for @diaryExtraFieldSymptomLabel.
  ///
  /// In pt, this message translates to:
  /// **'Sintoma'**
  String get diaryExtraFieldSymptomLabel;

  /// No description provided for @diaryExtraFieldStartDateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Data de início'**
  String get diaryExtraFieldStartDateLabel;

  /// No description provided for @diaryExtraFieldHealthQuestionnaireHint.
  ///
  /// In pt, this message translates to:
  /// **'Durante os últimos 14 dias, em quantos foi afetado/a por algum dos seguintes problemas?'**
  String get diaryExtraFieldHealthQuestionnaireHint;

  /// No description provided for @diaryExtraFieldDepressionSeverityLabel.
  ///
  /// In pt, this message translates to:
  /// **'Gravidade da depressão'**
  String get diaryExtraFieldDepressionSeverityLabel;

  /// No description provided for @diaryCategoryConquest.
  ///
  /// In pt, this message translates to:
  /// **'Conquista alcançada'**
  String get diaryCategoryConquest;

  /// No description provided for @diaryCategorySymptom.
  ///
  /// In pt, this message translates to:
  /// **'Registo de sintoma'**
  String get diaryCategorySymptom;

  /// No description provided for @diaryCategorySpeakingAbility.
  ///
  /// In pt, this message translates to:
  /// **'Capacidade de fala'**
  String get diaryCategorySpeakingAbility;

  /// No description provided for @diaryCategoryMotorAbility.
  ///
  /// In pt, this message translates to:
  /// **'Capacidade motora'**
  String get diaryCategoryMotorAbility;

  /// No description provided for @diaryCategoryGoalStage.
  ///
  /// In pt, this message translates to:
  /// **'Etapa de uma meta'**
  String get diaryCategoryGoalStage;

  /// No description provided for @diaryCategoryMedicationIntake.
  ///
  /// In pt, this message translates to:
  /// **'Registo de medicação'**
  String get diaryCategoryMedicationIntake;

  /// No description provided for @diaryCategoryBloodPressureMeasurement.
  ///
  /// In pt, this message translates to:
  /// **'Medição da pressão arterial'**
  String get diaryCategoryBloodPressureMeasurement;

  /// No description provided for @diaryCategoryFatigueState.
  ///
  /// In pt, this message translates to:
  /// **'Estado de fadiga'**
  String get diaryCategoryFatigueState;

  /// No description provided for @diaryCategoryRecoveryProgress.
  ///
  /// In pt, this message translates to:
  /// **'Registo de recuperação'**
  String get diaryCategoryRecoveryProgress;

  /// No description provided for @diaryCategoryFeeding.
  ///
  /// In pt, this message translates to:
  /// **'Dificuldade de alimentação'**
  String get diaryCategoryFeeding;

  /// No description provided for @diaryCategoryHealthQuestionnaire.
  ///
  /// In pt, this message translates to:
  /// **'Questionário de Saúde - Humor'**
  String get diaryCategoryHealthQuestionnaire;

  /// No description provided for @diaryFatigueStateNotTired.
  ///
  /// In pt, this message translates to:
  /// **'Nada cansado'**
  String get diaryFatigueStateNotTired;

  /// No description provided for @diaryFatigueStateLittleTired.
  ///
  /// In pt, this message translates to:
  /// **'Pouco cansado'**
  String get diaryFatigueStateLittleTired;

  /// No description provided for @diaryFatigueStateModeratelyTired.
  ///
  /// In pt, this message translates to:
  /// **'Moderadamente cansado'**
  String get diaryFatigueStateModeratelyTired;

  /// No description provided for @diaryFatigueStateVeryTired.
  ///
  /// In pt, this message translates to:
  /// **'Muito cansado'**
  String get diaryFatigueStateVeryTired;

  /// No description provided for @diaryFatigueStateDeadTired.
  ///
  /// In pt, this message translates to:
  /// **'Extremamente cansado'**
  String get diaryFatigueStateDeadTired;

  /// No description provided for @diaryFeedingDifficultyFoodType.
  ///
  /// In pt, this message translates to:
  /// **'Tipo de comida'**
  String get diaryFeedingDifficultyFoodType;

  /// No description provided for @diaryFeedingDifficultyTypeTexture.
  ///
  /// In pt, this message translates to:
  /// **'Textura da comida'**
  String get diaryFeedingDifficultyTypeTexture;

  /// No description provided for @diaryFeedingDifficultyPortionSize.
  ///
  /// In pt, this message translates to:
  /// **'Tamanho da porção'**
  String get diaryFeedingDifficultyPortionSize;

  /// No description provided for @diaryFeedingDifficultySwallowingPain.
  ///
  /// In pt, this message translates to:
  /// **'Dor ao engolir'**
  String get diaryFeedingDifficultySwallowingPain;

  /// No description provided for @diaryFeedingDifficultyTimeToEat.
  ///
  /// In pt, this message translates to:
  /// **'Tempo para comer'**
  String get diaryFeedingDifficultyTimeToEat;

  /// No description provided for @diaryFeedingDifficultyChoking.
  ///
  /// In pt, this message translates to:
  /// **'Engasgamento'**
  String get diaryFeedingDifficultyChoking;

  /// No description provided for @diaryHealthQuestionnaireQuestionOne.
  ///
  /// In pt, this message translates to:
  /// **'Tive pouco interesse ou prazer em fazer coisas'**
  String get diaryHealthQuestionnaireQuestionOne;

  /// No description provided for @diaryHealthQuestionnaireQuestionTwo.
  ///
  /// In pt, this message translates to:
  /// **'Senti desânimo, desalento ou falta de esperança'**
  String get diaryHealthQuestionnaireQuestionTwo;

  /// No description provided for @diaryHealthQuestionnaireQuestionThree.
  ///
  /// In pt, this message translates to:
  /// **'Tive dificuldade em adormecer ou em dormir sem interrupções, ou dormi demais'**
  String get diaryHealthQuestionnaireQuestionThree;

  /// No description provided for @diaryHealthQuestionnaireQuestionFour.
  ///
  /// In pt, this message translates to:
  /// **'Senti cansaço ou falta de energia'**
  String get diaryHealthQuestionnaireQuestionFour;

  /// No description provided for @diaryHealthQuestionnaireQuestionFive.
  ///
  /// In pt, this message translates to:
  /// **'Tive falta ou excesso de apetite'**
  String get diaryHealthQuestionnaireQuestionFive;

  /// No description provided for @diaryHealthQuestionnaireQuestionSix.
  ///
  /// In pt, this message translates to:
  /// **'Senti que não gosto de mim próprio/a - ou que sou um(a) falhado/a ou me desiludi a mim próprio/a ou à minha família'**
  String get diaryHealthQuestionnaireQuestionSix;

  /// No description provided for @diaryHealthQuestionnaireQuestionSeven.
  ///
  /// In pt, this message translates to:
  /// **'Tive dificuldade em concentrar-me nas coisas, como ao ler o jornal ou ver televisão'**
  String get diaryHealthQuestionnaireQuestionSeven;

  /// No description provided for @diaryHealthQuestionnaireQuestionEight.
  ///
  /// In pt, this message translates to:
  /// **'Movimentei-me ou falei tão lentamente que outras pessoas poderão ter notado. Ou o oposto: estive agitado/a a ponto de andar de um lado para o outro muito mais do que é habitual'**
  String get diaryHealthQuestionnaireQuestionEight;

  /// No description provided for @diaryHealthQuestionnaireQuestionNine.
  ///
  /// In pt, this message translates to:
  /// **'Pensei que seria melhor estar morto/a, ou em magoar-me a mim próprio/a de alguma forma'**
  String get diaryHealthQuestionnaireQuestionNine;

  /// No description provided for @diaryHealthQuestionnaireOptionNotAtAll.
  ///
  /// In pt, this message translates to:
  /// **'Nunca'**
  String get diaryHealthQuestionnaireOptionNotAtAll;

  /// No description provided for @diaryHealthQuestionnaireOptionSeveralDays.
  ///
  /// In pt, this message translates to:
  /// **'Em vários dias'**
  String get diaryHealthQuestionnaireOptionSeveralDays;

  /// No description provided for @diaryHealthQuestionnaireOptionMoreThanHaldTheDays.
  ///
  /// In pt, this message translates to:
  /// **'Em mais de metade dos dias'**
  String get diaryHealthQuestionnaireOptionMoreThanHaldTheDays;

  /// No description provided for @diaryHealthQuestionnaireOptionNearlyEveryDay.
  ///
  /// In pt, this message translates to:
  /// **'Em quase todos os dias'**
  String get diaryHealthQuestionnaireOptionNearlyEveryDay;

  /// No description provided for @diaryDepressionSeverityMinimal.
  ///
  /// In pt, this message translates to:
  /// **'Depressão mínima'**
  String get diaryDepressionSeverityMinimal;

  /// No description provided for @diaryDepressionSeverityMild.
  ///
  /// In pt, this message translates to:
  /// **'Depressão leve'**
  String get diaryDepressionSeverityMild;

  /// No description provided for @diaryDepressionSeverityModerate.
  ///
  /// In pt, this message translates to:
  /// **'Depressão moderada'**
  String get diaryDepressionSeverityModerate;

  /// No description provided for @diaryDepressionSeverityModeratelySevere.
  ///
  /// In pt, this message translates to:
  /// **'Depressão moderadamente grave'**
  String get diaryDepressionSeverityModeratelySevere;

  /// No description provided for @diaryDepressionSeveritySevere.
  ///
  /// In pt, this message translates to:
  /// **'Depressão severa'**
  String get diaryDepressionSeveritySevere;

  /// No description provided for @remindersTitle.
  ///
  /// In pt, this message translates to:
  /// **'Lembretes'**
  String get remindersTitle;

  /// No description provided for @remindersNewLabel.
  ///
  /// In pt, this message translates to:
  /// **'Novo lembrete'**
  String get remindersNewLabel;

  /// No description provided for @remindersEditLabel.
  ///
  /// In pt, this message translates to:
  /// **'Editar lembrete'**
  String get remindersEditLabel;

  /// No description provided for @remindersCreateHeader.
  ///
  /// In pt, this message translates to:
  /// **'Registe aqui aquilo que deseja lembrar-se...'**
  String get remindersCreateHeader;

  /// No description provided for @remindersCreateSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Lembrete registado com sucesso!'**
  String get remindersCreateSuccessMessage;

  /// No description provided for @remindersEditSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Lembrete editado com sucesso!'**
  String get remindersEditSuccessMessage;

  /// No description provided for @remindersDelete.
  ///
  /// In pt, this message translates to:
  /// **'Eliminar lembrete'**
  String get remindersDelete;

  /// No description provided for @remindersDeleteConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Tem a certeza que pretende eliminar este lembrete?'**
  String get remindersDeleteConfirm;

  /// No description provided for @remindersDeleteSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Lembrete eliminada com sucesso!'**
  String get remindersDeleteSuccessMessage;

  /// No description provided for @remindersFieldCategoryLabel.
  ///
  /// In pt, this message translates to:
  /// **'Categoria'**
  String get remindersFieldCategoryLabel;

  /// No description provided for @remindersFieldWeekdaysLabel.
  ///
  /// In pt, this message translates to:
  /// **'Dias da semana'**
  String get remindersFieldWeekdaysLabel;

  /// No description provided for @remindersFieldTimeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Horas'**
  String get remindersFieldTimeLabel;

  /// No description provided for @remindersExtraFieldNotesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Notas'**
  String get remindersExtraFieldNotesLabel;

  /// No description provided for @remindersExtraFieldDrugNameLabel.
  ///
  /// In pt, this message translates to:
  /// **'Medicamento'**
  String get remindersExtraFieldDrugNameLabel;

  /// No description provided for @remindersCategoryMedicationIntake.
  ///
  /// In pt, this message translates to:
  /// **'Registo de medicação'**
  String get remindersCategoryMedicationIntake;

  /// No description provided for @remindersCategoryBloodPressureMeasurement.
  ///
  /// In pt, this message translates to:
  /// **'Medição da pressão arterial'**
  String get remindersCategoryBloodPressureMeasurement;

  /// No description provided for @remindersCategoryFatigueState.
  ///
  /// In pt, this message translates to:
  /// **'Estado de fadiga'**
  String get remindersCategoryFatigueState;

  /// No description provided for @remindersCategoryRecoveryProgress.
  ///
  /// In pt, this message translates to:
  /// **'Registo de recuperação'**
  String get remindersCategoryRecoveryProgress;

  /// No description provided for @remindersCategoryFeeding.
  ///
  /// In pt, this message translates to:
  /// **'Dificuldade de alimentação'**
  String get remindersCategoryFeeding;

  /// No description provided for @remindersCategoryDoctorAppointment.
  ///
  /// In pt, this message translates to:
  /// **'Consulta / Terapia'**
  String get remindersCategoryDoctorAppointment;

  /// No description provided for @remindersCategoryHealthQuestionnaire.
  ///
  /// In pt, this message translates to:
  /// **'Questionário de Saúde - Humor'**
  String get remindersCategoryHealthQuestionnaire;

  /// No description provided for @remindersEventCalendarSyncNoPermission.
  ///
  /// In pt, this message translates to:
  /// **'A aplicação não tem permissões para aceder ao calendário do dispositivo!'**
  String get remindersEventCalendarSyncNoPermission;

  /// No description provided for @remindersEventCalendarSyncPartiallyFailed.
  ///
  /// In pt, this message translates to:
  /// **'A sincronização dos lembretes com o calendário está incompleta!'**
  String get remindersEventCalendarSyncPartiallyFailed;

  /// No description provided for @remindersEventCalendarSyncFailed.
  ///
  /// In pt, this message translates to:
  /// **'A sincronização dos lembretes com o calendário falhou!'**
  String get remindersEventCalendarSyncFailed;

  /// No description provided for @testimonialsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Testemunhos'**
  String get testimonialsTitle;

  /// No description provided for @testimonialsSurvivorsHeader.
  ///
  /// In pt, this message translates to:
  /// **'Leia e ouça histórias de sobreviventes...'**
  String get testimonialsSurvivorsHeader;

  /// No description provided for @testimonialsCaregiversHeader.
  ///
  /// In pt, this message translates to:
  /// **'Leia e ouça histórias de cuidadores....'**
  String get testimonialsCaregiversHeader;

  /// No description provided for @testimonialsFavoritesHeader.
  ///
  /// In pt, this message translates to:
  /// **'Leia e ouça as suas histórias favoritas....'**
  String get testimonialsFavoritesHeader;

  /// No description provided for @testimonialsReadHistory.
  ///
  /// In pt, this message translates to:
  /// **'Ler história'**
  String get testimonialsReadHistory;

  /// No description provided for @testimonialsListenHistory.
  ///
  /// In pt, this message translates to:
  /// **'Ouvir esta história'**
  String get testimonialsListenHistory;

  /// No description provided for @glossaryTitle.
  ///
  /// In pt, this message translates to:
  /// **'Glossário'**
  String get glossaryTitle;

  /// No description provided for @glossaryFilterByTermLabel.
  ///
  /// In pt, this message translates to:
  /// **'Filtrar por termo'**
  String get glossaryFilterByTermLabel;

  /// No description provided for @glossaryUsefulExternalResources.
  ///
  /// In pt, this message translates to:
  /// **'Mais informação em'**
  String get glossaryUsefulExternalResources;

  /// No description provided for @glossaryDefinition.
  ///
  /// In pt, this message translates to:
  /// **'Definição'**
  String get glossaryDefinition;

  /// No description provided for @faqTitle.
  ///
  /// In pt, this message translates to:
  /// **'Perguntas Frequentes'**
  String get faqTitle;

  /// No description provided for @linksTitle.
  ///
  /// In pt, this message translates to:
  /// **'Páginas web úteis'**
  String get linksTitle;

  /// No description provided for @userProfileEditLabel.
  ///
  /// In pt, this message translates to:
  /// **'Editar perfil'**
  String get userProfileEditLabel;

  /// No description provided for @userProfileEditSuccessMessage.
  ///
  /// In pt, this message translates to:
  /// **'Perfil editado com sucesso!'**
  String get userProfileEditSuccessMessage;

  /// No description provided for @userProfileEmailConflict.
  ///
  /// In pt, this message translates to:
  /// **'Endereço de e-mail já está a ser utilizado!'**
  String get userProfileEmailConflict;

  /// No description provided for @userProfileFieldEmailLabel.
  ///
  /// In pt, this message translates to:
  /// **'Endereço de e-mail'**
  String get userProfileFieldEmailLabel;

  /// No description provided for @userProfileFieldNameLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nome'**
  String get userProfileFieldNameLabel;

  /// No description provided for @userProfileFieldMarketingAcceptText1.
  ///
  /// In pt, this message translates to:
  /// **'Ao selecionar esta caixa concorda que o IPS lhe poderá enviar e-mails contendo informação acerca do AVC e outros materiais que possam ser de interesse para si, conforme descrito na '**
  String get userProfileFieldMarketingAcceptText1;

  /// No description provided for @userProfileFieldMarketingAcceptText2.
  ///
  /// In pt, this message translates to:
  /// **', na secção \"Materiais de marketing\".'**
  String get userProfileFieldMarketingAcceptText2;

  /// No description provided for @userProfileFieldAgeGroupLabel.
  ///
  /// In pt, this message translates to:
  /// **'Faixa etária'**
  String get userProfileFieldAgeGroupLabel;

  /// No description provided for @userProfileFieldGenderTitle.
  ///
  /// In pt, this message translates to:
  /// **'Género'**
  String get userProfileFieldGenderTitle;

  /// No description provided for @userProfileFieldLastStrokeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Quando teve o seu último AVC'**
  String get userProfileFieldLastStrokeTitle;

  /// No description provided for @userProfileFieldMoreThanOneStrokeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Já teve mais de 1 AVC'**
  String get userProfileFieldMoreThanOneStrokeTitle;

  /// No description provided for @userProfileFieldAutonomyLevelTitle.
  ///
  /// In pt, this message translates to:
  /// **'Nível de autonomia'**
  String get userProfileFieldAutonomyLevelTitle;

  /// No description provided for @privacyTitle.
  ///
  /// In pt, this message translates to:
  /// **'Nota de privacidade'**
  String get privacyTitle;

  /// No description provided for @privacyNote.
  ///
  /// In pt, this message translates to:
  /// **'Nota de Privacidade'**
  String get privacyNote;

  /// No description provided for @privacyNoteAcceptError.
  ///
  /// In pt, this message translates to:
  /// **'Necessário aceitar a nota de privacidade'**
  String get privacyNoteAcceptError;

  /// No description provided for @privacyNoteAcceptText1.
  ///
  /// In pt, this message translates to:
  /// **'Ao selecionar esta caixa concorda com a seguinte afirmação: Li e compreendi a informação incluída na '**
  String get privacyNoteAcceptText1;

  /// No description provided for @privacyNoteAcceptText2.
  ///
  /// In pt, this message translates to:
  /// **' e autorizo a recolha, armazenamento e utilização dos meus dados pessoais, conforme descrito.'**
  String get privacyNoteAcceptText2;

  /// No description provided for @privacyMarketingAcceptText1.
  ///
  /// In pt, this message translates to:
  /// **'Ao selecionar esta caixa concorda que o IPS lhe poderá enviar e-mails contendo informação acerca do AVC e outros materiais que possam ser de interesse para si, conforme descrito na '**
  String get privacyMarketingAcceptText1;

  /// No description provided for @privacyMarketingAcceptText2.
  ///
  /// In pt, this message translates to:
  /// **', na secção \"Materiais de marketing\".'**
  String get privacyMarketingAcceptText2;

  /// No description provided for @settingsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Definições'**
  String get settingsTitle;

  /// No description provided for @settingsOptionUserProfile.
  ///
  /// In pt, this message translates to:
  /// **'Editar dados pessoais'**
  String get settingsOptionUserProfile;

  /// No description provided for @settingsOptionAccessibility.
  ///
  /// In pt, this message translates to:
  /// **'Opções de acessibilidade'**
  String get settingsOptionAccessibility;

  /// No description provided for @settingsOptionPrivacy.
  ///
  /// In pt, this message translates to:
  /// **'Nota de privacidade'**
  String get settingsOptionPrivacy;

  /// No description provided for @settingsOptionAbout.
  ///
  /// In pt, this message translates to:
  /// **'Sobre'**
  String get settingsOptionAbout;

  /// No description provided for @aboutTitle.
  ///
  /// In pt, this message translates to:
  /// **'Sobre'**
  String get aboutTitle;

  /// No description provided for @caregiverTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cuidador'**
  String get caregiverTitle;

  /// No description provided for @caregiverOptionTestimonials.
  ///
  /// In pt, this message translates to:
  /// **'Testemunhos'**
  String get caregiverOptionTestimonials;

  /// No description provided for @caregiverOptionSurvivors.
  ///
  /// In pt, this message translates to:
  /// **'Sobreviventes'**
  String get caregiverOptionSurvivors;

  /// No description provided for @caregiverOptionCaregivers.
  ///
  /// In pt, this message translates to:
  /// **'Cuidadores'**
  String get caregiverOptionCaregivers;

  /// No description provided for @caregiverOptionFavorites.
  ///
  /// In pt, this message translates to:
  /// **'Favoritos'**
  String get caregiverOptionFavorites;

  /// No description provided for @caregiverOptionInformation.
  ///
  /// In pt, this message translates to:
  /// **'Informações'**
  String get caregiverOptionInformation;

  /// No description provided for @caregiverOptionGlossary.
  ///
  /// In pt, this message translates to:
  /// **'Glossário'**
  String get caregiverOptionGlossary;

  /// No description provided for @caregiverOptionCommonQuestions.
  ///
  /// In pt, this message translates to:
  /// **'Perguntas Frequentes'**
  String get caregiverOptionCommonQuestions;

  /// No description provided for @caregiverOptionUsefulLinks.
  ///
  /// In pt, this message translates to:
  /// **'Páginas web úteis'**
  String get caregiverOptionUsefulLinks;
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
      <String>['pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
