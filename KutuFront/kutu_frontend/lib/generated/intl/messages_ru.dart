// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ru';

  static String m0(age) => "Возраст: ${age}";

  static String m1(days) => "Лучший результат: ${days} дн.";

  static String m2(completed, total) => "${completed}/${total} выполнено";

  static String m3(count) => "${count} дней подряд!";

  static String m4(error) => "Ошибка подготовки файла: ${error}";

  static String m5(email) =>
      "Спасибо за ваше сообщение! Мы отправим ответ на адрес ${email}.";

  static String m6(message) => "Ошибка загрузки: ${message}";

  static String m7(name) => "Имя: ${name}";

  static String m8(count) => "${count} фото";

  static String m9(type) =>
      "В уходе уже есть средство типа «${type}». Сделайте замену.";

  static String m10(brand, volume) => "${brand} • ${volume} мл";

  static String m11(count) => "Товаров: ${count}";

  static String m12(count) => "${count} оценок";

  static String m13(email) => "Мы отправили код на ${email}";

  static String m14(count) =>
      "${Intl.plural(count, zero: 'Нет отзывов', one: '1 отзыв', few: '${count} отзыва', many: '${count} отзывов', other: '${count} отзывов')}";

  static String m15(count) => "${count} сканов";

  static String m16(error) => "Ошибка: ${error}";

  static String m17(sex) => "Пол: ${sex}";

  static String m18(diff) =>
      "Состояние кожи улучшилось на ${diff}% по сравнению с последним сканом";

  static String m19(diff) =>
      "Состояние кожи ухудшилось на ${diff}% по сравнению с последним сканом";

  static String m20(stepNumber, categoryName) =>
      "Шаг ${stepNumber}: ${categoryName}";

  static String m21(completed, total) => "${completed}/${total} шагов";

  static String m22(temp) => "Сегодня: ${temp}°C";

  static String m23(email) => "Код подтверждения отправлен на ${email}";

  static String m24(email) =>
      "Код подтверждения был отправлен на почту ${email}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accountDataUpdated": MessageLookupByLibrary.simpleMessage(
      "Данные успешно обновлены",
    ),
    "accountDeleted": MessageLookupByLibrary.simpleMessage("Аккаунт удален"),
    "accountDeletedDefault": MessageLookupByLibrary.simpleMessage(
      "Аккаунт удален",
    ),
    "accountEmailUpdatedCheck": MessageLookupByLibrary.simpleMessage(
      "Почта обновлена. Подтвердите её.",
    ),
    "accountPasswordChanged": MessageLookupByLibrary.simpleMessage(
      "Пароль успешно изменен",
    ),
    "accountPhotoUpdated": MessageLookupByLibrary.simpleMessage(
      "Фото успешно сохраненно",
    ),
    "accountTitle": MessageLookupByLibrary.simpleMessage("Аккаунт"),
    "activityByMonthTitle": MessageLookupByLibrary.simpleMessage(
      "Активность по месяцам",
    ),
    "addOwnProductTitle": MessageLookupByLibrary.simpleMessage(
      "Добавить своё средство",
    ),
    "addProductButton": MessageLookupByLibrary.simpleMessage(
      "Добавить средство",
    ),
    "addReviewTitle": MessageLookupByLibrary.simpleMessage("Написать отзыв"),
    "addToCareButton": MessageLookupByLibrary.simpleMessage("Добавить в уход"),
    "additionalCareLabel": MessageLookupByLibrary.simpleMessage(
      "Дополнительно",
    ),
    "addressLabel": MessageLookupByLibrary.simpleMessage("Адрес"),
    "ageFieldLabel": MessageLookupByLibrary.simpleMessage("Возраст"),
    "ageInfo": m0,
    "ageLabel": MessageLookupByLibrary.simpleMessage("Возраст"),
    "allFilter": MessageLookupByLibrary.simpleMessage("Все"),
    "allReviewsTitle": MessageLookupByLibrary.simpleMessage("Все отзывы"),
    "allergiesHint": MessageLookupByLibrary.simpleMessage(
      "Укажите ваши аллергии (если есть)",
    ),
    "allergiesLabel": MessageLookupByLibrary.simpleMessage("Аллергии"),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "Уже есть аккаунт? ",
    ),
    "analysisResultsTitle": MessageLookupByLibrary.simpleMessage(
      "Результаты анализа",
    ),
    "analysisSkinTitle": MessageLookupByLibrary.simpleMessage(
      "Анализ\nвашей кожи",
    ),
    "anonymousUser": MessageLookupByLibrary.simpleMessage("Аноним"),
    "anyOption": MessageLookupByLibrary.simpleMessage("Любой"),
    "applicationLabel": MessageLookupByLibrary.simpleMessage("Применение"),
    "applyButton": MessageLookupByLibrary.simpleMessage("Применить"),
    "askQuestionButton": MessageLookupByLibrary.simpleMessage(
      "Задать свой вопрос",
    ),
    "baseTypesSubtitle": MessageLookupByLibrary.simpleMessage(
      "Определяется генетикой и не меняется (кроме как с возрастом)",
    ),
    "baseTypesTitle": MessageLookupByLibrary.simpleMessage("Базовые типы кожи"),
    "bestResultDays": m1,
    "bestSeriesLabel": MessageLookupByLibrary.simpleMessage("Лучшая серия"),
    "brandLabel": MessageLookupByLibrary.simpleMessage("Бренд"),
    "brandOptionalField": MessageLookupByLibrary.simpleMessage(
      "Бренд (опционально)",
    ),
    "btnAddMorePhotos": MessageLookupByLibrary.simpleMessage(
      "Добавить еще фото",
    ),
    "btnAddPhoto": MessageLookupByLibrary.simpleMessage("Добавить фото"),
    "btnAddReview": MessageLookupByLibrary.simpleMessage("Добавить отзыв"),
    "btnAllReviews": MessageLookupByLibrary.simpleMessage("Все отзывы"),
    "btnPublish": MessageLookupByLibrary.simpleMessage("Опубликовать"),
    "btnPublishing": MessageLookupByLibrary.simpleMessage("Публикация..."),
    "btnSignIn": MessageLookupByLibrary.simpleMessage("Войти"),
    "btnStart": MessageLookupByLibrary.simpleMessage("Начать"),
    "btnVerify": MessageLookupByLibrary.simpleMessage("Подтвердить"),
    "cancelButton": MessageLookupByLibrary.simpleMessage("Отмена"),
    "cannotDetermineButton": MessageLookupByLibrary.simpleMessage(
      "Не могу определить",
    ),
    "careByTypes": MessageLookupByLibrary.simpleMessage("Ваш уход по типам"),
    "careCategories": MessageLookupByLibrary.simpleMessage("Категории средств"),
    "careCompositionTitle": MessageLookupByLibrary.simpleMessage(
      "Состав ухода",
    ),
    "careExecutionTitle": MessageLookupByLibrary.simpleMessage(
      "Выполнение ухода",
    ),
    "careHistory": MessageLookupByLibrary.simpleMessage("Используемый уход"),
    "careItemAdded": MessageLookupByLibrary.simpleMessage(
      "Средство добавлено в уход",
    ),
    "careItemRemoved": MessageLookupByLibrary.simpleMessage(
      "Средство удалено из ухода",
    ),
    "carePercentLabel": MessageLookupByLibrary.simpleMessage("Шаги %"),
    "carePlanEmpty": MessageLookupByLibrary.simpleMessage(
      "Ваш план ухода пуст",
    ),
    "categoryAdditionalCare": MessageLookupByLibrary.simpleMessage(
      "Дополнительный уход",
    ),
    "categoryCleansing": MessageLookupByLibrary.simpleMessage("Очищение"),
    "categoryEyeCare": MessageLookupByLibrary.simpleMessage(
      "Уход за кожей вокруг глаз",
    ),
    "categoryField": MessageLookupByLibrary.simpleMessage("Категория *"),
    "categoryMoisturizing": MessageLookupByLibrary.simpleMessage("Увлажнение"),
    "categoryNourishing": MessageLookupByLibrary.simpleMessage("Питание"),
    "categorySunProtection": MessageLookupByLibrary.simpleMessage(
      "Защита от солнца (SPF)",
    ),
    "categoryToning": MessageLookupByLibrary.simpleMessage("Тонизирование"),
    "changeEmailErrorDefault": MessageLookupByLibrary.simpleMessage(
      "Ошибка смены почты",
    ),
    "changeEmailInfoText": MessageLookupByLibrary.simpleMessage(
      "Отправим код подтверждения для смены на новую почту!",
    ),
    "changeEmailTitle": MessageLookupByLibrary.simpleMessage("Изменить почту"),
    "changePasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Изменить пароль",
    ),
    "chooseDateTitle": MessageLookupByLibrary.simpleMessage(
      "Укажите дату рождения",
    ),
    "chooseSexTitle": MessageLookupByLibrary.simpleMessage("Укажите ваш пол"),
    "codeMustBe6Digits": MessageLookupByLibrary.simpleMessage(
      "Код должен состоять из 6 цифр",
    ),
    "codeMustBeNumbers": MessageLookupByLibrary.simpleMessage(
      "Код должен содержать только цифры",
    ),
    "codeResentMessage": MessageLookupByLibrary.simpleMessage(
      "Код отправлен на почту",
    ),
    "codeResentToEmail": MessageLookupByLibrary.simpleMessage(
      "Код повторно отправлен на почту",
    ),
    "commentHint": MessageLookupByLibrary.simpleMessage(
      "Дополнительная информация о вашей коже",
    ),
    "commentLabel": MessageLookupByLibrary.simpleMessage("Комментарий"),
    "completedSteps": m2,
    "compositionInciField": MessageLookupByLibrary.simpleMessage(
      "Состав (INCI)",
    ),
    "compositionLabel": MessageLookupByLibrary.simpleMessage("Состав"),
    "compositionRecognizedSuccess": MessageLookupByLibrary.simpleMessage(
      "Состав успешно распознан!",
    ),
    "concernZonesLabel": MessageLookupByLibrary.simpleMessage("Зоны внимания"),
    "concernsLabel": MessageLookupByLibrary.simpleMessage("Требует внимания"),
    "confirmButton": MessageLookupByLibrary.simpleMessage("Подтвердить"),
    "confirmPasswordLabel": MessageLookupByLibrary.simpleMessage(
      "Повторите новый пароль",
    ),
    "conflictDialogTitle": MessageLookupByLibrary.simpleMessage(
      "Конфликт активных компонентов",
    ),
    "contactUsTitle": MessageLookupByLibrary.simpleMessage("Связаться с нами"),
    "continueButton": MessageLookupByLibrary.simpleMessage("Продолжить"),
    "countryLabel": MessageLookupByLibrary.simpleMessage("Страна"),
    "cropImageTitle": MessageLookupByLibrary.simpleMessage("Обрежьте фото"),
    "cropOcrTitle": MessageLookupByLibrary.simpleMessage("Выделите состав"),
    "currentPasswordLabel": MessageLookupByLibrary.simpleMessage(
      "Текущий пароль",
    ),
    "dateOfBirthLabel": MessageLookupByLibrary.simpleMessage("Дата рождения"),
    "daysInRow": m3,
    "daysLabel": MessageLookupByLibrary.simpleMessage("дн."),
    "daysSeriesLabel": MessageLookupByLibrary.simpleMessage("Серия дней"),
    "deleteAccountButton": MessageLookupByLibrary.simpleMessage(
      "Удалить аккаунт",
    ),
    "deleteAccountConfirmation": MessageLookupByLibrary.simpleMessage(
      "Вы действительно хотите\nудалить аккаунт?",
    ),
    "deleteButton": MessageLookupByLibrary.simpleMessage("Удалить"),
    "deleteConflictingAndAdd": MessageLookupByLibrary.simpleMessage(
      "Удалить конфликтующие и добавить",
    ),
    "deleteReviewConfirmation": MessageLookupByLibrary.simpleMessage(
      "Это действие нельзя будет отменить.",
    ),
    "deleteReviewTitle": MessageLookupByLibrary.simpleMessage(
      "Удалить этот отзыв?",
    ),
    "descriptionLabel": MessageLookupByLibrary.simpleMessage("Описание"),
    "editButton": MessageLookupByLibrary.simpleMessage("Редактировать"),
    "editPhotoWarning": MessageLookupByLibrary.simpleMessage(
      "Загрузка новых фотографий полностью заменит старые. Оставьте пустым, чтобы сохранить текущие.",
    ),
    "editReviewTitle": MessageLookupByLibrary.simpleMessage(
      "Редактировать отзыв",
    ),
    "emailFieldLabel": MessageLookupByLibrary.simpleMessage("Почта"),
    "emailNoAppError": MessageLookupByLibrary.simpleMessage(
      "Почтовое приложение не найдено на устройстве",
    ),
    "emailOpenError": MessageLookupByLibrary.simpleMessage(
      "Произошла ошибка при открытии почты",
    ),
    "emailSection": MessageLookupByLibrary.simpleMessage("Почта"),
    "emailVerifiedSuccess": MessageLookupByLibrary.simpleMessage(
      "Почта успешно подтверждена",
    ),
    "enterCodeError": MessageLookupByLibrary.simpleMessage("Введите код"),
    "enterCodeTitle": MessageLookupByLibrary.simpleMessage("Введите\nкод"),
    "enterCurrentPasswordError": MessageLookupByLibrary.simpleMessage(
      "Введите текущий пароль",
    ),
    "enterMessageError": MessageLookupByLibrary.simpleMessage(
      "Введите сообщение",
    ),
    "enterMessageHint": MessageLookupByLibrary.simpleMessage(
      "Введите сообщение",
    ),
    "enterNewPasswordError": MessageLookupByLibrary.simpleMessage(
      "Введите новый пароль",
    ),
    "enterNewPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Введите\nновый пароль",
    ),
    "errIncorrectEmailOrPassword": MessageLookupByLibrary.simpleMessage(
      "Неверный email или пароль",
    ),
    "errInternalServer": MessageLookupByLibrary.simpleMessage(
      "Внутренняя ошибка сервера",
    ),
    "errInvalidVerificationCode": MessageLookupByLibrary.simpleMessage(
      "Неверный код подтверждения",
    ),
    "errLoadReviews": MessageLookupByLibrary.simpleMessage(
      "Ошибка загрузки отзывов",
    ),
    "errPostReview": MessageLookupByLibrary.simpleMessage(
      "Ошибка публикации отзыва",
    ),
    "errResourceNotFound": MessageLookupByLibrary.simpleMessage(
      "Ресурс не найден",
    ),
    "errUnknown": MessageLookupByLibrary.simpleMessage(
      "Что-то пошло не так. Проверьте соединение.",
    ),
    "errUserAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "Пользователь с таким email уже существует",
    ),
    "errUserNotFound": MessageLookupByLibrary.simpleMessage(
      "Пользователь не найден",
    ),
    "errorEmptyConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "Повторите пароль",
    ),
    "errorEmptyEmail": MessageLookupByLibrary.simpleMessage("Введите email"),
    "errorEmptyName": MessageLookupByLibrary.simpleMessage("Введите имя"),
    "errorEmptyPassword": MessageLookupByLibrary.simpleMessage(
      "Введите пароль",
    ),
    "errorInvalidEmail": MessageLookupByLibrary.simpleMessage(
      "Некорректный email",
    ),
    "errorLabel": MessageLookupByLibrary.simpleMessage("Ошибка"),
    "errorNoDigit": MessageLookupByLibrary.simpleMessage(
      "Нужна хотя бы одна цифра",
    ),
    "errorNoSpecialChar": MessageLookupByLibrary.simpleMessage(
      "Нужен хотя бы один спец. знак (!@#...)",
    ),
    "errorNoUppercase": MessageLookupByLibrary.simpleMessage(
      "Нужна хотя бы одна заглавная буква",
    ),
    "errorPasswordMismatch": MessageLookupByLibrary.simpleMessage(
      "Пароли не совпадают",
    ),
    "errorShortPassword": MessageLookupByLibrary.simpleMessage(
      "Минимум 6 символов",
    ),
    "eveningCareLabel": MessageLookupByLibrary.simpleMessage("Вечерний уход"),
    "executionFor30Days": MessageLookupByLibrary.simpleMessage(
      "Выполнение за 30 дней",
    ),
    "failedToOpenLink": MessageLookupByLibrary.simpleMessage(
      "Не удалось открыть ссылку",
    ),
    "faqA1": MessageLookupByLibrary.simpleMessage(
      "Мы не просто подбираем косметику по «типу кожи». Наш алгоритм анализирует три уровня данных: общие дерматологические стандарты, ваши личные изменения (динамику) и состав конкретных средств. Если нейросеть фиксирует покраснение или воспаление, она не просто предлагает «крем от прыщей», а ищет в базе продукты с доказанной концентрацией ниацинамида, центеллы или салициловой кислоты. Мы опираемся на химию составов, а не на рекламные обещания брендов.",
    ),
    "faqA2": MessageLookupByLibrary.simpleMessage(
      "Да, это одна из наших ключевых функций.Для женщин: Мы знаем, что в определенные фазы цикла кожа становится более склонной к жирности и воспалениям. В эти периоды система автоматически повышает «вес» успокаивающих и себорегулирующих компонентов в ваших рекомендациях. Для мужчин: Мы учитываем, что мужская кожа обычно плотнее и ежедневно подвергается стрессу из-за бритья. Поэтому акцент смещается на восстановление защитного барьера и глубокое увлажнение (пантенол, алоэ).",
    ),
    "faqA3": MessageLookupByLibrary.simpleMessage(
      "Наша цель — скинимализм (skinimalism). Мы обучаем вас понимать, как работают активы. Вместо пяти средств с похожим действием, приложение поможет собрать «базовый гардероб» из 3–4 продуктов, которые действительно закрывают потребности вашей кожи. Мы анализируем составы на наличие дублирующих или конфликтующих компонентов, чтобы вы не тратили бюджет на маркетинг, а инвестировали в результат.",
    ),
    "faqA4": MessageLookupByLibrary.simpleMessage(
      "Кожа — это живой орган, который меняется под влиянием погоды, стресса и еды. Ежедневные отметки позволяют алгоритму выстроить «персональную кривую» вашей кожи. Через 2–3 недели трекинга приложение сможет сказать: «Смотри, после использования этого плана твоя кожа улучшилась на 20%» или, наоборот, вовремя предупредит, что текущий уход вызывает раздражение, и предложит его заменить.",
    ),
    "faqA5": MessageLookupByLibrary.simpleMessage(
      "Совсем нет. Мы берем сложную расшифровку INCI (состава) на себя. В приложении вы найдете обучающие статьи, которые простым языком объясняют: почему не стоит бояться сульфатов в смываемых средствах, как работает ретинол и почему SPF нужен даже в облачную погоду. Мы даем вам знания, чтобы вы могли уверенно читать этикетку любого бренда в магазине.",
    ),
    "faqA6": MessageLookupByLibrary.simpleMessage(
      "Наше приложение — это высокотехнологичный помощник по уходу и образовательная платформа, но не замена врачу. Мы помогаем корректировать ежедневное состояние кожи, бороться с легкими формами акне, сухостью или возрастными изменениями. Однако, если алгоритм заметит признаки серьезных кожных заболеваний, мы будем первыми, кто порекомендует вам обратиться к профильному специалисту. Наша задача — профилактика и грамотный бытовой уход.",
    ),
    "faqCategoryValidator": MessageLookupByLibrary.simpleMessage(
      "Выберите категорию",
    ),
    "faqCompositionError": MessageLookupByLibrary.simpleMessage(
      "Ошибка в данных приложения",
    ),
    "faqImprovementSuggestion": MessageLookupByLibrary.simpleMessage(
      "Предложение по улучшению",
    ),
    "faqOther": MessageLookupByLibrary.simpleMessage("Другое"),
    "faqQ1": MessageLookupByLibrary.simpleMessage(
      "Как приложение понимает, что нужно именно моей коже, и почему я могу доверять этим рекомендациям?",
    ),
    "faqQ2": MessageLookupByLibrary.simpleMessage(
      "Учитывает ли приложение особенности женского цикла или специфику мужской кожи?",
    ),
    "faqQ3": MessageLookupByLibrary.simpleMessage(
      "Как ваше приложение поможет мне перестать покупать «лишние баночки»?",
    ),
    "faqQ4": MessageLookupByLibrary.simpleMessage(
      "Зачем мне отмечать свой уход в трекере каждый день?",
    ),
    "faqQ5": MessageLookupByLibrary.simpleMessage(
      "Нужно ли мне быть экспертом в химии, чтобы разобраться в составах через ваше приложение?",
    ),
    "faqQ6": MessageLookupByLibrary.simpleMessage(
      "Может ли приложение заменить поход к дерматологу?",
    ),
    "faqTechProblem": MessageLookupByLibrary.simpleMessage(
      "Техническая проблема",
    ),
    "faqTitle": MessageLookupByLibrary.simpleMessage("Вопросы и ответы"),
    "favoritesTitle": MessageLookupByLibrary.simpleMessage("Избранное"),
    "filePreparationError": m4,
    "fillRequiredFields": MessageLookupByLibrary.simpleMessage(
      "Заполните все обязательные поля",
    ),
    "filterAny": MessageLookupByLibrary.simpleMessage("Любой"),
    "filterUnder20": MessageLookupByLibrary.simpleMessage("до 20"),
    "filtersTitle": MessageLookupByLibrary.simpleMessage("Фильтры"),
    "findAnotherProduct": MessageLookupByLibrary.simpleMessage(
      "Найти другой продукт",
    ),
    "finishButton": MessageLookupByLibrary.simpleMessage("Завершить"),
    "forYouSection": MessageLookupByLibrary.simpleMessage("Для вас"),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Забыли пароль?"),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Забыли\nпароль?",
    ),
    "forwardButton": MessageLookupByLibrary.simpleMessage("Вперед"),
    "genderFemale": MessageLookupByLibrary.simpleMessage("Женский"),
    "genderMale": MessageLookupByLibrary.simpleMessage("Мужской"),
    "genderNotSpecify": MessageLookupByLibrary.simpleMessage("Не указывать"),
    "genderOther": MessageLookupByLibrary.simpleMessage("Другое"),
    "getCareButton": MessageLookupByLibrary.simpleMessage("Получить уход"),
    "getPlanButton": MessageLookupByLibrary.simpleMessage("Получить план"),
    "goToCareButton": MessageLookupByLibrary.simpleMessage("Перейти к уходу"),
    "goToHome": MessageLookupByLibrary.simpleMessage("На главную"),
    "goToProductButton": MessageLookupByLibrary.simpleMessage(
      "Перейти к товару",
    ),
    "goToScanSection": MessageLookupByLibrary.simpleMessage(
      "Перейдите в раздел сканирования, чтобы подобрать подходящую косметику.",
    ),
    "greetingAfternoon": MessageLookupByLibrary.simpleMessage("Добрый день"),
    "greetingEvening": MessageLookupByLibrary.simpleMessage("Добрый вечер"),
    "greetingMorning": MessageLookupByLibrary.simpleMessage("Доброе утро"),
    "greetingNight": MessageLookupByLibrary.simpleMessage("Доброй ночи"),
    "helpSendError": MessageLookupByLibrary.simpleMessage(
      "Не удалось отправить сообщение. Попробуйте ещё раз.",
    ),
    "helpThankYouBody": m5,
    "helpThankYouTitle": MessageLookupByLibrary.simpleMessage(
      "Сообщение отправлено!",
    ),
    "helpTitle": MessageLookupByLibrary.simpleMessage("Помощь"),
    "hintReviewText": MessageLookupByLibrary.simpleMessage(
      "Расскажите о своих впечатлениях...",
    ),
    "historyEmpty": MessageLookupByLibrary.simpleMessage("История пуста"),
    "historyScanningTitle": MessageLookupByLibrary.simpleMessage(
      "История сканирований",
    ),
    "howToDetermineTitle": MessageLookupByLibrary.simpleMessage(
      "Как определить тип?",
    ),
    "howToKnowLabel": MessageLookupByLibrary.simpleMessage("Как узнать?"),
    "instructionAdditionalHeader1": MessageLookupByLibrary.simpleMessage(
      "Дополнительный уход",
    ),
    "instructionAdditionalHeader2": MessageLookupByLibrary.simpleMessage(
      "Основные виды дополнительного ухода:",
    ),
    "instructionAdditionalHeader3": MessageLookupByLibrary.simpleMessage(
      "Когда использовать дополнительный уход?",
    ),
    "instructionAdditionalHeader4": MessageLookupByLibrary.simpleMessage(
      "Как использовать?",
    ),
    "instructionAdditionalText1": MessageLookupByLibrary.simpleMessage(
      "Дополнительный уход — это эффективные средства, которые дополняют вашу основную косметическую рутину. Они направлены на решение специфических проблем кожи: питают, восстанавливают, успокаивают и защищают.",
    ),
    "instructionAdditionalText2": MessageLookupByLibrary.simpleMessage(
      "1. Очищение: Энзимные пудры, скрабы и кислотные пилинги (1–2 раза в неделю) удаляют ороговевшие клетки.\n2. Увлажнение и питание: Тканевые, кремовые или гелевые маски интенсивно питают кожу.\n3. Интенсивное воздействие: Сыворотки с высокой концентрацией активных веществ (витамин С, ретинол, гиалуроновая кислота).",
    ),
    "instructionAdditionalText3": MessageLookupByLibrary.simpleMessage(
      "- В качестве «скорой помощи» при обезвоживании, тусклости или раздражении кожи.\n- Зимой — для защиты от ветра и мороза, летом — для защиты от УФ-лучей.\n- Для улучшения эффективности основной уходовой рутины.",
    ),
    "instructionAdditionalText4": MessageLookupByLibrary.simpleMessage(
      "Правила применения описаны на упаковке каждого продукта. Обычно дополнительные средства наносят после очищения и тонизирования, но до увлажнения. Важно не смешивать слишком много активных компонентов одновременно, чтобы избежать раздражения.",
    ),
    "instructionAdditionalTitle": MessageLookupByLibrary.simpleMessage(
      "Дополнительный уход",
    ),
    "instructionCleansingHeader1": MessageLookupByLibrary.simpleMessage(
      "Почему это важно?",
    ),
    "instructionCleansingHeader2": MessageLookupByLibrary.simpleMessage(
      "Умывание лица: основы",
    ),
    "instructionCleansingText1": MessageLookupByLibrary.simpleMessage(
      "То, как вы умываетесь, может существенно повлиять на ваш внешний вид. Следуйте этим советам дерматологов, чтобы сохранить здоровье кожи лица.",
    ),
    "instructionCleansingText2": MessageLookupByLibrary.simpleMessage(
      "Смочите лицо теплой водой и нанесите очищающее средство кончиками пальцев. Использование мочалки, сетчатой губки или чего-либо, кроме кончиков пальцев, может вызвать раздражение кожи. Не поддавайтесь искушению тереть кожу, потому что трение раздражает кожу. Промойте теплой водой и промокните насухо мягким полотенцем.",
    ),
    "instructionCleansingText3": MessageLookupByLibrary.simpleMessage(
      "Умывайте лицо один раз утром и один раз вечером, а также после сильного потоотделения. Пот, особенно при ношении шапки или шлема, раздражает кожу. Умывайтесь как можно скорее после потоотделения.",
    ),
    "instructionCleansingTip1": MessageLookupByLibrary.simpleMessage(
      "Ограничьте количество умываний до двух раз в день и только после потоотделения.",
    ),
    "instructionCleansingTitle": MessageLookupByLibrary.simpleMessage(
      "Искусство очищения",
    ),
    "instructionCreamHeader1": MessageLookupByLibrary.simpleMessage(
      "Базовые принципы",
    ),
    "instructionCreamHeader2": MessageLookupByLibrary.simpleMessage("Ошибки"),
    "instructionCreamHeader3": MessageLookupByLibrary.simpleMessage(
      "Нанесение крема по массажным линиям",
    ),
    "instructionCreamText1": MessageLookupByLibrary.simpleMessage(
      "Любые процедуры по уходу за кожей должны начинаться «с чистого листа». Перед нанесением крема всегда нужно мыть лицо с тёплой водой и средством, подходящим для вашего типа кожи. Сразу после этого можете дополнительно ополоснуть лицо холодной водой и легко промокнуть его мягким полотенцем.",
    ),
    "instructionCreamText2": MessageLookupByLibrary.simpleMessage(
      "Одна из основных ошибок при нанесении крема на лицо - это его количество. Лёгкие увлажняющие кремы с низким содержанием масел впитываются в кожу быстрее и поэтому их требуется больше. В свою очередь, жирные питательные кремы способны покрывать большую часть лица с самой маленькой долей продукта.",
    ),
    "instructionCreamText3": MessageLookupByLibrary.simpleMessage(
      "Вместо того, чтобы погрузить свои пальцы в крем и начать втирать всё это в своё лицо, заведите привычку наносить все средства по уходу постепенно:\n1. Из тубы выдавите гороховое количество крема на тыльную сторону ладони.\n2. Распределите небольшое количество крема с ладони по одной части лица. Наносите маленькими точками, затем массируйте лёгкими круговыми движениями вверх.\n3. Только после покрытия кремом одной области переходите к следующей.\n4. Не забывайте о шее – кожа на ней очень тонкая и склонна к преждевременному старению.\n5. В конце удалите излишки крема ватным диском или мягкой салфеткой.",
    ),
    "instructionCreamText4": MessageLookupByLibrary.simpleMessage(
      "Главные правила:\n1. Массировать лицо лучше всего безымянным пальцем.\n2. Щеки и лоб следует массировать круговыми движениями от центра лица вверх и наружу.\n3. Нос, подбородок и шея массируются прямыми движениями вверх-вниз.",
    ),
    "instructionCreamText5": MessageLookupByLibrary.simpleMessage(
      "В целом, нанесение крема по массажным линиям может выполняться как круговыми, так и прямыми движениями. Главное – направление вверх. Если не получается двигаться кругами без растягивания кожи, лучше используйте ровные скользящие движения.",
    ),
    "instructionCreamText6": MessageLookupByLibrary.simpleMessage(
      "Как только вы нанесли увлажняющий крем, выждите 2–3 минуты, чтобы кожа впитала его. Только после этого можно приступать к нанесению остальных косметических средств.",
    ),
    "instructionCreamTitle": MessageLookupByLibrary.simpleMessage(
      "Правила нанесения крема",
    ),
    "instructionEyeHeader1": MessageLookupByLibrary.simpleMessage(
      "Главное правило",
    ),
    "instructionEyeHeader2": MessageLookupByLibrary.simpleMessage(
      "Как наносить крем вокруг глаз",
    ),
    "instructionEyeText1": MessageLookupByLibrary.simpleMessage(
      "Крем вокруг глаз наносится в первую очередь, до всех остальных кремов для лица. Кожа в этой области очень тонкая и нежная, и ей требуется особый уход.",
    ),
    "instructionEyeText2": MessageLookupByLibrary.simpleMessage(
      "Зачерпните крошечное количество средства чистым шпателем, нанесите на безымянный палец и аккуратно нанесите на веки, избегая натягивания кожи. Безымянный – самый слабый палец, что делает его идеальным для нежной кожи вокруг глаз.",
    ),
    "instructionEyeTitle": MessageLookupByLibrary.simpleMessage(
      "Уход вокруг глаз",
    ),
    "instructionNotFound": MessageLookupByLibrary.simpleMessage(
      "Инструкция не найдена",
    ),
    "instructionSunHeader1": MessageLookupByLibrary.simpleMessage(
      "Когда нужен санскрин?",
    ),
    "instructionSunHeader2": MessageLookupByLibrary.simpleMessage(
      "Как работают кремы с СПФ?",
    ),
    "instructionSunHeader3": MessageLookupByLibrary.simpleMessage(
      "Правила применения",
    ),
    "instructionSunText1": MessageLookupByLibrary.simpleMessage(
      "У регулярного использования санскринов есть свои плюсы:\n1. замедление процессов старения;\n2. борьба со свободными радикалами;\n3. сохранение эластичности и упругости кожи;\n4. профилактика появления пигментных пятен и неровного тона.",
    ),
    "instructionSunText2": MessageLookupByLibrary.simpleMessage(
      "Наносить солнцезащитные средства нужно не только на пляже. Ультрафиолет не менее опасен в городских условиях (и в солнечную, и в пасмурную погоду), в помещениях и транспорте. Чтобы защитить кожу от фотостарения, важно знать, как пользоваться СПФ-кремом.",
    ),
    "instructionSunText3": MessageLookupByLibrary.simpleMessage(
      "SPF (Sun Protection Factor) – это степень защиты кожи от солнечных лучей. Числовой индекс показывает, сколько ультрафиолетовых лучей может нейтрализовать ваш крем.\n\nПросто: 100% – все солнечные лучи. При нанесении SPF 30 только 3,3% излучения попадёт на кожу.\n\nКак часто повторять нанесение? Общее правило: обновлять покрытие каждые 2–3 часа, а также после контакта с водой.",
    ),
    "instructionSunText4": MessageLookupByLibrary.simpleMessage(
      "Виды фильтров в СПФ-кремах:\n1. Химические – поглощают солнечное излучение.\n2. Физические (минеральные) – создают барьерный слой, отражающий ультрафиолет.\n3. Инкапсулированные – обеспечивают пролонгированную защиту.",
    ),
    "instructionSunText5": MessageLookupByLibrary.simpleMessage(
      "Особенно уязвимые зоны для солнечных лучей: родинки, участки с пигментными пятнами и постакне, а также нос, уши, проборы в волосах. При нанесении санскрина уделяйте им особое внимание.",
    ),
    "instructionSunTip1": MessageLookupByLibrary.simpleMessage(
      "Уделяйте особое внимание «проблемным» зонам",
    ),
    "instructionSunTitle": MessageLookupByLibrary.simpleMessage(
      "Защита от солнца",
    ),
    "instructionToningHeader1": MessageLookupByLibrary.simpleMessage(
      "Зачем нужен тонер?",
    ),
    "instructionToningHeader2": MessageLookupByLibrary.simpleMessage(
      "Использование тонера: способ №1",
    ),
    "instructionToningHeader3": MessageLookupByLibrary.simpleMessage(
      "Способ №2",
    ),
    "instructionToningHeader4": MessageLookupByLibrary.simpleMessage(
      "Как лучше всего использовать летом: способ №3",
    ),
    "instructionToningHeader5": MessageLookupByLibrary.simpleMessage(
      "Способ №4",
    ),
    "instructionToningHeader6": MessageLookupByLibrary.simpleMessage(
      "Способ №5",
    ),
    "instructionToningText1": MessageLookupByLibrary.simpleMessage(
      "Тонер – это многофункциональное средство, действие которого направлено на питание и очищение кожи, ее осветление и увлажнение. Некоторые тонеры помогают отшелушивать отмершие частички эпидермиса, другие – работают на матирование кожного покрова или его смягчение. Если формула средства содержит успокаивающие ингредиенты – тонер поможет справиться с повышенной чувствительностью и избавиться от раздражений.",
    ),
    "instructionToningText2": MessageLookupByLibrary.simpleMessage(
      "Тонер наносится кончиками пальцев. Такой способ подойдет для ухода за кожей всех типов и возрастов. Он помогает улучшить ток крови в кожных покровах, глубоко увлажнить кожу. Нанесите небольшое количество средства на пальцы и распределите тонер по всей поверхности кожи лица. Не втирайте средство – достаточно аккуратно «вбить» его похлопывающими движениями кончиками пальцев в кожу.",
    ),
    "instructionToningText3": MessageLookupByLibrary.simpleMessage(
      "Еще один популярный вариант использования тонера – с помощью ватного диска. Нанесите небольшое количество средства на диск и протрите лицо по массажным линиям. Помимо своего основного воздействия тонер в таком случае выполняет роль средства для массажа, хорошо очищает кожу от излишков жира, частиц косметики, пыли. При таком способе нанесения тонер не забивает поры и не утяжеляет кожу.",
    ),
    "instructionToningText4": MessageLookupByLibrary.simpleMessage(
      "В продаже вы можете увидеть тонеры в бутылочках с пульверизатором. Такие мисты идеальны для использования в теплое время года и освежения лица в любое удобное время. Достаточно распылить содержимое флакона на кожу. Излишки тонера вместе с загрязнениями можно промокнуть салфеткой.",
    ),
    "instructionToningText5": MessageLookupByLibrary.simpleMessage(
      "Обладательницам сухой кожи рекомендуется наносить тонер в виде маски. Нанесите средство обильным слоем на салфетки или ватные диски и распределите по коже лица. Для воздействия достаточно 10–15 минут.",
    ),
    "instructionToningText6": MessageLookupByLibrary.simpleMessage(
      "Еще одна популярная технология нанесения тонера – многослойность. В таком случае средство наносится на кожу в несколько этапов:",
    ),
    "instructionToningText7": MessageLookupByLibrary.simpleMessage(
      "1 слой наносится пальцами на увлажненную кожу; второй и последующие слои (всего их должно быть 7) – похлопывающими движениями ладоней. Поверх семи слоев тонера наносится легкий крем в соответствие с типом кожи.",
    ),
    "instructionToningTitle": MessageLookupByLibrary.simpleMessage("О тонере"),
    "interestingSection": MessageLookupByLibrary.simpleMessage("Интересное"),
    "introStep1Desc": MessageLookupByLibrary.simpleMessage(
      "Ответьте на три простых вопроса.",
    ),
    "introStep1Title": MessageLookupByLibrary.simpleMessage("Шаг 1"),
    "introStep2Desc": MessageLookupByLibrary.simpleMessage(
      "Сделайте фото лица для проведения анализа.",
    ),
    "introStep2Title": MessageLookupByLibrary.simpleMessage("Шаг 2"),
    "introStep3Desc": MessageLookupByLibrary.simpleMessage(
      "Откройте подробный отчет с планом ухода.",
    ),
    "introStep3Title": MessageLookupByLibrary.simpleMessage("Шаг 3"),
    "issueAcne": MessageLookupByLibrary.simpleMessage("Акне"),
    "issueBags": MessageLookupByLibrary.simpleMessage("Мешки под глазами"),
    "issueDarkCircles": MessageLookupByLibrary.simpleMessage("Темные круги"),
    "issuePigmentation": MessageLookupByLibrary.simpleMessage(
      "Пигментные пятна",
    ),
    "issuePores": MessageLookupByLibrary.simpleMessage("Поры"),
    "issueRedness": MessageLookupByLibrary.simpleMessage("Покраснения"),
    "issueScars": MessageLookupByLibrary.simpleMessage("Рубцы"),
    "issueWrinkles": MessageLookupByLibrary.simpleMessage("Морщины"),
    "labelConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "Повторите пароль",
    ),
    "labelEmail": MessageLookupByLibrary.simpleMessage("E-mail"),
    "labelName": MessageLookupByLibrary.simpleMessage("Ваше имя"),
    "labelPassword": MessageLookupByLibrary.simpleMessage("Пароль"),
    "labelPhotos": MessageLookupByLibrary.simpleMessage("Фотографии"),
    "labelReviewText": MessageLookupByLibrary.simpleMessage("Текст отзыва"),
    "labelYourRating": MessageLookupByLibrary.simpleMessage("Ваша оценка"),
    "languageTitle": MessageLookupByLibrary.simpleMessage("Язык"),
    "last30DaysLabel": MessageLookupByLibrary.simpleMessage(
      "Последние 30 дней",
    ),
    "linkRegister": MessageLookupByLibrary.simpleMessage("Зарегистрироваться"),
    "linkSignIn": MessageLookupByLibrary.simpleMessage("Войти"),
    "loadDataFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить данные",
    ),
    "loadingError": m6,
    "loadingProducts": MessageLookupByLibrary.simpleMessage(
      "Загрузка товаров...",
    ),
    "loginToFavorite": MessageLookupByLibrary.simpleMessage(
      "Для добавления в избранное нужно войти",
    ),
    "logoutButton": MessageLookupByLibrary.simpleMessage("Выйти"),
    "messageLabel": MessageLookupByLibrary.simpleMessage("Сообщение"),
    "morningCareLabel": MessageLookupByLibrary.simpleMessage("Утренний уход"),
    "msgEnterText": MessageLookupByLibrary.simpleMessage(
      "Напишите текст отзыва",
    ),
    "msgReviewPublished": MessageLookupByLibrary.simpleMessage(
      "Отзыв опубликован!",
    ),
    "msgSetRating": MessageLookupByLibrary.simpleMessage("Поставьте оценку"),
    "msgVerificationRequired": MessageLookupByLibrary.simpleMessage(
      "Требуется верификация",
    ),
    "multipleAllowed": MessageLookupByLibrary.simpleMessage("Можно несколько"),
    "myReviewsTitle": MessageLookupByLibrary.simpleMessage("Мои отзывы"),
    "nameFieldLabel": MessageLookupByLibrary.simpleMessage("Имя"),
    "nameInfo": m7,
    "newCareButton": MessageLookupByLibrary.simpleMessage("Обновить уход"),
    "newPasswordLabel": MessageLookupByLibrary.simpleMessage("Новый пароль"),
    "nextButton": MessageLookupByLibrary.simpleMessage("Далее"),
    "noAccount": MessageLookupByLibrary.simpleMessage("Нет аккаунта? "),
    "noAnalysisData": MessageLookupByLibrary.simpleMessage(
      "Нет данных анализа",
    ),
    "noApplicationInfo": MessageLookupByLibrary.simpleMessage(
      "Информация о применении отсутствует",
    ),
    "noBrandDescription": MessageLookupByLibrary.simpleMessage(
      "Описание отсутствует.",
    ),
    "noBrandProducts": MessageLookupByLibrary.simpleMessage(
      "У этого бренда пока нет продуктов.",
    ),
    "noCompositionInfo": MessageLookupByLibrary.simpleMessage(
      "Информация о составе отсутствует",
    ),
    "noDataLabel": MessageLookupByLibrary.simpleMessage("Нет данных"),
    "noDescription": MessageLookupByLibrary.simpleMessage(
      "Описание отсутствует",
    ),
    "noNewNotifications": MessageLookupByLibrary.simpleMessage(
      "Нет новых уведомлений",
    ),
    "noPlanNow": MessageLookupByLibrary.simpleMessage("Нет плана\nна сейчас"),
    "noProductsMatchFilters": MessageLookupByLibrary.simpleMessage(
      "Нет товаров, соответствующих фильтрам",
    ),
    "noReviewsYet": MessageLookupByLibrary.simpleMessage(
      "Отзывов пока нет. Будьте первым!",
    ),
    "noReviewsYetPersonal": MessageLookupByLibrary.simpleMessage(
      "У вас пока нет отзывов",
    ),
    "noStoreLinks": MessageLookupByLibrary.simpleMessage(
      "К сожалению, ссылок на магазины пока нет.",
    ),
    "notFoundAnswerText": MessageLookupByLibrary.simpleMessage(
      "Если вы не нашли ответ на свой вопрос, напишите нам напрямую.",
    ),
    "notSpecified": MessageLookupByLibrary.simpleMessage("Не указан"),
    "nothingFound": MessageLookupByLibrary.simpleMessage("Ничего не найдено!"),
    "notifGroupEarlier": MessageLookupByLibrary.simpleMessage("Ранее"),
    "notifGroupLastWeek": MessageLookupByLibrary.simpleMessage(
      "Последние 7 дней",
    ),
    "notifGroupToday": MessageLookupByLibrary.simpleMessage("Сегодня"),
    "notifGroupYesterday": MessageLookupByLibrary.simpleMessage("Вчера"),
    "notifQuarterlyBody": MessageLookupByLibrary.simpleMessage(
      "Прошло 3 месяца — рекомендуем обновить программу ухода.",
    ),
    "notifQuarterlyTitle": MessageLookupByLibrary.simpleMessage(
      "Обновите уход за кожей",
    ),
    "notifWeeklyScanBody": MessageLookupByLibrary.simpleMessage(
      "Необходимо выполнить еженедельное сканирование.",
    ),
    "notifWeeklyScanTitle": MessageLookupByLibrary.simpleMessage(
      "Еженедельное сканирование",
    ),
    "notificationEveningBody": MessageLookupByLibrary.simpleMessage(
      "Не забудьте про вечерний уход.",
    ),
    "notificationEveningTitle": MessageLookupByLibrary.simpleMessage(
      "Добрый вечер! 🌙",
    ),
    "notificationMorningBody": MessageLookupByLibrary.simpleMessage(
      "Время для утреннего ухода за кожей.",
    ),
    "notificationMorningTitle": MessageLookupByLibrary.simpleMessage(
      "Доброе утро! ☀️",
    ),
    "notificationsTitle": MessageLookupByLibrary.simpleMessage("Уведомления"),
    "okButton": MessageLookupByLibrary.simpleMessage("ОК"),
    "onlyOne": MessageLookupByLibrary.simpleMessage("Только одно"),
    "onlyPopular": MessageLookupByLibrary.simpleMessage("Только популярные"),
    "optionalStep": MessageLookupByLibrary.simpleMessage("Необязательный шаг"),
    "overallScoreLabel": MessageLookupByLibrary.simpleMessage("Общий счет: "),
    "overallStatisticsTitle": MessageLookupByLibrary.simpleMessage(
      "Ваши показатели",
    ),
    "passwordChangeError": MessageLookupByLibrary.simpleMessage(
      "Ошибка смены пароля",
    ),
    "passwordChangeSuccess": MessageLookupByLibrary.simpleMessage(
      "Пароль успешно изменен",
    ),
    "passwordChangedSuccess": MessageLookupByLibrary.simpleMessage(
      "Ваш пароль был успешно изменен",
    ),
    "passwordDigitError": MessageLookupByLibrary.simpleMessage(
      "Нужна хотя бы одна цифра",
    ),
    "passwordMinLengthError": MessageLookupByLibrary.simpleMessage(
      "Минимум 6 символов",
    ),
    "passwordSection": MessageLookupByLibrary.simpleMessage("Пароль"),
    "passwordSpecialCharError": MessageLookupByLibrary.simpleMessage(
      "Нужен хотя бы один спец. знак (!@#...)",
    ),
    "passwordUppercaseError": MessageLookupByLibrary.simpleMessage(
      "Нужна хотя бы одна заглавная буква",
    ),
    "passwordsDoNotMatchError": MessageLookupByLibrary.simpleMessage(
      "Пароли не совпадают",
    ),
    "permissionCameraError": MessageLookupByLibrary.simpleMessage(
      "Отсутствует разрешение на использование камеры",
    ),
    "permissionGalleryError": MessageLookupByLibrary.simpleMessage(
      "Отсутствует разрешение на доступ к галерее",
    ),
    "personalDataSection": MessageLookupByLibrary.simpleMessage(
      "Личные Данные",
    ),
    "personalDataTitle": MessageLookupByLibrary.simpleMessage("Личные данные"),
    "photoCount": m8,
    "photoLabel": MessageLookupByLibrary.simpleMessage("Фото"),
    "photoNotFound": MessageLookupByLibrary.simpleMessage("Фото не найдено"),
    "photoReplaceHint": MessageLookupByLibrary.simpleMessage(
      "Загрузка новых фотографий полностью заменит старые. Оставьте пустым, чтобы сохранить текущие.",
    ),
    "photoUploadedSuccess": MessageLookupByLibrary.simpleMessage(
      "Фото успешно загружено!",
    ),
    "pickFromGallery": MessageLookupByLibrary.simpleMessage(
      "Выбрать из галереи",
    ),
    "planLabel": MessageLookupByLibrary.simpleMessage("План"),
    "pleaseLogin": MessageLookupByLibrary.simpleMessage(
      "Пожалуйста, авторизуйтесь",
    ),
    "policyTitle": MessageLookupByLibrary.simpleMessage("Политика"),
    "priceLabel": MessageLookupByLibrary.simpleMessage("Цена"),
    "privacyPolicyTitle": MessageLookupByLibrary.simpleMessage(
      "Политика конфиденциальности",
    ),
    "processingResults": MessageLookupByLibrary.simpleMessage(
      "Обработка результатов...",
    ),
    "productAddedToCareSuccess": MessageLookupByLibrary.simpleMessage(
      "Продукт успешно добавлен в уход",
    ),
    "productIdMissingError": MessageLookupByLibrary.simpleMessage(
      "Ошибка: ID товара не передан",
    ),
    "productNameField": MessageLookupByLibrary.simpleMessage(
      "Название средства *",
    ),
    "productReplaceDialogTitle": MessageLookupByLibrary.simpleMessage(
      "Замена средства",
    ),
    "productTypeConflictMessage": m9,
    "productTypeField": MessageLookupByLibrary.simpleMessage("Тип средства *"),
    "productVolumeMl": m10,
    "productsCount": m11,
    "productsInCareLabel": MessageLookupByLibrary.simpleMessage(
      "Средств в уходе",
    ),
    "productsLabel": MessageLookupByLibrary.simpleMessage("Продукты"),
    "productsNotFound": MessageLookupByLibrary.simpleMessage(
      "Товары не найдены",
    ),
    "purposeLabel": MessageLookupByLibrary.simpleMessage("Назначение"),
    "questionCategoryLabel": MessageLookupByLibrary.simpleMessage(
      "Категория вопроса",
    ),
    "questionSentMessage": MessageLookupByLibrary.simpleMessage(
      "Ваш вопрос отправлен! Мы ответим вам в ближайшее время.",
    ),
    "ratingHistory": MessageLookupByLibrary.simpleMessage("История оценок"),
    "ratingLabel": MessageLookupByLibrary.simpleMessage("Рейтинг"),
    "ratingsCount": m12,
    "recommendationsTitle": MessageLookupByLibrary.simpleMessage(
      "Рекомендации",
    ),
    "recommendedProducts": MessageLookupByLibrary.simpleMessage(
      "Рекомендуемые средства",
    ),
    "rememberPassword": MessageLookupByLibrary.simpleMessage(
      "Помните пароль? ",
    ),
    "replaceTooltip": MessageLookupByLibrary.simpleMessage("Заменить"),
    "requiredFieldError": MessageLookupByLibrary.simpleMessage(
      "Обязательное поле",
    ),
    "requiredStep": MessageLookupByLibrary.simpleMessage("Обязательный шаг"),
    "resendCode": MessageLookupByLibrary.simpleMessage(
      "Отправить код повторно",
    ),
    "resetButton": MessageLookupByLibrary.simpleMessage("Сбросить"),
    "resetCodeSentTo": m13,
    "retakePhotoButton": MessageLookupByLibrary.simpleMessage("Переснять"),
    "retryButton": MessageLookupByLibrary.simpleMessage("Повторить"),
    "reviewUpdatedSuccess": MessageLookupByLibrary.simpleMessage(
      "Отзыв успешно обновлен",
    ),
    "reviewsCount": m14,
    "reviewsTitle": MessageLookupByLibrary.simpleMessage("Рейтинг и отзывы"),
    "russianLanguage": MessageLookupByLibrary.simpleMessage("Русский язык"),
    "saveButton": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "saveChangesButton": MessageLookupByLibrary.simpleMessage(
      "Сохранить изменения",
    ),
    "savingLabel": MessageLookupByLibrary.simpleMessage("Сохранение..."),
    "scanButton": MessageLookupByLibrary.simpleMessage("Сканировать"),
    "scanChoiceQuestion": MessageLookupByLibrary.simpleMessage(
      "Что вы хотите сделать?",
    ),
    "scanChoiceTitle": MessageLookupByLibrary.simpleMessage("Ваши результаты"),
    "scanCompositionTooltip": MessageLookupByLibrary.simpleMessage(
      "Сканировать состав",
    ),
    "scanCountLabel": m15,
    "scansAndCareTitle": MessageLookupByLibrary.simpleMessage(
      "Сканы и выполнение ухода",
    ),
    "scansLabel": MessageLookupByLibrary.simpleMessage("Сканы"),
    "scoreLabel": MessageLookupByLibrary.simpleMessage("Оценка"),
    "scorePointLabel": MessageLookupByLibrary.simpleMessage("балл"),
    "searchError": m16,
    "searchLabel": MessageLookupByLibrary.simpleMessage("Поиск"),
    "selectCareButton": MessageLookupByLibrary.simpleMessage("Подобрать уход"),
    "selectCategoryError": MessageLookupByLibrary.simpleMessage(
      "Выберите категорию",
    ),
    "selectCategoryHint": MessageLookupByLibrary.simpleMessage(
      "Выберите категорию",
    ),
    "selectTypeError": MessageLookupByLibrary.simpleMessage("Выберите тип"),
    "sendCodeToEmailHint": MessageLookupByLibrary.simpleMessage(
      "Отправим код подтверждения вам на почту!",
    ),
    "sendQuestionButton": MessageLookupByLibrary.simpleMessage(
      "Отправить вопрос",
    ),
    "seriesLabel": MessageLookupByLibrary.simpleMessage("Серия"),
    "sexFieldLabel": MessageLookupByLibrary.simpleMessage("Пол"),
    "sexInfo": m17,
    "signInTitle": MessageLookupByLibrary.simpleMessage(
      "Войдите в\nваш аккаунт",
    ),
    "signUpTitle": MessageLookupByLibrary.simpleMessage(
      "Создайте\nваш аккаунт",
    ),
    "skinCareReminder": MessageLookupByLibrary.simpleMessage(
      "Не забывайте ухаживать за кожей!",
    ),
    "skinComboDesc": MessageLookupByLibrary.simpleMessage(
      "Самый распространенный тип. Сочетает участки жирной и нормальной/сухой кожи.",
    ),
    "skinComboShort": MessageLookupByLibrary.simpleMessage("Жирная Т-зона"),
    "skinComboSign1": MessageLookupByLibrary.simpleMessage(
      "Жирные следы на салфетке только в Т-зоне (лоб, нос, подбородок).",
    ),
    "skinComboSign2": MessageLookupByLibrary.simpleMessage(
      "Щеки остаются сухими или нормальными (салфетка чистая).",
    ),
    "skinComboSign3": MessageLookupByLibrary.simpleMessage(
      "Поры расширены только возле носа и на лбу.",
    ),
    "skinComboSign4": MessageLookupByLibrary.simpleMessage(
      "Летом кожа ближе к жирной, зимой — к сухой.",
    ),
    "skinComboTitle": MessageLookupByLibrary.simpleMessage("Комбинированная"),
    "skinConditionLabel": MessageLookupByLibrary.simpleMessage(
      "Состояние кожи",
    ),
    "skinConditionsSection": MessageLookupByLibrary.simpleMessage(
      "Состояния кожи",
    ),
    "skinConditionsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Особенности, которые могут быть у любого типа и могут меняться",
    ),
    "skinDehydratedDesc": MessageLookupByLibrary.simpleMessage(
      "Временное состояние нехватки влаги (воды). Может быть даже у жирной кожи.",
    ),
    "skinDehydratedShort": MessageLookupByLibrary.simpleMessage(
      "Нехватка влаги",
    ),
    "skinDehydratedSign1": MessageLookupByLibrary.simpleMessage(
      "Ощущение стянутости, даже если лицо блестит от жира.",
    ),
    "skinDehydratedSign2": MessageLookupByLibrary.simpleMessage(
      "Мелкие морщинки при активной мимике, которые исчезают после крема.",
    ),
    "skinDehydratedSign3": MessageLookupByLibrary.simpleMessage(
      "Тусклый, серый цвет лица.",
    ),
    "skinDehydratedSign4": MessageLookupByLibrary.simpleMessage(
      "Кожа на ощупь шершавая, тональный крем ложится пятнами.",
    ),
    "skinDehydratedTitle": MessageLookupByLibrary.simpleMessage("Обезвоженная"),
    "skinDetailsTitle": MessageLookupByLibrary.simpleMessage(
      "Дополнительная информация",
    ),
    "skinDryDesc": MessageLookupByLibrary.simpleMessage(
      "Коже не хватает липидов (жира). Она тонкая, матовая и нежная, но склонна к раннему старению.",
    ),
    "skinDryShort": MessageLookupByLibrary.simpleMessage("Тонкая и матовая"),
    "skinDrySign1": MessageLookupByLibrary.simpleMessage(
      "Салфетка абсолютно чистая, жира нет нигде.",
    ),
    "skinDrySign2": MessageLookupByLibrary.simpleMessage(
      "Поры практически невидны.",
    ),
    "skinDrySign3": MessageLookupByLibrary.simpleMessage(
      "После умывания ощущается сильная стянутость.",
    ),
    "skinDrySign4": MessageLookupByLibrary.simpleMessage(
      "Кожа матовая, тусклая, лишена естественного сияния.",
    ),
    "skinDrySign5": MessageLookupByLibrary.simpleMessage(
      "Часто бывают шелушения, особенно на носу и щеках.",
    ),
    "skinDryTitle": MessageLookupByLibrary.simpleMessage("Сухая"),
    "skinExcellentMessage": MessageLookupByLibrary.simpleMessage(
      "Ваша кожа в отличном состоянии! Регулярный уход поможет закрепить результат.",
    ),
    "skinGuideIntro": MessageLookupByLibrary.simpleMessage(
      "Правильное определение типа кожи — это 90% успеха в уходе. В нашей базе данных выделено 8 категорий: 4 основных типа и 4 состояния. Пройдите простой тест ниже, чтобы найти свой профиль.",
    ),
    "skinGuideTitle": MessageLookupByLibrary.simpleMessage("Гид по типам кожи"),
    "skinMatureDesc": MessageLookupByLibrary.simpleMessage(
      "Возрастные изменения, связанные со снижением выработки коллагена и эстрогена.",
    ),
    "skinMatureShort": MessageLookupByLibrary.simpleMessage("Потеря упругости"),
    "skinMatureSign1": MessageLookupByLibrary.simpleMessage(
      "Снижение упругости (тургора), поплывший овал лица.",
    ),
    "skinMatureSign2": MessageLookupByLibrary.simpleMessage(
      "Глубокие и мимические морщины.",
    ),
    "skinMatureSign3": MessageLookupByLibrary.simpleMessage(
      "Появление пигментных пятен.",
    ),
    "skinMatureSign4": MessageLookupByLibrary.simpleMessage(
      "Кожа становится более сухой и тонкой с возрастом.",
    ),
    "skinMatureTitle": MessageLookupByLibrary.simpleMessage("Зрелая"),
    "skinNeedsAttentionMessage": MessageLookupByLibrary.simpleMessage(
      "Ваша кожа требует внимания. Ознакомьтесь с рекомендациями ниже.",
    ),
    "skinNormalDesc": MessageLookupByLibrary.simpleMessage(
      "Редкий и сбалансированный тип. Кожа не слишком жирная и не слишком сухая.",
    ),
    "skinNormalShort": MessageLookupByLibrary.simpleMessage("Баланс и комфорт"),
    "skinNormalSign1": MessageLookupByLibrary.simpleMessage(
      "Салфетка чистая или имеет едва заметные следы жира.",
    ),
    "skinNormalSign2": MessageLookupByLibrary.simpleMessage(
      "Поры мелкие, едва заметные.",
    ),
    "skinNormalSign3": MessageLookupByLibrary.simpleMessage(
      "Нет чувства стянутости после умывания.",
    ),
    "skinNormalSign4": MessageLookupByLibrary.simpleMessage(
      "Жирный блеск появляется редко, обычно только в сильную жару.",
    ),
    "skinNormalSign5": MessageLookupByLibrary.simpleMessage(
      "Воспаления и прыщи бывают крайне редко.",
    ),
    "skinNormalTitle": MessageLookupByLibrary.simpleMessage("Нормальная"),
    "skinOilyDesc": MessageLookupByLibrary.simpleMessage(
      "Сальные железы работают слишком активно. Кожа плотная, но зато медленнее стареет.",
    ),
    "skinOilyShort": MessageLookupByLibrary.simpleMessage("Плотная с блеском"),
    "skinOilySign1": MessageLookupByLibrary.simpleMessage(
      "Салфетка пропиталась жиром во всех зонах (лоб, нос, подбородок, щеки).",
    ),
    "skinOilySign2": MessageLookupByLibrary.simpleMessage(
      "Поры расширенные и хорошо заметные (эффект апельсиновой корки).",
    ),
    "skinOilySign3": MessageLookupByLibrary.simpleMessage(
      "Лицо начинает блестеть уже через час после умывания.",
    ),
    "skinOilySign4": MessageLookupByLibrary.simpleMessage(
      "Макияж плывёт в течение дня.",
    ),
    "skinOilySign5": MessageLookupByLibrary.simpleMessage(
      "Склонность к черным точкам и частым воспалениям.",
    ),
    "skinOilyTitle": MessageLookupByLibrary.simpleMessage("Жирная"),
    "skinProblematicDesc": MessageLookupByLibrary.simpleMessage(
      "Кожа с хроническими воспалительными процессами (акне).",
    ),
    "skinProblematicShort": MessageLookupByLibrary.simpleMessage(
      "Акне и воспаления",
    ),
    "skinProblematicSign1": MessageLookupByLibrary.simpleMessage(
      "Регулярные высыпания (прыщи, угри, подкожники).",
    ),
    "skinProblematicSign2": MessageLookupByLibrary.simpleMessage(
      "Постакне (пятна и рубцы после прыщей).",
    ),
    "skinProblematicSign3": MessageLookupByLibrary.simpleMessage(
      "Неровный рельеф кожи.",
    ),
    "skinProblematicSign4": MessageLookupByLibrary.simpleMessage(
      "Часто сопровождается повышенной жирностью.",
    ),
    "skinProblematicTitle": MessageLookupByLibrary.simpleMessage("Проблемная"),
    "skinProgressBetter": m18,
    "skinProgressStats": MessageLookupByLibrary.simpleMessage(
      "Прогресс состояния кожи",
    ),
    "skinProgressTitle": MessageLookupByLibrary.simpleMessage("Прогресс кожи"),
    "skinProgressUnchanged": MessageLookupByLibrary.simpleMessage(
      "Состояние кожи не изменилось по сравнению с последним сканом",
    ),
    "skinProgressWorse": m19,
    "skinRatingQuestion": MessageLookupByLibrary.simpleMessage(
      "Как вы оцените состояние кожи сейчас?",
    ),
    "skinRatingSaved": MessageLookupByLibrary.simpleMessage(
      "Оценка успешно сохранена!",
    ),
    "skinSensitiveDesc": MessageLookupByLibrary.simpleMessage(
      "Реактивное состояние. Кожа бурно реагирует на внешние раздражители.",
    ),
    "skinSensitiveShort": MessageLookupByLibrary.simpleMessage(
      "Реактивная, краснеет",
    ),
    "skinSensitiveSign1": MessageLookupByLibrary.simpleMessage(
      "Покраснения от ветра, холода, солнца или новой косметики.",
    ),
    "skinSensitiveSign2": MessageLookupByLibrary.simpleMessage(
      "Ощущение жжения, зуда или покалывания после умывания.",
    ),
    "skinSensitiveSign3": MessageLookupByLibrary.simpleMessage(
      "Часто видна сосудистая сеточка (купероз).",
    ),
    "skinSensitiveSign4": MessageLookupByLibrary.simpleMessage(
      "Кожа тонкая, легко краснеет при прикосновении.",
    ),
    "skinSensitiveTitle": MessageLookupByLibrary.simpleMessage(
      "Чувствительная",
    ),
    "skinStatusLabel": MessageLookupByLibrary.simpleMessage("Состояние"),
    "skinTypeCombination": MessageLookupByLibrary.simpleMessage(
      "Комбинированная",
    ),
    "skinTypeDry": MessageLookupByLibrary.simpleMessage("Сухая"),
    "skinTypeLabel": MessageLookupByLibrary.simpleMessage("Тип кожи"),
    "skinTypeNormal": MessageLookupByLibrary.simpleMessage("Нормальная"),
    "skinTypeOily": MessageLookupByLibrary.simpleMessage("Жирная"),
    "skinTypeSensitive": MessageLookupByLibrary.simpleMessage("Чувствительная"),
    "skinWithoutMakeupHint": MessageLookupByLibrary.simpleMessage(
      "Убедитесь, что кожа без макияжа и ухода",
    ),
    "skipButton": MessageLookupByLibrary.simpleMessage("Пропустить"),
    "sortAscending": MessageLookupByLibrary.simpleMessage("По возрастанию"),
    "sortByPriceAsc": MessageLookupByLibrary.simpleMessage(
      "По возрастанию цены",
    ),
    "sortByPriceDesc": MessageLookupByLibrary.simpleMessage("По убыванию цены"),
    "sortDescending": MessageLookupByLibrary.simpleMessage("По убыванию"),
    "sortHighRating": MessageLookupByLibrary.simpleMessage("Высокий рейтинг"),
    "sortLowRating": MessageLookupByLibrary.simpleMessage("Низкий рейтинг"),
    "sortNewest": MessageLookupByLibrary.simpleMessage("Новые"),
    "sortNewestFirst": MessageLookupByLibrary.simpleMessage("Сначала новые"),
    "sortOldest": MessageLookupByLibrary.simpleMessage("Старые"),
    "startSeriesMessage": MessageLookupByLibrary.simpleMessage(
      "Начни серию сегодня!",
    ),
    "stepHeader": m20,
    "stepsProgress": m21,
    "strengthClearSkin": MessageLookupByLibrary.simpleMessage("Чистая кожа"),
    "strengthEvenTone": MessageLookupByLibrary.simpleMessage("Ровный тон"),
    "strengthHydratedSkin": MessageLookupByLibrary.simpleMessage(
      "Увлажнённая кожа",
    ),
    "strengthSmoothTexture": MessageLookupByLibrary.simpleMessage(
      "Гладкая текстура",
    ),
    "strengthYouthfulSkin": MessageLookupByLibrary.simpleMessage(
      "Молодая кожа",
    ),
    "strengthsLabel": MessageLookupByLibrary.simpleMessage("Сильные стороны"),
    "supportEmailSubject": MessageLookupByLibrary.simpleMessage(
      "Поддержка Kutu App",
    ),
    "supportSection": MessageLookupByLibrary.simpleMessage("Поддержка"),
    "takePhotoAction": MessageLookupByLibrary.simpleMessage("Сделать фото"),
    "takePhotoButton": MessageLookupByLibrary.simpleMessage("Сделать фото"),
    "thisMonthLabel": MessageLookupByLibrary.simpleMessage("В этом месяце"),
    "tipLabel": MessageLookupByLibrary.simpleMessage("Совет"),
    "tipsLabel": MessageLookupByLibrary.simpleMessage("Советы"),
    "tissueTestStep1": MessageLookupByLibrary.simpleMessage(
      "Умойтесь мягким средством. Не используйте скрабы.",
    ),
    "tissueTestStep2": MessageLookupByLibrary.simpleMessage(
      "Не наносите крем или тоник. Оставьте кожу голой на 2 часа.",
    ),
    "tissueTestStep3": MessageLookupByLibrary.simpleMessage(
      "Приложите тонкую бумажную салфетку к лицу. Прижмите в области лба, носа, подбородка и щек.",
    ),
    "tissueTestStep4": MessageLookupByLibrary.simpleMessage(
      "Оцените результат по описаниям ниже.",
    ),
    "tissueTestTitle": MessageLookupByLibrary.simpleMessage(
      "Тест с салфеткой (2 часа)",
    ),
    "todayTemperature": m22,
    "topProductsSection": MessageLookupByLibrary.simpleMessage(
      "Многим помогло",
    ),
    "totalScansLabel": MessageLookupByLibrary.simpleMessage("Всего сканов"),
    "updateErrorDefault": MessageLookupByLibrary.simpleMessage(
      "Ошибка обновления",
    ),
    "uploadError": MessageLookupByLibrary.simpleMessage("Ошибка загрузки"),
    "verificationCodeSentHint": m23,
    "verifyHint": m24,
    "verifyNewEmailTitle": MessageLookupByLibrary.simpleMessage(
      "Подтверждение\nновой почты",
    ),
    "verifyTitle": MessageLookupByLibrary.simpleMessage("Код\nподтверждения"),
    "viewButton": MessageLookupByLibrary.simpleMessage("Смотреть"),
    "weeklyScanButton": MessageLookupByLibrary.simpleMessage(
      "Сохранить как еженедельный скан",
    ),
    "weeklyScanDoneSubtitle": MessageLookupByLibrary.simpleMessage(
      "Отличная работа! Ваш прогресс сохранён и поможет отслеживать состояние кожи.",
    ),
    "weeklyScanDoneTitle": MessageLookupByLibrary.simpleMessage(
      "Еженедельный скан выполнен!",
    ),
    "whereToBuyLabel": MessageLookupByLibrary.simpleMessage("Где купить?"),
    "whyImportantTitle": MessageLookupByLibrary.simpleMessage(
      "Почему это важно?",
    ),
    "youMightLike": MessageLookupByLibrary.simpleMessage(
      "Вам может понравиться",
    ),
    "yourBestProducts": MessageLookupByLibrary.simpleMessage(
      "Ваши лучшие средства",
    ),
    "yourCareLabel": MessageLookupByLibrary.simpleMessage("Ваш уход"),
    "yourChoiceLabel": MessageLookupByLibrary.simpleMessage("Ваш выбор:"),
    "yourSkinTypeTitle": MessageLookupByLibrary.simpleMessage("Ваш тип кожи"),
  };
}
