// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appOfflineModeInfo => 'Sem conexão à Internet!';

  @override
  String get errorUnknown =>
      'Ocorreu um erro desconhecido! Por favor, tente novamente.';

  @override
  String get errorCouldNotOpenExternalResource =>
      'Não foi possível abrir o recurso externo.';

  @override
  String get errorStartDateAfterEndDate =>
      'Data de início posterior à data de fim.';

  @override
  String get errorCouldNotOpenAttachment => 'Não foi possível abrir o anexo.';

  @override
  String get errorCouldNotLoadData => 'Não foi possível carregar os dados.';

  @override
  String get errorCouldNotLoadVideo => 'Não foi possível carregar o vídeo.';

  @override
  String get errorCouldNotLoadAudio => 'Não foi possível carregar o aúdio.';

  @override
  String get labelWelcome => 'Bem-vindo';

  @override
  String get labelYes => 'Sim';

  @override
  String get labelNo => 'Não';

  @override
  String get labelMenu => 'Menu';

  @override
  String get labelClose => 'Fechar';

  @override
  String get labelPrevious => 'Anterior';

  @override
  String get labelNext => 'Próximo';

  @override
  String get labelNoAnswer => 'Não responder';

  @override
  String get labelSubmit => 'Submeter';

  @override
  String get labelActions => 'Ações';

  @override
  String get labelAdd => 'Adicionar';

  @override
  String get labelEdit => 'Editar';

  @override
  String get labelDelete => 'Eliminar';

  @override
  String get labelSave => 'Guardar';

  @override
  String get labelClean => 'Limpar';

  @override
  String get labelApply => 'Aplicar';

  @override
  String get labelCancel => 'Cancelar';

  @override
  String get labelDetails => 'Detalhes';

  @override
  String get labelDismiss => 'Dispensar';

  @override
  String get labelConfirm => 'Confirmar';

  @override
  String get labelCreate => 'Criar';

  @override
  String get labelOpenExternalResource => 'Abrir recurso externo';

  @override
  String get labelPressForDetails => 'Pressione para mais detalhes';

  @override
  String get labelPressForAnswer => 'Pressione para ver a resposta';

  @override
  String get labelPressToVisitWebsite => 'Pressione para visitar o site';

  @override
  String get labelUnnamed => 'Sem nome';

  @override
  String get labelNotApplicable => 'N/A';

  @override
  String get labelAnswer => 'Resposta';

  @override
  String get labelOptions => 'Opções';

  @override
  String labelProblemNumber(Object number) {
    return 'Problema $number';
  }

  @override
  String labelCreatedAgo(String timeAgo) {
    return 'Criado $timeAgo';
  }

  @override
  String labelAddedAgo(String timeAgo) {
    return 'Adicionado $timeAgo';
  }

  @override
  String labelStartedAgo(String timeAgo) {
    return 'Iniciado $timeAgo';
  }

  @override
  String labelFinishedAgo(String timeAgo) {
    return 'Finalizado $timeAgo';
  }

  @override
  String labelCurrentOfN(int current, int n) {
    return '$current de $n';
  }

  @override
  String get datetimeIntervalToday => 'Hoje';

  @override
  String get datetimeIntervalYesterday => 'Ontem';

  @override
  String get datetimeIntervalLastWeek => 'Última semana';

  @override
  String get datetimeIntervalLastMonth => 'Último mês';

  @override
  String get datetimeIntervalCustom => 'Personalizado';

  @override
  String get listFilters => 'Filtros';

  @override
  String get listFilterInterval => 'Intervalo';

  @override
  String get listFilterStartDate => 'Data de início';

  @override
  String get listFilterEndDate => 'Data de fim';

  @override
  String get navigationProgressLabel => 'Progresso';

  @override
  String get navigationGoalsLabel => 'Metas';

  @override
  String get navigationDiaryLabel => 'Diário';

  @override
  String get navigationRemindersLabel => 'Lembretes';

  @override
  String get drawerOptionTestimonialsSurvivors =>
      'Testemunhos de sobreviventes';

  @override
  String get drawerOptionTestimonialsCaregivers => 'Testemunhos de cuidadores';

  @override
  String get drawerOptionTestimonialsFavorites => 'Testemunhos favoritos';

  @override
  String get drawerOptionGlossary => 'Glossário';

  @override
  String get drawerOptionCommonQuestions => 'Perguntas Frequentes';

  @override
  String get drawerOptionUsefulLinks => 'Páginas web úteis';

  @override
  String get drawerOptionOnboarding => 'Guia inicial';

  @override
  String get drawerOptionSettings => 'Definições';

  @override
  String get drawerOptionLogout => 'Terminar sessão';

  @override
  String get authLogin => 'Iniciar Sessão';

  @override
  String get authSignUp => 'Criar Conta';

  @override
  String get authSelectUserType => 'Eu sou um...';

  @override
  String get authUserTypeSurvivor => 'Sobrevivente';

  @override
  String get authUserTypeCaregiver => 'Familiar / Cuidador';

  @override
  String get authUserFieldEmail => 'Endereço de e-mail';

  @override
  String get authUserFieldPassword => 'Palavra-passe';

  @override
  String get authSuccess => 'Sessão iniciada com sucesso!';

  @override
  String get authInvalidCredentials => 'Credenciais inválidas!';

  @override
  String get authExpired => 'Sessão expirada!';

  @override
  String get authUserTypeNotSupporter => 'Tipo de utilizador não suportado!';

  @override
  String get userTypeSurvivor => 'Sobrevivente';

  @override
  String get userTypeCaregiver => 'Cuidador';

  @override
  String get userTypeHealthcareProfessional => 'Profissional de saúde';

  @override
  String get userTypeAdmin => 'Administrador';

  @override
  String get userGenderMale => 'Masculino';

  @override
  String get userGenderFemale => 'Feminino';

  @override
  String get userGenderOther => 'Outro';

  @override
  String get signUpPasswordHintHasMinLengthEight =>
      'Contém pelo menos 8 caracteres';

  @override
  String get signUpPasswordHintHasOneLowercase =>
      'Contém pelo menos 1 carácter minúsculo';

  @override
  String get signUpPasswordHintHasOneUppercase =>
      'Contém pelo menos 1 carácter maiúsculo';

  @override
  String get signUpPasswordHintHasOneNumber => 'Contém pelo menos 1 número';

  @override
  String get signUpPasswordHintHasOneSymbol =>
      'Contém pelo menos 1 carácter especial';

  @override
  String get signUpPasswordErrorPasswordRequirementsNotMeet =>
      'A palavra-passe não cumpre os requisitos.';

  @override
  String get signUpAgeGroupLessThan21 => 'Menos de 21 anos';

  @override
  String get signUpAgeGroupBetween21And30 => 'Entre os 21 e os 30 anos';

  @override
  String get signUpAgeGroupBetween31And40 => 'Entre os 31 e os 40 anos';

  @override
  String get signUpAgeGroupBetween41And50 => 'Entre os 41 e os 50 anos';

  @override
  String get signUpAgeGroupBetween51And60 => 'Entre os 51 e os 60 anos';

  @override
  String get signUpAgeGroupBetween61And70 => 'Entre os 61 e os 70 anos';

  @override
  String get signUpAgeGroupBetween71And80 => 'Entre os 71 e os 80 anos';

  @override
  String get signUpAgeGroupMoreThan80 => 'Mais de 80 anos';

  @override
  String get signUpStepEmailTitle => 'Indique o seu e-mail';

  @override
  String get signUpStepEmailLabel => 'Endereço de e-mail';

  @override
  String get signUpStepPasswordTitle => 'Indique a sua palavra-passe';

  @override
  String get signUpStepPasswordSubtitle =>
      'Por favor, crie uma palavra-passe segura respeitando os critérios abaixo.';

  @override
  String get signUpStepPasswordLabel => 'Palavra-passe';

  @override
  String get signUpStepPrivacyTitle => 'Política de privacidade';

  @override
  String get signUpStepNameTitle => 'Indique o seu nome';

  @override
  String get signUpStepNameLabel => 'Primeiro e último nome';

  @override
  String get signUpStepAgeGroupTitle => 'Indique a sua faixa etária';

  @override
  String get signUpStepGenderTitle => 'Indique o seu género';

  @override
  String get signUpStepLastStrokeTitle =>
      'Indique quando teve o seu último AVC';

  @override
  String get signUpStepMoreThanOneStrokeTitle =>
      'Indique se já teve mais de 1 AVC';

  @override
  String get signUpStepAutonomyLevelTitle => 'Indique o seu nível de autonomia';

  @override
  String get signUpStepReviewTitle => 'Confirme os seus dados';

  @override
  String get signUpEmailConflict =>
      'Endereço de e-mail já está a ser utilizado!';

  @override
  String get signUpSurvivorSuccess => 'Sobrevivente criado com sucesso!';

  @override
  String get signUpCaregiverSuccess => 'Cuidador criado com sucesso!';

  @override
  String signUpStepLabel(int current, int n) {
    return 'Etapa $current de $n';
  }

  @override
  String get survivorLastStroke => 'Data do último AVC';

  @override
  String get survivorMoreThanOneStroke => 'Já teve mais do que um AVC?';

  @override
  String get survivorAutonomyLevel => 'Nível de autonomia';

  @override
  String get survivorLastStrokeLessThan1Month => 'Há menos de 1 mês';

  @override
  String get survivorLastStrokeLessThan3Months => 'Há menos de 3 meses';

  @override
  String get survivorLastStrokeLessThan6Months => 'Há menos de 6 meses';

  @override
  String get survivorLastStrokeLessThan1Year => 'Há menos de 1 ano';

  @override
  String get survivorLastStrokeLessThan2Years => 'Há menos de 2 anos';

  @override
  String get survivorLastStrokeMoreThan2Years => 'Há mais de 2 anos';

  @override
  String get survivorAutonomyLevelNoSymptoms => 'Sem sintomas';

  @override
  String get survivorAutonomyLevelNoSymptomsDescription =>
      'Não apresenta sintomas de AVC.';

  @override
  String get survivorAutonomyLevelSymptomsWithoutSignificantDisability =>
      'Sintomas sem incapacidade significativa';

  @override
  String
  get survivorAutonomyLevelSymptomsWithoutSignificantDisabilityDescription =>
      'É capaz de realizar todas as atividades apesar de apresentar sintomas.';

  @override
  String get survivorAutonomyLevelMildDisability => 'Incapacidade leve';

  @override
  String get survivorAutonomyLevelMildDisabilityDescription =>
      'Tem dificuldade em realizar algumas atividades, porém, é independente no auto-cuidado.';

  @override
  String get survivorAutonomyLevelModerateDisability => 'Incapacidade moderada';

  @override
  String get survivorAutonomyLevelModerateDisabilityDescription =>
      'Requer alguma ajuda, porém, é capaz de andar sem ajuda (pode usar auxiliar como bengala ou andarilho).';

  @override
  String get survivorAutonomyLevelMajorDisability => 'Incapacidade grave';

  @override
  String get survivorAutonomyLevelMajorDisabilityDescription =>
      'Não consegue andar e realizar atividades de auto-cuidado.';

  @override
  String get survivorAutonomyLevelSevereDisability => 'Incapacidade severa';

  @override
  String get survivorAutonomyLevelSevereDisabilityDescription =>
      'Imobilizado/a na cama.';

  @override
  String get onboardingTitle => 'Introdução';

  @override
  String get onboardingView => 'Visualizar introdução';

  @override
  String get onboardingWhatIsAStrokeTitle => 'O que é um AVC?';

  @override
  String get onboardingWhatIsEssentialAboutStrokeTitle =>
      'O que é essencial sobre o AVC';

  @override
  String get onboardingAccessibilityTitle => 'Acessibilidade';

  @override
  String get onboardingAccessibilityHint =>
      'Personalize as definições de acessibilidade do seu dispositivo para que este melhor se adapte aos seus desafios atuais.';

  @override
  String get onboardingOpenSettingsLabel => 'Abrir definições';

  @override
  String get onboardingPlatformNotSupported => 'A plataforma não é suportada.';

  @override
  String get fieldMarketingLabel => 'E-mails de marketing';

  @override
  String get fieldEmailLabel => 'E-mail';

  @override
  String get fieldNameLabel => 'Nome';

  @override
  String get fieldAgeGroupLabel => 'Faixa etária';

  @override
  String get fieldGenderLabel => 'Género';

  @override
  String get fieldLastStrokeLabel => 'Último AVC';

  @override
  String get fieldMoreThanOneStrokeLabel => 'Mais de 1 AVC';

  @override
  String get fieldAutonomyLevelLabel => 'Nível de autonomia';

  @override
  String get fieldCreatedAtLabel => 'Registado em';

  @override
  String get fieldUpdatedAtLabel => 'Atualizado em';

  @override
  String get progressTitle => 'Progresso';

  @override
  String get progressHeader => 'Acompanhe o seu progresso!';

  @override
  String progressCardActiveGoalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Metas ativas',
      one: 'Meta ativa',
      zero: 'Metas ativas',
    );
    return '$_temp0';
  }

  @override
  String progressCardAchievedGoalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Metas atingidas',
      one: 'Meta atingida',
      zero: 'Metas atingidas',
    );
    return '$_temp0';
  }

  @override
  String progressCardAchievedGoalsSubtitle(int total) {
    return 'De um total de $total';
  }

  @override
  String progressCardTotalRemindersTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lembretes registados',
      one: 'Lembrete registado',
      zero: 'Lembretes registados',
    );
    return '$_temp0';
  }

  @override
  String progressCardDiaryEntriesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Entradas no diário',
      one: 'Entrada no diário',
      zero: 'Entradas no diário',
    );
    return '$_temp0';
  }

  @override
  String get progressCardDiaryEntriesSubtitle => 'Este mês';

  @override
  String get goalsTitle => 'Metas';

  @override
  String get goalsShowOnlyAchieved => 'Mostrar apenas metas atingidas';

  @override
  String get goalsNewLabel => 'Nova meta';

  @override
  String get goalsEditLabel => 'Editar meta';

  @override
  String get goalsCreateEntryHeader => 'Defina a sua próxima meta...';

  @override
  String get goalsCreateSuccessMessage => 'Meta registada com sucesso!';

  @override
  String get goalsEditSuccessMessage => 'Meta editada com sucesso!';

  @override
  String get goalsEdit => 'Editar meta';

  @override
  String get goalsDelete => 'Eliminar meta';

  @override
  String get goalsDeleteConfirm =>
      'Tem a certeza que pretende eliminar esta meta?';

  @override
  String get goalsDeleteSuccessMessage => 'Meta eliminada com sucesso!';

  @override
  String get goalsNextStep => 'Avançar etapa';

  @override
  String get goalsNextStepConfirm =>
      'Tem a certeza que pretende avançar para a próxima etapa?';

  @override
  String get goalsNextStepSuccessMessage => 'Etapa avançads com sucesso!';

  @override
  String get goalsNoNextStep => 'Não há mais etapas para avançar!';

  @override
  String get goalsTabDetails => 'Meta';

  @override
  String get goalsTabMotivations => 'Motivações';

  @override
  String get goalsTabSteps => 'Etapas';

  @override
  String get goalsFieldGoalLabel => 'Meta';

  @override
  String get goalsFieldStartedAtLabel => 'Data de início';

  @override
  String get goalsFieldFinishedAtLabel => 'Data de fim';

  @override
  String get goalsFieldCurrentStep => 'Etapa atual';

  @override
  String get goalsFieldFinishedSteps => 'Etapas atingidos';

  @override
  String get goalsFieldDescriptionLabel => 'Descrição';

  @override
  String get goalsFieldStepDescriptionLabel => 'Descrição etapa';

  @override
  String get goalsFieldStepNumberLabel => 'Etapa número';

  @override
  String get goalsFieldNotesLabel => 'Notas';

  @override
  String get goalsAddMotivation => 'Adicionar motivação';

  @override
  String get goalsMotivationsTitle => 'Motivações';

  @override
  String get goalsMotivationsNewLabel => 'Nova motivação';

  @override
  String get goalsMotivationsEditLabel => 'Editar motivação';

  @override
  String get goalsMotivationsCreateEntryHeader => 'Defina o que o motiva...';

  @override
  String get goalsMotivationsCreateSuccessMessage =>
      'Motivação registada com sucesso!';

  @override
  String get goalsMotivationsEditSuccessMessage =>
      'Motivação editada com sucesso!';

  @override
  String get goalsMotivationsDelete => 'Eliminar motivação';

  @override
  String get goalsMotivationsDeleteConfirm =>
      'Tem a certeza que pretende eliminar esta motivação?';

  @override
  String get goalsMotivationsDeleteSuccessMessage =>
      'Motivação eliminada com sucesso!';

  @override
  String get goalsAddStep => 'Adicionar etapa';

  @override
  String get goalsStepsTitle => 'Etapas';

  @override
  String get goalsStepsNewLabel => 'Nova etapa';

  @override
  String get goalsStepsEditLabel => 'Editar etapa';

  @override
  String get goalsStepsCreateEntryHeader => 'Defina o seu próximo passo...';

  @override
  String get goalsStepsCreateSuccessMessage => 'Etapa registada com sucesso!';

  @override
  String get goalsStepsEditSuccessMessage => 'Etapa editada com sucesso!';

  @override
  String get goalsStepsDelete => 'Eliminar etapa';

  @override
  String get goalsStepsDeleteConfirm =>
      'Tem a certeza que pretende eliminar esta etapa?';

  @override
  String get goalsStepsDeleteSuccessMessage => 'Etapa eliminada com sucesso!';

  @override
  String get goalsStepsMoveUpLabel => 'Mover etapa para cima';

  @override
  String get goalsStepsMoveUpConfirm =>
      'Tem a certeza que pretende mover esta etapa para cima?';

  @override
  String get goalsStepsMoveDownLabel => 'Mover etapa para baixo';

  @override
  String get goalsStepsMoveDownConfirm =>
      'Tem a certeza que pretende mover esta etapa para baixo?';

  @override
  String get goalsStepsMoveSuccessMessage => 'Etapa movida com sucesso!';

  @override
  String get goalsStepCreateDiaryEntry => 'Criar entrada no diário';

  @override
  String get goalsStepsCreateDiaryEntrySuccessMessage =>
      'Entrada registada com sucesso!';

  @override
  String get diaryTitle => 'Diário';

  @override
  String get diaryEntryNewLabel => 'Nova entrada';

  @override
  String get diaryEntryEditLabel => 'Editar entrada';

  @override
  String get diaryCreateEntryHeader => 'Registe aqui o seu dia...';

  @override
  String get diaryEntryCreateSuccessMessage => 'Entrada registada com sucesso!';

  @override
  String get diaryEntryEditSuccessMessage => 'Entrada editada com sucesso!';

  @override
  String get diaryEntryDelete => 'Eliminar entrada';

  @override
  String get diaryEntryDeleteConfirm =>
      'Tem a certeza que pretende eliminar esta entrada?';

  @override
  String get diaryEntryDeleteSuccessMessage => 'Entrada eliminada com sucesso!';

  @override
  String get diaryAttachments => 'Anexos';

  @override
  String get diaryAttachFile => 'Anexar ficheiro';

  @override
  String get diaryAttachmentDelete => 'Eliminar anexo';

  @override
  String get diaryAttachmentDeleteConfirm =>
      'Tem a certeza que pretende eliminar este anexo?';

  @override
  String get diaryAttachmentDeleteSuccessMessage =>
      'Anexo eliminado com sucesso!';

  @override
  String get diaryAttachmentAddSuccessMessage =>
      'Anexo adicionado com sucesso!';

  @override
  String get diaryFieldCategoryLabel => 'Categoria';

  @override
  String get diaryFieldTypeLabel => 'Tipo';

  @override
  String get diaryFieldNotesLabel => 'Notas';

  @override
  String get diaryFieldEntryLabel => 'Entrada';

  @override
  String get diaryExtraFieldSystolicBloodPressureLabel =>
      'Pressão arterial sistólica';

  @override
  String get diaryExtraFieldDiastolicBloodPressureLabel =>
      'Pressão arterial diastólica';

  @override
  String get diaryExtraFieldBloodPressureUnitLabel => 'mmHg';

  @override
  String get diaryExtraFieldFatigueStateLabel => 'Estado de fadiga';

  @override
  String get diaryExtraFieldConquestLabel => 'Conquista';

  @override
  String get diaryExtraFieldFeedingDifficultyLabel => 'Dificuldade sentida';

  @override
  String get diaryExtraFieldDrugNameLabel => 'Medicamento';

  @override
  String get diaryExtraFieldDrugTakenLabel => 'Medicação tomada';

  @override
  String get diaryExtraFieldProgressLabel => 'Progresso';

  @override
  String get diaryExtraFieldSymptomLabel => 'Sintoma';

  @override
  String get diaryExtraFieldStartDateLabel => 'Data de início';

  @override
  String get diaryExtraFieldHealthQuestionnaireHint =>
      'Durante os últimos 14 dias, em quantos foi afetado/a por algum dos seguintes problemas?';

  @override
  String get diaryExtraFieldDepressionSeverityLabel => 'Gravidade da depressão';

  @override
  String get diaryCategoryConquest => 'Conquista alcançada';

  @override
  String get diaryCategorySymptom => 'Registo de sintoma';

  @override
  String get diaryCategorySpeakingAbility => 'Capacidade de fala';

  @override
  String get diaryCategoryMotorAbility => 'Capacidade motora';

  @override
  String get diaryCategoryGoalStage => 'Etapa de uma meta';

  @override
  String get diaryCategoryMedicationIntake => 'Registo de medicação';

  @override
  String get diaryCategoryBloodPressureMeasurement =>
      'Medição da pressão arterial';

  @override
  String get diaryCategoryFatigueState => 'Estado de fadiga';

  @override
  String get diaryCategoryRecoveryProgress => 'Registo de recuperação';

  @override
  String get diaryCategoryFeeding => 'Dificuldade de alimentação';

  @override
  String get diaryCategoryHealthQuestionnaire =>
      'Questionário de Saúde - Humor';

  @override
  String get diaryFatigueStateNotTired => 'Nada cansado';

  @override
  String get diaryFatigueStateLittleTired => 'Pouco cansado';

  @override
  String get diaryFatigueStateModeratelyTired => 'Moderadamente cansado';

  @override
  String get diaryFatigueStateVeryTired => 'Muito cansado';

  @override
  String get diaryFatigueStateDeadTired => 'Extremamente cansado';

  @override
  String get diaryFeedingDifficultyFoodType => 'Tipo de comida';

  @override
  String get diaryFeedingDifficultyTypeTexture => 'Textura da comida';

  @override
  String get diaryFeedingDifficultyPortionSize => 'Tamanho da porção';

  @override
  String get diaryFeedingDifficultySwallowingPain => 'Dor ao engolir';

  @override
  String get diaryFeedingDifficultyTimeToEat => 'Tempo para comer';

  @override
  String get diaryFeedingDifficultyChoking => 'Engasgamento';

  @override
  String get diaryHealthQuestionnaireQuestionOne =>
      'Tive pouco interesse ou prazer em fazer coisas';

  @override
  String get diaryHealthQuestionnaireQuestionTwo =>
      'Senti desânimo, desalento ou falta de esperança';

  @override
  String get diaryHealthQuestionnaireQuestionThree =>
      'Tive dificuldade em adormecer ou em dormir sem interrupções, ou dormi demais';

  @override
  String get diaryHealthQuestionnaireQuestionFour =>
      'Senti cansaço ou falta de energia';

  @override
  String get diaryHealthQuestionnaireQuestionFive =>
      'Tive falta ou excesso de apetite';

  @override
  String get diaryHealthQuestionnaireQuestionSix =>
      'Senti que não gosto de mim próprio/a - ou que sou um(a) falhado/a ou me desiludi a mim próprio/a ou à minha família';

  @override
  String get diaryHealthQuestionnaireQuestionSeven =>
      'Tive dificuldade em concentrar-me nas coisas, como ao ler o jornal ou ver televisão';

  @override
  String get diaryHealthQuestionnaireQuestionEight =>
      'Movimentei-me ou falei tão lentamente que outras pessoas poderão ter notado. Ou o oposto: estive agitado/a a ponto de andar de um lado para o outro muito mais do que é habitual';

  @override
  String get diaryHealthQuestionnaireQuestionNine =>
      'Pensei que seria melhor estar morto/a, ou em magoar-me a mim próprio/a de alguma forma';

  @override
  String get diaryHealthQuestionnaireOptionNotAtAll => 'Nunca';

  @override
  String get diaryHealthQuestionnaireOptionSeveralDays => 'Em vários dias';

  @override
  String get diaryHealthQuestionnaireOptionMoreThanHaldTheDays =>
      'Em mais de metade dos dias';

  @override
  String get diaryHealthQuestionnaireOptionNearlyEveryDay =>
      'Em quase todos os dias';

  @override
  String get diaryDepressionSeverityMinimal => 'Depressão mínima';

  @override
  String get diaryDepressionSeverityMild => 'Depressão leve';

  @override
  String get diaryDepressionSeverityModerate => 'Depressão moderada';

  @override
  String get diaryDepressionSeverityModeratelySevere =>
      'Depressão moderadamente grave';

  @override
  String get diaryDepressionSeveritySevere => 'Depressão severa';

  @override
  String get remindersTitle => 'Lembretes';

  @override
  String get remindersNewLabel => 'Novo lembrete';

  @override
  String get remindersEditLabel => 'Editar lembrete';

  @override
  String get remindersCreateHeader =>
      'Registe aqui aquilo que deseja lembrar-se...';

  @override
  String get remindersCreateSuccessMessage => 'Lembrete registado com sucesso!';

  @override
  String get remindersEditSuccessMessage => 'Lembrete editado com sucesso!';

  @override
  String get remindersDelete => 'Eliminar lembrete';

  @override
  String get remindersDeleteConfirm =>
      'Tem a certeza que pretende eliminar este lembrete?';

  @override
  String get remindersDeleteSuccessMessage => 'Lembrete eliminada com sucesso!';

  @override
  String get remindersFieldCategoryLabel => 'Categoria';

  @override
  String get remindersFieldWeekdaysLabel => 'Dias da semana';

  @override
  String get remindersFieldTimeLabel => 'Horas';

  @override
  String get remindersExtraFieldNotesLabel => 'Notas';

  @override
  String get remindersExtraFieldDrugNameLabel => 'Medicamento';

  @override
  String get remindersCategoryMedicationIntake => 'Registo de medicação';

  @override
  String get remindersCategoryBloodPressureMeasurement =>
      'Medição da pressão arterial';

  @override
  String get remindersCategoryFatigueState => 'Estado de fadiga';

  @override
  String get remindersCategoryRecoveryProgress => 'Registo de recuperação';

  @override
  String get remindersCategoryFeeding => 'Dificuldade de alimentação';

  @override
  String get remindersCategoryDoctorAppointment => 'Consulta / Terapia';

  @override
  String get remindersCategoryHealthQuestionnaire =>
      'Questionário de Saúde - Humor';

  @override
  String get remindersEventCalendarSyncNoPermission =>
      'A aplicação não tem permissões para aceder ao calendário do dispositivo!';

  @override
  String get remindersEventCalendarSyncPartiallyFailed =>
      'A sincronização dos lembretes com o calendário está incompleta!';

  @override
  String get remindersEventCalendarSyncFailed =>
      'A sincronização dos lembretes com o calendário falhou!';

  @override
  String get testimonialsTitle => 'Testemunhos';

  @override
  String get testimonialsSurvivorsHeader =>
      'Leia e ouça histórias de sobreviventes...';

  @override
  String get testimonialsCaregiversHeader =>
      'Leia e ouça histórias de cuidadores....';

  @override
  String get testimonialsFavoritesHeader =>
      'Leia e ouça as suas histórias favoritas....';

  @override
  String get testimonialsReadHistory => 'Ler história';

  @override
  String get testimonialsListenHistory => 'Ouvir esta história';

  @override
  String get glossaryTitle => 'Glossário';

  @override
  String get glossaryFilterByTermLabel => 'Filtrar por termo';

  @override
  String get glossaryUsefulExternalResources => 'Mais informação em';

  @override
  String get glossaryDefinition => 'Definição';

  @override
  String get faqTitle => 'Perguntas Frequentes';

  @override
  String get linksTitle => 'Páginas web úteis';

  @override
  String get userProfileEditLabel => 'Editar perfil';

  @override
  String get userProfileEditSuccessMessage => 'Perfil editado com sucesso!';

  @override
  String get userProfileEmailConflict =>
      'Endereço de e-mail já está a ser utilizado!';

  @override
  String get userProfileFieldEmailLabel => 'Endereço de e-mail';

  @override
  String get userProfileFieldNameLabel => 'Nome';

  @override
  String get userProfileFieldMarketingAcceptText1 =>
      'Ao selecionar esta caixa concorda que o IPS lhe poderá enviar e-mails contendo informação acerca do AVC e outros materiais que possam ser de interesse para si, conforme descrito na ';

  @override
  String get userProfileFieldMarketingAcceptText2 =>
      ', na secção \"Materiais de marketing\".';

  @override
  String get userProfileFieldAgeGroupLabel => 'Faixa etária';

  @override
  String get userProfileFieldGenderTitle => 'Género';

  @override
  String get userProfileFieldLastStrokeTitle => 'Quando teve o seu último AVC';

  @override
  String get userProfileFieldMoreThanOneStrokeTitle => 'Já teve mais de 1 AVC';

  @override
  String get userProfileFieldAutonomyLevelTitle => 'Nível de autonomia';

  @override
  String get privacyTitle => 'Nota de privacidade';

  @override
  String get privacyNote => 'Nota de Privacidade';

  @override
  String get privacyNoteAcceptError =>
      'Necessário aceitar a nota de privacidade';

  @override
  String get privacyNoteAcceptText1 =>
      'Ao selecionar esta caixa concorda com a seguinte afirmação: Li e compreendi a informação incluída na ';

  @override
  String get privacyNoteAcceptText2 =>
      ' e autorizo a recolha, armazenamento e utilização dos meus dados pessoais, conforme descrito.';

  @override
  String get privacyMarketingAcceptText1 =>
      'Ao selecionar esta caixa concorda que o IPS lhe poderá enviar e-mails contendo informação acerca do AVC e outros materiais que possam ser de interesse para si, conforme descrito na ';

  @override
  String get privacyMarketingAcceptText2 =>
      ', na secção \"Materiais de marketing\".';

  @override
  String get settingsTitle => 'Definições';

  @override
  String get settingsOptionUserProfile => 'Editar dados pessoais';

  @override
  String get settingsOptionAccessibility => 'Opções de acessibilidade';

  @override
  String get settingsOptionPrivacy => 'Nota de privacidade';

  @override
  String get settingsOptionAbout => 'Sobre';

  @override
  String get aboutTitle => 'Sobre';

  @override
  String get caregiverTitle => 'Cuidador';

  @override
  String get caregiverOptionTestimonials => 'Testemunhos';

  @override
  String get caregiverOptionSurvivors => 'Sobreviventes';

  @override
  String get caregiverOptionCaregivers => 'Cuidadores';

  @override
  String get caregiverOptionFavorites => 'Favoritos';

  @override
  String get caregiverOptionInformation => 'Informações';

  @override
  String get caregiverOptionGlossary => 'Glossário';

  @override
  String get caregiverOptionCommonQuestions => 'Perguntas Frequentes';

  @override
  String get caregiverOptionUsefulLinks => 'Páginas web úteis';
}
