// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(age) => "Age: ${age}";

  static String m1(days) => "Best result: ${days} days";

  static String m2(completed, total) => "${completed}/${total} done";

  static String m3(count) => "${count} days in a row!";

  static String m4(error) => "File preparation error: ${error}";

  static String m5(email) =>
      "Thank you for your message! We will send the answer to ${email}.";

  static String m6(message) => "Loading error: ${message}";

  static String m7(name) => "Name: ${name}";

  static String m8(count) => "${count} photos";

  static String m9(type) =>
      "Your care already has a «${type}» type product. Make a replacement.";

  static String m10(brand, volume) => "${brand} • ${volume} ml";

  static String m11(count) => "Products: ${count}";

  static String m12(count) => "${count} ratings";

  static String m13(email) => "We sent a code to ${email}";

  static String m14(count) =>
      "${Intl.plural(count, zero: 'No reviews', one: '1 review', other: '${count} reviews')}";

  static String m15(count) => "${count} scans";

  static String m16(error) => "Error: ${error}";

  static String m17(sex) => "Gender: ${sex}";

  static String m18(diff) => "Skin condition improved by ${diff}% vs last scan";

  static String m19(diff) => "Skin condition worsened by ${diff}% vs last scan";

  static String m20(stepNumber, categoryName) =>
      "Step ${stepNumber}: ${categoryName}";

  static String m21(completed, total) => "${completed}/${total} steps";

  static String m22(temp) => "Today: ${temp}°C";

  static String m23(email) => "Verification code sent to ${email}";

  static String m24(email) => "Verification code was sent to ${email}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accountDataUpdated": MessageLookupByLibrary.simpleMessage(
      "Data updated successfully",
    ),
    "accountDeleted": MessageLookupByLibrary.simpleMessage("Account deleted"),
    "accountDeletedDefault": MessageLookupByLibrary.simpleMessage(
      "Account deleted",
    ),
    "accountEmailUpdatedCheck": MessageLookupByLibrary.simpleMessage(
      "Email updated. Please verify it.",
    ),
    "accountPasswordChanged": MessageLookupByLibrary.simpleMessage(
      "Password changed successfully",
    ),
    "accountPhotoUpdated": MessageLookupByLibrary.simpleMessage(
      "Photo saved successfully",
    ),
    "accountTitle": MessageLookupByLibrary.simpleMessage("Account"),
    "activityByMonthTitle": MessageLookupByLibrary.simpleMessage(
      "Activity by month",
    ),
    "addOwnProductTitle": MessageLookupByLibrary.simpleMessage(
      "Add your product",
    ),
    "addProductButton": MessageLookupByLibrary.simpleMessage("Add product"),
    "addReviewTitle": MessageLookupByLibrary.simpleMessage("Write a review"),
    "addToCareButton": MessageLookupByLibrary.simpleMessage("Add to care"),
    "additionalCareLabel": MessageLookupByLibrary.simpleMessage("Additional"),
    "addressLabel": MessageLookupByLibrary.simpleMessage("Address"),
    "ageFieldLabel": MessageLookupByLibrary.simpleMessage("Age"),
    "ageInfo": m0,
    "ageLabel": MessageLookupByLibrary.simpleMessage("Age"),
    "allFilter": MessageLookupByLibrary.simpleMessage("All"),
    "allReviewsTitle": MessageLookupByLibrary.simpleMessage("All reviews"),
    "allergiesHint": MessageLookupByLibrary.simpleMessage(
      "Specify your allergies (if any)",
    ),
    "allergiesLabel": MessageLookupByLibrary.simpleMessage("Allergies"),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "Already have an account? ",
    ),
    "analysisResultsTitle": MessageLookupByLibrary.simpleMessage(
      "Analysis results",
    ),
    "analysisSkinTitle": MessageLookupByLibrary.simpleMessage("Skin\nanalysis"),
    "anonymousUser": MessageLookupByLibrary.simpleMessage("Anonymous"),
    "anyOption": MessageLookupByLibrary.simpleMessage("Any"),
    "applicationLabel": MessageLookupByLibrary.simpleMessage("Application"),
    "applyButton": MessageLookupByLibrary.simpleMessage("Apply"),
    "askQuestionButton": MessageLookupByLibrary.simpleMessage(
      "Ask your question",
    ),
    "baseTypesSubtitle": MessageLookupByLibrary.simpleMessage(
      "Determined by genetics and doesn\'t change (except with age)",
    ),
    "baseTypesTitle": MessageLookupByLibrary.simpleMessage("Base skin types"),
    "bestResultDays": m1,
    "bestSeriesLabel": MessageLookupByLibrary.simpleMessage("Best series"),
    "brandLabel": MessageLookupByLibrary.simpleMessage("Brand"),
    "brandOptionalField": MessageLookupByLibrary.simpleMessage(
      "Brand (optional)",
    ),
    "btnAddMorePhotos": MessageLookupByLibrary.simpleMessage("Add more photos"),
    "btnAddPhoto": MessageLookupByLibrary.simpleMessage("Add photo"),
    "btnAddReview": MessageLookupByLibrary.simpleMessage("Add review"),
    "btnAllReviews": MessageLookupByLibrary.simpleMessage("All reviews"),
    "btnPublish": MessageLookupByLibrary.simpleMessage("Publish"),
    "btnPublishing": MessageLookupByLibrary.simpleMessage("Publishing..."),
    "btnSignIn": MessageLookupByLibrary.simpleMessage("Sign In"),
    "btnStart": MessageLookupByLibrary.simpleMessage("Get Started"),
    "btnVerify": MessageLookupByLibrary.simpleMessage("Confirm"),
    "cancelButton": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cannotDetermineButton": MessageLookupByLibrary.simpleMessage(
      "Cannot determine",
    ),
    "careByTypes": MessageLookupByLibrary.simpleMessage("Your care by types"),
    "careCategories": MessageLookupByLibrary.simpleMessage(
      "Product categories",
    ),
    "careCompositionTitle": MessageLookupByLibrary.simpleMessage(
      "Care composition",
    ),
    "careExecutionTitle": MessageLookupByLibrary.simpleMessage(
      "Care execution",
    ),
    "careHistory": MessageLookupByLibrary.simpleMessage("The care used"),
    "careItemAdded": MessageLookupByLibrary.simpleMessage(
      "Product added to care",
    ),
    "careItemRemoved": MessageLookupByLibrary.simpleMessage(
      "Product removed from care",
    ),
    "carePercentLabel": MessageLookupByLibrary.simpleMessage("Steps %"),
    "carePlanEmpty": MessageLookupByLibrary.simpleMessage(
      "Your care plan is empty",
    ),
    "categoryAdditionalCare": MessageLookupByLibrary.simpleMessage(
      "Additional care",
    ),
    "categoryCleansing": MessageLookupByLibrary.simpleMessage("Cleansing"),
    "categoryEyeCare": MessageLookupByLibrary.simpleMessage("Eye area care"),
    "categoryField": MessageLookupByLibrary.simpleMessage("Category *"),
    "categoryMoisturizing": MessageLookupByLibrary.simpleMessage(
      "Moisturizing",
    ),
    "categoryNourishing": MessageLookupByLibrary.simpleMessage("Nourishing"),
    "categorySunProtection": MessageLookupByLibrary.simpleMessage(
      "Sun protection (SPF)",
    ),
    "categoryToning": MessageLookupByLibrary.simpleMessage("Toning"),
    "changeEmailErrorDefault": MessageLookupByLibrary.simpleMessage(
      "Failed to change email",
    ),
    "changeEmailInfoText": MessageLookupByLibrary.simpleMessage(
      "We will send a verification code to change to the new email!",
    ),
    "changeEmailTitle": MessageLookupByLibrary.simpleMessage("Change email"),
    "changePasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Change password",
    ),
    "chooseDateTitle": MessageLookupByLibrary.simpleMessage(
      "Enter your date of birth",
    ),
    "chooseSexTitle": MessageLookupByLibrary.simpleMessage(
      "Select your gender",
    ),
    "codeMustBe6Digits": MessageLookupByLibrary.simpleMessage(
      "Code must be 6 digits",
    ),
    "codeMustBeNumbers": MessageLookupByLibrary.simpleMessage(
      "Code must contain only digits",
    ),
    "codeResentMessage": MessageLookupByLibrary.simpleMessage(
      "Code sent to email",
    ),
    "codeResentToEmail": MessageLookupByLibrary.simpleMessage(
      "Code resent to email",
    ),
    "commentHint": MessageLookupByLibrary.simpleMessage(
      "Additional information about your skin",
    ),
    "commentLabel": MessageLookupByLibrary.simpleMessage("Comment"),
    "completedSteps": m2,
    "compositionInciField": MessageLookupByLibrary.simpleMessage(
      "Composition (INCI)",
    ),
    "compositionLabel": MessageLookupByLibrary.simpleMessage("Composition"),
    "compositionRecognizedSuccess": MessageLookupByLibrary.simpleMessage(
      "Composition recognized successfully!",
    ),
    "concernZonesLabel": MessageLookupByLibrary.simpleMessage("Concern zones"),
    "concernsLabel": MessageLookupByLibrary.simpleMessage("Areas of concern"),
    "confirmButton": MessageLookupByLibrary.simpleMessage("Confirm"),
    "confirmPasswordLabel": MessageLookupByLibrary.simpleMessage(
      "Repeat new password",
    ),
    "conflictDialogTitle": MessageLookupByLibrary.simpleMessage(
      "Active ingredient conflict",
    ),
    "contactUsTitle": MessageLookupByLibrary.simpleMessage("Contact us"),
    "continueButton": MessageLookupByLibrary.simpleMessage("Continue"),
    "countryLabel": MessageLookupByLibrary.simpleMessage("Country"),
    "cropImageTitle": MessageLookupByLibrary.simpleMessage("Crop photo"),
    "cropOcrTitle": MessageLookupByLibrary.simpleMessage("Select ingredients"),
    "currentPasswordLabel": MessageLookupByLibrary.simpleMessage(
      "Current password",
    ),
    "dateOfBirthLabel": MessageLookupByLibrary.simpleMessage("Date of birth"),
    "daysInRow": m3,
    "daysLabel": MessageLookupByLibrary.simpleMessage("days"),
    "daysSeriesLabel": MessageLookupByLibrary.simpleMessage("Days series"),
    "deleteAccountButton": MessageLookupByLibrary.simpleMessage(
      "Delete account",
    ),
    "deleteAccountConfirmation": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to\ndelete your account?",
    ),
    "deleteButton": MessageLookupByLibrary.simpleMessage("Delete"),
    "deleteConflictingAndAdd": MessageLookupByLibrary.simpleMessage(
      "Remove conflicts and add",
    ),
    "deleteReviewConfirmation": MessageLookupByLibrary.simpleMessage(
      "This action cannot be undone.",
    ),
    "deleteReviewTitle": MessageLookupByLibrary.simpleMessage(
      "Delete this review?",
    ),
    "descriptionLabel": MessageLookupByLibrary.simpleMessage("Description"),
    "editButton": MessageLookupByLibrary.simpleMessage("Edit"),
    "editPhotoWarning": MessageLookupByLibrary.simpleMessage(
      "Uploading new photos will replace all existing ones. Leave empty to keep current.",
    ),
    "editReviewTitle": MessageLookupByLibrary.simpleMessage("Edit review"),
    "emailFieldLabel": MessageLookupByLibrary.simpleMessage("Email"),
    "emailNoAppError": MessageLookupByLibrary.simpleMessage(
      "No email app found on this device",
    ),
    "emailOpenError": MessageLookupByLibrary.simpleMessage(
      "An error occurred while opening email",
    ),
    "emailSection": MessageLookupByLibrary.simpleMessage("Email"),
    "emailVerifiedSuccess": MessageLookupByLibrary.simpleMessage(
      "Email verified successfully",
    ),
    "enterCodeError": MessageLookupByLibrary.simpleMessage("Enter code"),
    "enterCodeTitle": MessageLookupByLibrary.simpleMessage("Enter\ncode"),
    "enterCurrentPasswordError": MessageLookupByLibrary.simpleMessage(
      "Enter current password",
    ),
    "enterMessageError": MessageLookupByLibrary.simpleMessage(
      "Enter a message",
    ),
    "enterMessageHint": MessageLookupByLibrary.simpleMessage("Enter message"),
    "enterNewPasswordError": MessageLookupByLibrary.simpleMessage(
      "Enter new password",
    ),
    "enterNewPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Enter\nnew password",
    ),
    "errIncorrectEmailOrPassword": MessageLookupByLibrary.simpleMessage(
      "Incorrect email or password",
    ),
    "errInternalServer": MessageLookupByLibrary.simpleMessage(
      "Internal server error",
    ),
    "errInvalidVerificationCode": MessageLookupByLibrary.simpleMessage(
      "Invalid verification code",
    ),
    "errLoadReviews": MessageLookupByLibrary.simpleMessage(
      "Failed to load reviews",
    ),
    "errPostReview": MessageLookupByLibrary.simpleMessage(
      "Failed to post review",
    ),
    "errResourceNotFound": MessageLookupByLibrary.simpleMessage(
      "Resource not found",
    ),
    "errUnknown": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Check connection.",
    ),
    "errUserAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "User with this email already exists",
    ),
    "errUserNotFound": MessageLookupByLibrary.simpleMessage("User not found"),
    "errorEmptyConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "Confirm your password",
    ),
    "errorEmptyEmail": MessageLookupByLibrary.simpleMessage("Enter email"),
    "errorEmptyName": MessageLookupByLibrary.simpleMessage("Enter your name"),
    "errorEmptyPassword": MessageLookupByLibrary.simpleMessage(
      "Enter password",
    ),
    "errorInvalidEmail": MessageLookupByLibrary.simpleMessage(
      "Invalid email format",
    ),
    "errorLabel": MessageLookupByLibrary.simpleMessage("Error"),
    "errorNoDigit": MessageLookupByLibrary.simpleMessage(
      "Must contain at least one digit",
    ),
    "errorNoSpecialChar": MessageLookupByLibrary.simpleMessage(
      "Must contain at least one special char (!@#...)",
    ),
    "errorNoUppercase": MessageLookupByLibrary.simpleMessage(
      "Must contain at least one uppercase letter",
    ),
    "errorPasswordMismatch": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "errorShortPassword": MessageLookupByLibrary.simpleMessage(
      "Minimum 6 characters",
    ),
    "eveningCareLabel": MessageLookupByLibrary.simpleMessage("Evening care"),
    "executionFor30Days": MessageLookupByLibrary.simpleMessage(
      "Execution for 30 days",
    ),
    "failedToOpenLink": MessageLookupByLibrary.simpleMessage(
      "Failed to open link",
    ),
    "faqA1": MessageLookupByLibrary.simpleMessage(
      "We go beyond simply matching products to a \'skin type.\' Our algorithm analyzes three layers of data: global dermatological standards, your personal skin dynamics, and specific product formulations. If the AI detects redness or inflammation, it doesn\'t just suggest a generic \'acne cream\'; it scans our database for products with clinically proven concentrations of niacinamide, centella, or salicylic acid. We rely on ingredient chemistry rather than brand marketing promises.",
    ),
    "faqA2": MessageLookupByLibrary.simpleMessage(
      "Yes, this is one of our core features. For women: We understand that skin becomes more prone to oiliness and breakouts during certain phases of the cycle. During these periods, the system automatically increases the \'weight\' of soothing and sebum-regulating ingredients in your recommendations. For men: We take into account that male skin is typically thicker and frequently irritated by shaving. Therefore, the focus shifts toward restoring the protective barrier and deep hydration (panthenol, aloe).",
    ),
    "faqA3": MessageLookupByLibrary.simpleMessage(
      "Our goal is \'skinimalism.\' We teach you how active ingredients work. Instead of five products with similar effects, the app helps you build a \'basic wardrobe\' of 3–4 products that truly address your skin\'s needs. We analyze formulations for duplicating or conflicting components, ensuring you invest in results rather than marketing hype.",
    ),
    "faqA4": MessageLookupByLibrary.simpleMessage(
      "Your skin is a living organ that changes based on weather, stress, and diet. Daily logging allows the algorithm to build your skin\'s \'personal curve.\' After 2–3 weeks of tracking, the app can show you: \'Look, this routine has improved your skin by 20%,\' or conversely, warn you that a current product is causing irritation and suggest a replacement.",
    ),
    "faqA5": MessageLookupByLibrary.simpleMessage(
      "Not at all. We handle the complex decoding of INCI lists for you. In the app, you will find educational articles explaining in simple terms why you shouldn\'t fear sulfates in wash-off products, how retinol works, and why SPF is necessary even on cloudy days. We provide you with the knowledge to confidently read the labels of any brand in a store.",
    ),
    "faqA6": MessageLookupByLibrary.simpleMessage(
      "Our app is a high-tech skincare assistant and educational platform, not a medical replacement. We help manage everyday skin conditions, such as mild acne, dryness, or age-related changes. However, if the algorithm detects signs of serious skin conditions, we will be the first to recommend seeing a professional. Our mission is prevention and expert-level daily care.",
    ),
    "faqCategoryValidator": MessageLookupByLibrary.simpleMessage(
      "Select a category",
    ),
    "faqCompositionError": MessageLookupByLibrary.simpleMessage(
      "Error in the application data",
    ),
    "faqImprovementSuggestion": MessageLookupByLibrary.simpleMessage(
      "Improvement suggestion",
    ),
    "faqOther": MessageLookupByLibrary.simpleMessage("Other"),
    "faqQ1": MessageLookupByLibrary.simpleMessage(
      "How does the app determine exactly what my skin needs, and why should I trust these recommendations?",
    ),
    "faqQ2": MessageLookupByLibrary.simpleMessage(
      "Does the app account for the female cycle or the specific needs of male skin?",
    ),
    "faqQ3": MessageLookupByLibrary.simpleMessage(
      "How will this app help me stop buying unnecessary skincare products?",
    ),
    "faqQ4": MessageLookupByLibrary.simpleMessage(
      "Why should I log my routine in the tracker every day?",
    ),
    "faqQ5": MessageLookupByLibrary.simpleMessage(
      "Do I need to be a chemistry expert to understand ingredients through the app?",
    ),
    "faqQ6": MessageLookupByLibrary.simpleMessage(
      "Can the app replace a visit to a dermatologist?",
    ),
    "faqTechProblem": MessageLookupByLibrary.simpleMessage("Technical problem"),
    "faqTitle": MessageLookupByLibrary.simpleMessage("FAQ"),
    "favoritesTitle": MessageLookupByLibrary.simpleMessage("Favorites"),
    "filePreparationError": m4,
    "fillRequiredFields": MessageLookupByLibrary.simpleMessage(
      "Fill in all required fields",
    ),
    "filterAny": MessageLookupByLibrary.simpleMessage("Any"),
    "filterUnder20": MessageLookupByLibrary.simpleMessage("Under 20"),
    "filtersTitle": MessageLookupByLibrary.simpleMessage("Filters"),
    "findAnotherProduct": MessageLookupByLibrary.simpleMessage(
      "Find another product",
    ),
    "finishButton": MessageLookupByLibrary.simpleMessage("Finish"),
    "forYouSection": MessageLookupByLibrary.simpleMessage("For you"),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot password?"),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Forgot\npassword?",
    ),
    "forwardButton": MessageLookupByLibrary.simpleMessage("Next"),
    "genderFemale": MessageLookupByLibrary.simpleMessage("Female"),
    "genderMale": MessageLookupByLibrary.simpleMessage("Male"),
    "genderNotSpecify": MessageLookupByLibrary.simpleMessage(
      "Prefer not to say",
    ),
    "genderOther": MessageLookupByLibrary.simpleMessage("Other"),
    "getCareButton": MessageLookupByLibrary.simpleMessage("Get care"),
    "getPlanButton": MessageLookupByLibrary.simpleMessage("Get plan"),
    "goToCareButton": MessageLookupByLibrary.simpleMessage("Go to care"),
    "goToHome": MessageLookupByLibrary.simpleMessage("Go to home"),
    "goToProductButton": MessageLookupByLibrary.simpleMessage("Go to product"),
    "goToScanSection": MessageLookupByLibrary.simpleMessage(
      "Go to the scanning section to find suitable cosmetics.",
    ),
    "greetingAfternoon": MessageLookupByLibrary.simpleMessage("Good afternoon"),
    "greetingEvening": MessageLookupByLibrary.simpleMessage("Good evening"),
    "greetingMorning": MessageLookupByLibrary.simpleMessage("Good morning"),
    "greetingNight": MessageLookupByLibrary.simpleMessage("Good night"),
    "helpSendError": MessageLookupByLibrary.simpleMessage(
      "Failed to send message. Please try again.",
    ),
    "helpThankYouBody": m5,
    "helpThankYouTitle": MessageLookupByLibrary.simpleMessage("Message sent!"),
    "helpTitle": MessageLookupByLibrary.simpleMessage("Help"),
    "hintReviewText": MessageLookupByLibrary.simpleMessage(
      "Share your impressions...",
    ),
    "historyEmpty": MessageLookupByLibrary.simpleMessage("History is empty"),
    "historyScanningTitle": MessageLookupByLibrary.simpleMessage(
      "Scan history",
    ),
    "howToDetermineTitle": MessageLookupByLibrary.simpleMessage(
      "How to determine your type?",
    ),
    "howToKnowLabel": MessageLookupByLibrary.simpleMessage("How to tell?"),
    "instructionAdditionalHeader1": MessageLookupByLibrary.simpleMessage(
      "Additional care",
    ),
    "instructionAdditionalHeader2": MessageLookupByLibrary.simpleMessage(
      "Main types of additional care:",
    ),
    "instructionAdditionalHeader3": MessageLookupByLibrary.simpleMessage(
      "When to use additional care?",
    ),
    "instructionAdditionalHeader4": MessageLookupByLibrary.simpleMessage(
      "How to use?",
    ),
    "instructionAdditionalText1": MessageLookupByLibrary.simpleMessage(
      "Additional care products effectively complement your basic skincare routine. They target specific skin problems: nourish, restore, soothe, and protect. Your skin will receive maximum care thanks to carefully selected formulas that support its health and beauty at every stage.",
    ),
    "instructionAdditionalText2": MessageLookupByLibrary.simpleMessage(
      "1. Cleansing: Enzyme powders, scrubs, and acid peels (1–2 times per week) remove dead skin cells, improving complexion.\n2. Moisturizing and nourishing: Sheet, cream, or gel masks intensively nourish the skin.\n3. Intensive treatment: Serums with high concentrations of active ingredients (vitamin C, retinol, hyaluronic acid) address specific tasks — fighting pigmentation, wrinkles, or dryness.",
    ),
    "instructionAdditionalText3": MessageLookupByLibrary.simpleMessage(
      "- As \'emergency help\' for dehydration, dullness, or skin irritation.\n- In winter — for protection from wind and frost, in summer — for UV protection.\n- To improve the effectiveness of your basic skincare routine.",
    ),
    "instructionAdditionalText4": MessageLookupByLibrary.simpleMessage(
      "Instructions for using additional care products are described on each product\'s packaging. Usually they are applied after cleansing and toning, but before moisturizing. For example, serums with active ingredients are applied to clean skin before cream, and masks — 1–2 times a week instead of moisturizer. It is important not to mix too many active ingredients at once to avoid irritation.",
    ),
    "instructionAdditionalTitle": MessageLookupByLibrary.simpleMessage(
      "Additional Care",
    ),
    "instructionCleansingHeader1": MessageLookupByLibrary.simpleMessage(
      "Why does it matter?",
    ),
    "instructionCleansingHeader2": MessageLookupByLibrary.simpleMessage(
      "Face washing: the basics",
    ),
    "instructionCleansingText1": MessageLookupByLibrary.simpleMessage(
      "The way you wash your face can significantly affect your appearance. Follow these dermatologist tips to keep facial skin healthy.",
    ),
    "instructionCleansingText2": MessageLookupByLibrary.simpleMessage(
      "Wet your face with lukewarm water and apply a cleanser using your fingertips. Using a washcloth, mesh sponge, or anything other than your fingertips may irritate skin. Resist the urge to scrub because scrubbing irritates skin. Rinse with lukewarm water and pat dry with a soft towel.",
    ),
    "instructionCleansingText3": MessageLookupByLibrary.simpleMessage(
      "Wash your face once in the morning and once in the evening, as well as after heavy sweating. Sweat, especially when wearing a hat or helmet, irritates skin. Wash as soon as possible after sweating.",
    ),
    "instructionCleansingTip1": MessageLookupByLibrary.simpleMessage(
      "Limit washing to twice a day and only after sweating.",
    ),
    "instructionCleansingTitle": MessageLookupByLibrary.simpleMessage(
      "The Art of Cleansing",
    ),
    "instructionCreamHeader1": MessageLookupByLibrary.simpleMessage(
      "Basic principles",
    ),
    "instructionCreamHeader2": MessageLookupByLibrary.simpleMessage(
      "Common mistakes",
    ),
    "instructionCreamHeader3": MessageLookupByLibrary.simpleMessage(
      "Applying cream along massage lines",
    ),
    "instructionCreamText1": MessageLookupByLibrary.simpleMessage(
      "Any skincare procedure should start with a \'clean slate.\' Always wash your face with warm water and a product suited to your skin type before applying cream. Right after that, you can additionally rinse with cold water and gently pat dry with a soft towel.",
    ),
    "instructionCreamText2": MessageLookupByLibrary.simpleMessage(
      "One of the main mistakes when applying face cream is the quantity. Light moisturizing creams with low oil content absorb faster and therefore require more product. Rich nourishing creams, in turn, can cover most of the face with the smallest amount.",
    ),
    "instructionCreamText3": MessageLookupByLibrary.simpleMessage(
      "Instead of dipping your fingers into the cream and rubbing it all over your face, get into the habit of applying all skincare products gradually:\n1. Squeeze a pea-sized amount from a tube onto the back of your hand; from a jar — scoop the same amount with a clean spatula.\n2. Distribute a small amount of cream from your palm to one part of your face. Apply in small dots, then massage the skin in light circular upward motions. Never pull the skin downward and remember to stay about 1.5 cm away from the eyes (use a separate eye cream for that area, as most face creams are not suitable for the sensitive skin around the eyes).\n3. Only after covering one area move on to the next. This allows you to correctly assess how much cream still needs to be applied.\n4. Don\'t forget to apply face cream to the neck as well. Many people tend to forget about it, but neck skin is very thin and prone to premature aging.\n5. At the end of the procedure, carefully inspect your face and remove any excess cream with a cotton pad or soft tissue.",
    ),
    "instructionCreamText4": MessageLookupByLibrary.simpleMessage(
      "There are many different techniques and ways to massage the face with cream. The main rules:\n1. It\'s best to massage the face with the ring finger.\n2. Cheeks and forehead should be massaged in circular motions from the center of the face upward and outward.\n3. Nose, chin, and neck are massaged with straight motions. Glide fingers up and down along the wings of the nose, then move horizontally: along the upper lip and along the lower lip across the chin. Finally, gently stroke the neck from bottom to top.",
    ),
    "instructionCreamText5": MessageLookupByLibrary.simpleMessage(
      "In general, applying cream along massage lines can be done in both circular and straight motions. The key is direction — upward. Most specialists agree that light, non-dragging circular fingertip motions are the right way to achieve softness and elasticity. However, if you cannot move in circles without stretching the thin facial skin, it is better to use smooth gliding motions.",
    ),
    "instructionCreamText6": MessageLookupByLibrary.simpleMessage(
      "Once you have applied the moisturizing day cream, wait 2–3 minutes for your skin to absorb all its benefits. Only then can you proceed with applying other cosmetic products.",
    ),
    "instructionCreamTitle": MessageLookupByLibrary.simpleMessage(
      "Cream Application Rules",
    ),
    "instructionEyeHeader1": MessageLookupByLibrary.simpleMessage(
      "The main rule",
    ),
    "instructionEyeHeader2": MessageLookupByLibrary.simpleMessage(
      "How to apply eye cream",
    ),
    "instructionEyeText1": MessageLookupByLibrary.simpleMessage(
      "Eye cream is applied first, before all other face creams. This is because the skin in this area is very thin and delicate and requires special care. Applying eye cream before other products allows it to absorb better and provide maximum effectiveness.",
    ),
    "instructionEyeText2": MessageLookupByLibrary.simpleMessage(
      "Scoop a tiny amount of product with a clean spatula or cotton swab, apply to the ring finger, and carefully dab around the eyelids, avoiding any pulling of the skin. The ring finger is the weakest finger, making it ideal for caring for the delicate skin around the eyes.",
    ),
    "instructionEyeTitle": MessageLookupByLibrary.simpleMessage(
      "Eye Area Care",
    ),
    "instructionNotFound": MessageLookupByLibrary.simpleMessage(
      "Instruction not found",
    ),
    "instructionSunHeader1": MessageLookupByLibrary.simpleMessage(
      "When do you need sunscreen?",
    ),
    "instructionSunHeader2": MessageLookupByLibrary.simpleMessage(
      "How do SPF creams work?",
    ),
    "instructionSunHeader3": MessageLookupByLibrary.simpleMessage(
      "Application rules",
    ),
    "instructionSunText1": MessageLookupByLibrary.simpleMessage(
      "Regular use of sunscreens has its benefits:\n1. Slowing down aging processes;\n2. Fighting free radicals;\n3. Maintaining skin elasticity and firmness;\n4. Preventing the appearance of pigmentation and uneven tone.",
    ),
    "instructionSunText2": MessageLookupByLibrary.simpleMessage(
      "Sunscreens should be applied not only at the beach or poolside. UV rays are no less dangerous in urban environments (both sunny and overcast days), indoors, and in transportation. Part of the rays easily penetrates clouds, window panes, or car glass, negatively affecting skin condition. To protect skin from photoaging, it is important to know how to properly use SPF cream.",
    ),
    "instructionSunText3": MessageLookupByLibrary.simpleMessage(
      "SPF (Sun Protection Factor) is the degree of skin protection from sunlight. This indicator causes much debate and confusion in beauty recommendations. The numeric index next to the SPF label shows how many UV rays your cream can neutralize.\n\nSimply put: 100% is all the sunlight hitting your skin. If you apply SPF 30, only 3.3% of solar radiation reaches the skin, while 96.7% is blocked.\n\nHow often should you reapply sunscreen? The SPF value is not related to how long you can stay in the sun without burning. For all sunscreens, the general rule is: reapply every 2–3 hours and immediately after contact with water or after toweling.",
    ),
    "instructionSunText4": MessageLookupByLibrary.simpleMessage(
      "Another difference in how SPF creams work is the type of filters used:\n1. Chemical — absorb solar radiation, binding its energy in chemical bonds.\n2. Physical (mineral) — create an invisible barrier layer on the face that reflects UV rays.\n3. Encapsulated — with special microcapsules that provide prolonged sun protection.",
    ),
    "instructionSunText5": MessageLookupByLibrary.simpleMessage(
      "It\'s no secret that some skin areas are especially vulnerable to sunlight. These include moles, skin areas with pigmentation and post-acne, and areas that tan first (nose, ears, hair partings). Pay special attention to these when applying sunscreen to avoid negative consequences.",
    ),
    "instructionSunTip1": MessageLookupByLibrary.simpleMessage(
      "Pay special attention to \'problem\' zones",
    ),
    "instructionSunTitle": MessageLookupByLibrary.simpleMessage(
      "Sun Protection",
    ),
    "instructionToningHeader1": MessageLookupByLibrary.simpleMessage(
      "Why use toner?",
    ),
    "instructionToningHeader2": MessageLookupByLibrary.simpleMessage(
      "Using toner: method №1",
    ),
    "instructionToningHeader3": MessageLookupByLibrary.simpleMessage(
      "Method №2",
    ),
    "instructionToningHeader4": MessageLookupByLibrary.simpleMessage(
      "Best summer use: method №3",
    ),
    "instructionToningHeader5": MessageLookupByLibrary.simpleMessage(
      "Method №4",
    ),
    "instructionToningHeader6": MessageLookupByLibrary.simpleMessage(
      "Method №5",
    ),
    "instructionToningText1": MessageLookupByLibrary.simpleMessage(
      "Toner is a multi-functional product aimed at nourishing and cleansing the skin, brightening and moisturizing it. Some toners help exfoliate dead skin cells, others work to mattify the skin or soften it. If the formula contains soothing ingredients, the toner will help deal with heightened sensitivity and relieve irritation.",
    ),
    "instructionToningText2": MessageLookupByLibrary.simpleMessage(
      "Toner is applied with the fingertips. This method suits all skin types and ages. It helps improve blood circulation in the skin and deeply moisturize it. How to use toner this way? Apply a small amount to your fingers and distribute the toner across the entire face. Do not rub — just gently pat it into the skin with tapping motions using your fingertips.",
    ),
    "instructionToningText3": MessageLookupByLibrary.simpleMessage(
      "Another popular way to use toner is with a cotton pad. This method is similar to using cleansing milk or micellar water. Apply a small amount to the pad and wipe your face along massage lines. In addition to its main effect, the toner in this case acts as a massage product, effectively cleansing the skin of excess oil, makeup particles, and dust. With this application method, toner does not clog pores or weigh down the skin.",
    ),
    "instructionToningText4": MessageLookupByLibrary.simpleMessage(
      "You can find toners in spray bottles. Such mists are ideal for use in warm weather and for freshening the face at any convenient time. Simply spray the contents on the skin. This method avoids stickiness and a greasy feeling during prolonged exposure to uncomfortable hot conditions. Excess toner along with dirt can be blotted with a tissue.",
    ),
    "instructionToningText5": MessageLookupByLibrary.simpleMessage(
      "For dry skin prone to flaking, it is recommended to apply toner as a mask. To do this, apply a generous layer to tissues or cotton pads and distribute them across the facial skin. Allow 10–15 minutes of contact. Using toner as a mask helps eliminate dryness and flaking, redness, irritation, and even out skin tone and texture.",
    ),
    "instructionToningText6": MessageLookupByLibrary.simpleMessage(
      "Another popular toner application technique is layering. In this case, the product is applied to the skin in several stages:",
    ),
    "instructionToningText7": MessageLookupByLibrary.simpleMessage(
      "Layer 1 is applied with fingers to damp skin; subsequent layers (7 total, including the first) are applied with patting palm motions. A light moisturizer suited to your skin type is applied over the seven toner layers. This approach helps saturate the skin with the maximum amount of beneficial substances.",
    ),
    "instructionToningTitle": MessageLookupByLibrary.simpleMessage(
      "About Toner",
    ),
    "interestingSection": MessageLookupByLibrary.simpleMessage("Interesting"),
    "introStep1Desc": MessageLookupByLibrary.simpleMessage(
      "Answer three simple questions.",
    ),
    "introStep1Title": MessageLookupByLibrary.simpleMessage("Step 1"),
    "introStep2Desc": MessageLookupByLibrary.simpleMessage(
      "Take a photo of your face for analysis.",
    ),
    "introStep2Title": MessageLookupByLibrary.simpleMessage("Step 2"),
    "introStep3Desc": MessageLookupByLibrary.simpleMessage(
      "Open the detailed report with a care plan.",
    ),
    "introStep3Title": MessageLookupByLibrary.simpleMessage("Step 3"),
    "issueAcne": MessageLookupByLibrary.simpleMessage("Acne"),
    "issueBags": MessageLookupByLibrary.simpleMessage("Eye bags"),
    "issueDarkCircles": MessageLookupByLibrary.simpleMessage("Dark circles"),
    "issuePigmentation": MessageLookupByLibrary.simpleMessage("Pigmentation"),
    "issuePores": MessageLookupByLibrary.simpleMessage("Pores"),
    "issueRedness": MessageLookupByLibrary.simpleMessage("Redness"),
    "issueScars": MessageLookupByLibrary.simpleMessage("Scars"),
    "issueWrinkles": MessageLookupByLibrary.simpleMessage("Wrinkles"),
    "labelConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "Confirm password",
    ),
    "labelEmail": MessageLookupByLibrary.simpleMessage("E-mail"),
    "labelName": MessageLookupByLibrary.simpleMessage("Your name"),
    "labelPassword": MessageLookupByLibrary.simpleMessage("Password"),
    "labelPhotos": MessageLookupByLibrary.simpleMessage("Photos"),
    "labelReviewText": MessageLookupByLibrary.simpleMessage("Review text"),
    "labelYourRating": MessageLookupByLibrary.simpleMessage("Your rating"),
    "languageTitle": MessageLookupByLibrary.simpleMessage("Language"),
    "last30DaysLabel": MessageLookupByLibrary.simpleMessage("Last 30 days"),
    "linkRegister": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "linkSignIn": MessageLookupByLibrary.simpleMessage("Sign In"),
    "loadDataFailed": MessageLookupByLibrary.simpleMessage(
      "Failed to load data",
    ),
    "loadingError": m6,
    "loadingProducts": MessageLookupByLibrary.simpleMessage(
      "Loading products...",
    ),
    "loginToFavorite": MessageLookupByLibrary.simpleMessage(
      "Log in to add to favorites",
    ),
    "logoutButton": MessageLookupByLibrary.simpleMessage("Log out"),
    "messageLabel": MessageLookupByLibrary.simpleMessage("Message"),
    "morningCareLabel": MessageLookupByLibrary.simpleMessage("Morning care"),
    "msgEnterText": MessageLookupByLibrary.simpleMessage("Write review text"),
    "msgReviewPublished": MessageLookupByLibrary.simpleMessage(
      "Review published!",
    ),
    "msgSetRating": MessageLookupByLibrary.simpleMessage("Rate the product"),
    "msgVerificationRequired": MessageLookupByLibrary.simpleMessage(
      "Verification required",
    ),
    "multipleAllowed": MessageLookupByLibrary.simpleMessage("Multiple allowed"),
    "myReviewsTitle": MessageLookupByLibrary.simpleMessage("My reviews"),
    "nameFieldLabel": MessageLookupByLibrary.simpleMessage("Name"),
    "nameInfo": m7,
    "newCareButton": MessageLookupByLibrary.simpleMessage(
      "Update care routine",
    ),
    "newPasswordLabel": MessageLookupByLibrary.simpleMessage("New password"),
    "nextButton": MessageLookupByLibrary.simpleMessage("Next"),
    "noAccount": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account? ",
    ),
    "noAnalysisData": MessageLookupByLibrary.simpleMessage("No analysis data"),
    "noApplicationInfo": MessageLookupByLibrary.simpleMessage(
      "No application info",
    ),
    "noBrandDescription": MessageLookupByLibrary.simpleMessage(
      "No description available.",
    ),
    "noBrandProducts": MessageLookupByLibrary.simpleMessage(
      "No products from this brand yet.",
    ),
    "noCompositionInfo": MessageLookupByLibrary.simpleMessage(
      "No composition info",
    ),
    "noDataLabel": MessageLookupByLibrary.simpleMessage("No data"),
    "noDescription": MessageLookupByLibrary.simpleMessage("No description"),
    "noNewNotifications": MessageLookupByLibrary.simpleMessage(
      "No new notifications",
    ),
    "noPlanNow": MessageLookupByLibrary.simpleMessage("No plan\nfor now"),
    "noProductsMatchFilters": MessageLookupByLibrary.simpleMessage(
      "No products match the filters",
    ),
    "noReviewsYet": MessageLookupByLibrary.simpleMessage(
      "No reviews yet. Be the first!",
    ),
    "noReviewsYetPersonal": MessageLookupByLibrary.simpleMessage(
      "You have no reviews yet",
    ),
    "noStoreLinks": MessageLookupByLibrary.simpleMessage(
      "Unfortunately, no store links yet.",
    ),
    "notFoundAnswerText": MessageLookupByLibrary.simpleMessage(
      "If you didn\'t find an answer to your question, write to us directly.",
    ),
    "notSpecified": MessageLookupByLibrary.simpleMessage("Not specified"),
    "nothingFound": MessageLookupByLibrary.simpleMessage("Nothing found!"),
    "notifGroupEarlier": MessageLookupByLibrary.simpleMessage("Earlier"),
    "notifGroupLastWeek": MessageLookupByLibrary.simpleMessage("Last 7 days"),
    "notifGroupToday": MessageLookupByLibrary.simpleMessage("Today"),
    "notifGroupYesterday": MessageLookupByLibrary.simpleMessage("Yesterday"),
    "notifQuarterlyBody": MessageLookupByLibrary.simpleMessage(
      "3 months have passed — we recommend refreshing your care plan.",
    ),
    "notifQuarterlyTitle": MessageLookupByLibrary.simpleMessage(
      "Update your skincare routine",
    ),
    "notifWeeklyScanBody": MessageLookupByLibrary.simpleMessage(
      "Time to complete your weekly skin scan.",
    ),
    "notifWeeklyScanTitle": MessageLookupByLibrary.simpleMessage("Weekly scan"),
    "notificationEveningBody": MessageLookupByLibrary.simpleMessage(
      "Don\'t forget your evening care.",
    ),
    "notificationEveningTitle": MessageLookupByLibrary.simpleMessage(
      "Good evening! 🌙",
    ),
    "notificationMorningBody": MessageLookupByLibrary.simpleMessage(
      "Time for your morning skincare.",
    ),
    "notificationMorningTitle": MessageLookupByLibrary.simpleMessage(
      "Good morning! ☀️",
    ),
    "notificationsTitle": MessageLookupByLibrary.simpleMessage("Notifications"),
    "okButton": MessageLookupByLibrary.simpleMessage("OK"),
    "onlyOne": MessageLookupByLibrary.simpleMessage("Only one"),
    "onlyPopular": MessageLookupByLibrary.simpleMessage("Only popular"),
    "optionalStep": MessageLookupByLibrary.simpleMessage("Optional step"),
    "overallScoreLabel": MessageLookupByLibrary.simpleMessage(
      "Overall score: ",
    ),
    "overallStatisticsTitle": MessageLookupByLibrary.simpleMessage(
      "Your metrics",
    ),
    "passwordChangeError": MessageLookupByLibrary.simpleMessage(
      "Password change failed",
    ),
    "passwordChangeSuccess": MessageLookupByLibrary.simpleMessage(
      "Password changed successfully",
    ),
    "passwordChangedSuccess": MessageLookupByLibrary.simpleMessage(
      "Your password has been changed successfully",
    ),
    "passwordDigitError": MessageLookupByLibrary.simpleMessage(
      "Needs at least one digit",
    ),
    "passwordMinLengthError": MessageLookupByLibrary.simpleMessage(
      "Minimum 6 characters",
    ),
    "passwordSection": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordSpecialCharError": MessageLookupByLibrary.simpleMessage(
      "Needs at least one special char (!@#...)",
    ),
    "passwordUppercaseError": MessageLookupByLibrary.simpleMessage(
      "Needs at least one uppercase letter",
    ),
    "passwordsDoNotMatchError": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "permissionCameraError": MessageLookupByLibrary.simpleMessage(
      "Camera permission is required",
    ),
    "permissionGalleryError": MessageLookupByLibrary.simpleMessage(
      "Gallery access permission is required",
    ),
    "personalDataSection": MessageLookupByLibrary.simpleMessage(
      "Personal Data",
    ),
    "personalDataTitle": MessageLookupByLibrary.simpleMessage("Personal data"),
    "photoCount": m8,
    "photoLabel": MessageLookupByLibrary.simpleMessage("Photo"),
    "photoNotFound": MessageLookupByLibrary.simpleMessage("Photo not found"),
    "photoReplaceHint": MessageLookupByLibrary.simpleMessage(
      "Uploading new photos will completely replace the old ones. Leave empty to keep the current photos.",
    ),
    "photoUploadedSuccess": MessageLookupByLibrary.simpleMessage(
      "Photo uploaded successfully!",
    ),
    "pickFromGallery": MessageLookupByLibrary.simpleMessage(
      "Choose from gallery",
    ),
    "planLabel": MessageLookupByLibrary.simpleMessage("Plan"),
    "pleaseLogin": MessageLookupByLibrary.simpleMessage("Please log in"),
    "policyTitle": MessageLookupByLibrary.simpleMessage("Policy"),
    "priceLabel": MessageLookupByLibrary.simpleMessage("Price"),
    "privacyPolicyTitle": MessageLookupByLibrary.simpleMessage(
      "Privacy policy",
    ),
    "processingResults": MessageLookupByLibrary.simpleMessage(
      "Processing results...",
    ),
    "productAddedToCareSuccess": MessageLookupByLibrary.simpleMessage(
      "Product added to care successfully",
    ),
    "productIdMissingError": MessageLookupByLibrary.simpleMessage(
      "Error: product ID not provided",
    ),
    "productNameField": MessageLookupByLibrary.simpleMessage("Product name *"),
    "productReplaceDialogTitle": MessageLookupByLibrary.simpleMessage(
      "Replace product",
    ),
    "productTypeConflictMessage": m9,
    "productTypeField": MessageLookupByLibrary.simpleMessage("Product type *"),
    "productVolumeMl": m10,
    "productsCount": m11,
    "productsInCareLabel": MessageLookupByLibrary.simpleMessage(
      "Products in care",
    ),
    "productsLabel": MessageLookupByLibrary.simpleMessage("Products"),
    "productsNotFound": MessageLookupByLibrary.simpleMessage(
      "Products not found",
    ),
    "purposeLabel": MessageLookupByLibrary.simpleMessage("Purpose"),
    "questionCategoryLabel": MessageLookupByLibrary.simpleMessage(
      "Question category",
    ),
    "questionSentMessage": MessageLookupByLibrary.simpleMessage(
      "Your question has been sent! We will reply soon.",
    ),
    "ratingHistory": MessageLookupByLibrary.simpleMessage("Rating history"),
    "ratingLabel": MessageLookupByLibrary.simpleMessage("Rating"),
    "ratingsCount": m12,
    "recommendationsTitle": MessageLookupByLibrary.simpleMessage(
      "Recommendations",
    ),
    "recommendedProducts": MessageLookupByLibrary.simpleMessage(
      "Recommended products",
    ),
    "rememberPassword": MessageLookupByLibrary.simpleMessage(
      "Remember password? ",
    ),
    "replaceTooltip": MessageLookupByLibrary.simpleMessage("Replace"),
    "requiredFieldError": MessageLookupByLibrary.simpleMessage(
      "Required field",
    ),
    "requiredStep": MessageLookupByLibrary.simpleMessage("Required step"),
    "resendCode": MessageLookupByLibrary.simpleMessage("Resend code"),
    "resetButton": MessageLookupByLibrary.simpleMessage("Reset"),
    "resetCodeSentTo": m13,
    "retakePhotoButton": MessageLookupByLibrary.simpleMessage("Retake"),
    "retryButton": MessageLookupByLibrary.simpleMessage("Retry"),
    "reviewUpdatedSuccess": MessageLookupByLibrary.simpleMessage(
      "Review updated successfully",
    ),
    "reviewsCount": m14,
    "reviewsTitle": MessageLookupByLibrary.simpleMessage("Rating & Reviews"),
    "russianLanguage": MessageLookupByLibrary.simpleMessage("Russian"),
    "saveButton": MessageLookupByLibrary.simpleMessage("Save"),
    "saveChangesButton": MessageLookupByLibrary.simpleMessage("Save changes"),
    "savingLabel": MessageLookupByLibrary.simpleMessage("Saving..."),
    "scanButton": MessageLookupByLibrary.simpleMessage("Scan"),
    "scanChoiceQuestion": MessageLookupByLibrary.simpleMessage(
      "What would you like to do?",
    ),
    "scanChoiceTitle": MessageLookupByLibrary.simpleMessage("Your Results"),
    "scanCompositionTooltip": MessageLookupByLibrary.simpleMessage(
      "Scan composition",
    ),
    "scanCountLabel": m15,
    "scansAndCareTitle": MessageLookupByLibrary.simpleMessage(
      "Scans and care execution",
    ),
    "scansLabel": MessageLookupByLibrary.simpleMessage("Scans"),
    "scoreLabel": MessageLookupByLibrary.simpleMessage("Score"),
    "scorePointLabel": MessageLookupByLibrary.simpleMessage("pt"),
    "searchError": m16,
    "searchLabel": MessageLookupByLibrary.simpleMessage("Search"),
    "selectCareButton": MessageLookupByLibrary.simpleMessage("Select care"),
    "selectCategoryError": MessageLookupByLibrary.simpleMessage(
      "Select a category",
    ),
    "selectCategoryHint": MessageLookupByLibrary.simpleMessage(
      "Select category",
    ),
    "selectTypeError": MessageLookupByLibrary.simpleMessage("Select a type"),
    "sendCodeToEmailHint": MessageLookupByLibrary.simpleMessage(
      "We\'ll send a verification code to your email!",
    ),
    "sendQuestionButton": MessageLookupByLibrary.simpleMessage("Send question"),
    "seriesLabel": MessageLookupByLibrary.simpleMessage("Series"),
    "sexFieldLabel": MessageLookupByLibrary.simpleMessage("Gender"),
    "sexInfo": m17,
    "signInTitle": MessageLookupByLibrary.simpleMessage(
      "Sign in to\nyour account",
    ),
    "signUpTitle": MessageLookupByLibrary.simpleMessage("Create\nyour account"),
    "skinCareReminder": MessageLookupByLibrary.simpleMessage(
      "Don\'t forget to care for your skin!",
    ),
    "skinComboDesc": MessageLookupByLibrary.simpleMessage(
      "The most common type. Combines areas of oily and normal/dry skin.",
    ),
    "skinComboShort": MessageLookupByLibrary.simpleMessage("Oily T-zone"),
    "skinComboSign1": MessageLookupByLibrary.simpleMessage(
      "Oily marks on tissue only in the T-zone (forehead, nose, chin).",
    ),
    "skinComboSign2": MessageLookupByLibrary.simpleMessage(
      "Cheeks remain dry or normal (tissue is clean).",
    ),
    "skinComboSign3": MessageLookupByLibrary.simpleMessage(
      "Pores enlarged only near the nose and on the forehead.",
    ),
    "skinComboSign4": MessageLookupByLibrary.simpleMessage(
      "In summer skin is closer to oily, in winter — to dry.",
    ),
    "skinComboTitle": MessageLookupByLibrary.simpleMessage("Combination"),
    "skinConditionLabel": MessageLookupByLibrary.simpleMessage(
      "Skin condition",
    ),
    "skinConditionsSection": MessageLookupByLibrary.simpleMessage(
      "Skin conditions",
    ),
    "skinConditionsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Characteristics that any skin type can have and that can change",
    ),
    "skinDehydratedDesc": MessageLookupByLibrary.simpleMessage(
      "A temporary state of moisture (water) deficiency. Can occur even in oily skin.",
    ),
    "skinDehydratedShort": MessageLookupByLibrary.simpleMessage(
      "Moisture-lacking",
    ),
    "skinDehydratedSign1": MessageLookupByLibrary.simpleMessage(
      "Tightness feeling even if face is shiny with oil.",
    ),
    "skinDehydratedSign2": MessageLookupByLibrary.simpleMessage(
      "Fine lines with active expressions that disappear after moisturizer.",
    ),
    "skinDehydratedSign3": MessageLookupByLibrary.simpleMessage(
      "Dull, grayish complexion.",
    ),
    "skinDehydratedSign4": MessageLookupByLibrary.simpleMessage(
      "Skin feels rough, foundation applies unevenly.",
    ),
    "skinDehydratedTitle": MessageLookupByLibrary.simpleMessage("Dehydrated"),
    "skinDetailsTitle": MessageLookupByLibrary.simpleMessage(
      "Additional Information",
    ),
    "skinDryDesc": MessageLookupByLibrary.simpleMessage(
      "Skin lacks lipids (oil). It is thin, matte, and delicate but prone to early aging.",
    ),
    "skinDryShort": MessageLookupByLibrary.simpleMessage("Thin and matte"),
    "skinDrySign1": MessageLookupByLibrary.simpleMessage(
      "Tissue is completely clean, no oil anywhere.",
    ),
    "skinDrySign2": MessageLookupByLibrary.simpleMessage(
      "Pores are virtually invisible.",
    ),
    "skinDrySign3": MessageLookupByLibrary.simpleMessage(
      "Strong tightness felt after washing.",
    ),
    "skinDrySign4": MessageLookupByLibrary.simpleMessage(
      "Skin is matte and dull, lacking natural radiance.",
    ),
    "skinDrySign5": MessageLookupByLibrary.simpleMessage(
      "Flaking often occurs, especially on the nose and cheeks.",
    ),
    "skinDryTitle": MessageLookupByLibrary.simpleMessage("Dry"),
    "skinExcellentMessage": MessageLookupByLibrary.simpleMessage(
      "Your skin is in excellent condition! Regular care will help maintain the result.",
    ),
    "skinGuideIntro": MessageLookupByLibrary.simpleMessage(
      "Correctly identifying your skin type is 90% of skincare success. Our database has 8 categories: 4 base types and 4 conditions. Take the simple test below to find your profile.",
    ),
    "skinGuideTitle": MessageLookupByLibrary.simpleMessage("Skin type guide"),
    "skinMatureDesc": MessageLookupByLibrary.simpleMessage(
      "Age-related changes due to reduced collagen and estrogen production.",
    ),
    "skinMatureShort": MessageLookupByLibrary.simpleMessage("Loss of firmness"),
    "skinMatureSign1": MessageLookupByLibrary.simpleMessage(
      "Reduced firmness (turgor), sagging facial contours.",
    ),
    "skinMatureSign2": MessageLookupByLibrary.simpleMessage(
      "Deep and expression wrinkles.",
    ),
    "skinMatureSign3": MessageLookupByLibrary.simpleMessage(
      "Appearance of age spots.",
    ),
    "skinMatureSign4": MessageLookupByLibrary.simpleMessage(
      "Skin becomes drier and thinner with age.",
    ),
    "skinMatureTitle": MessageLookupByLibrary.simpleMessage("Mature"),
    "skinNeedsAttentionMessage": MessageLookupByLibrary.simpleMessage(
      "Your skin needs attention. Check the recommendations below.",
    ),
    "skinNormalDesc": MessageLookupByLibrary.simpleMessage(
      "A rare and balanced type. Skin is neither too oily nor too dry.",
    ),
    "skinNormalShort": MessageLookupByLibrary.simpleMessage(
      "Balance and comfort",
    ),
    "skinNormalSign1": MessageLookupByLibrary.simpleMessage(
      "Tissue is clean or has barely visible traces of oil.",
    ),
    "skinNormalSign2": MessageLookupByLibrary.simpleMessage(
      "Pores are small and barely noticeable.",
    ),
    "skinNormalSign3": MessageLookupByLibrary.simpleMessage(
      "No tightness after washing.",
    ),
    "skinNormalSign4": MessageLookupByLibrary.simpleMessage(
      "Oily shine appears rarely, usually only in strong heat.",
    ),
    "skinNormalSign5": MessageLookupByLibrary.simpleMessage(
      "Breakouts are extremely rare.",
    ),
    "skinNormalTitle": MessageLookupByLibrary.simpleMessage("Normal"),
    "skinOilyDesc": MessageLookupByLibrary.simpleMessage(
      "Sebaceous glands are overactive. Skin is dense but ages more slowly.",
    ),
    "skinOilyShort": MessageLookupByLibrary.simpleMessage("Dense and shiny"),
    "skinOilySign1": MessageLookupByLibrary.simpleMessage(
      "Tissue absorbed oil in all zones (forehead, nose, chin, cheeks).",
    ),
    "skinOilySign2": MessageLookupByLibrary.simpleMessage(
      "Pores are enlarged and clearly visible (orange peel effect).",
    ),
    "skinOilySign3": MessageLookupByLibrary.simpleMessage(
      "Face starts to shine within an hour of washing.",
    ),
    "skinOilySign4": MessageLookupByLibrary.simpleMessage(
      "Makeup slides during the day.",
    ),
    "skinOilySign5": MessageLookupByLibrary.simpleMessage(
      "Prone to blackheads and frequent breakouts.",
    ),
    "skinOilyTitle": MessageLookupByLibrary.simpleMessage("Oily"),
    "skinProblematicDesc": MessageLookupByLibrary.simpleMessage(
      "Skin with chronic inflammatory processes (acne).",
    ),
    "skinProblematicShort": MessageLookupByLibrary.simpleMessage(
      "Acne and breakouts",
    ),
    "skinProblematicSign1": MessageLookupByLibrary.simpleMessage(
      "Regular breakouts (pimples, blackheads, cysts).",
    ),
    "skinProblematicSign2": MessageLookupByLibrary.simpleMessage(
      "Post-acne (spots and scars after pimples).",
    ),
    "skinProblematicSign3": MessageLookupByLibrary.simpleMessage(
      "Uneven skin texture.",
    ),
    "skinProblematicSign4": MessageLookupByLibrary.simpleMessage(
      "Often accompanied by excess oiliness.",
    ),
    "skinProblematicTitle": MessageLookupByLibrary.simpleMessage("Problematic"),
    "skinProgressBetter": m18,
    "skinProgressStats": MessageLookupByLibrary.simpleMessage(
      "Skin condition progress",
    ),
    "skinProgressTitle": MessageLookupByLibrary.simpleMessage("Skin progress"),
    "skinProgressUnchanged": MessageLookupByLibrary.simpleMessage(
      "Skin condition unchanged vs last scan",
    ),
    "skinProgressWorse": m19,
    "skinRatingQuestion": MessageLookupByLibrary.simpleMessage(
      "How would you rate your skin condition now?",
    ),
    "skinRatingSaved": MessageLookupByLibrary.simpleMessage(
      "Rating saved successfully!",
    ),
    "skinSensitiveDesc": MessageLookupByLibrary.simpleMessage(
      "A reactive condition. Skin reacts strongly to external irritants.",
    ),
    "skinSensitiveShort": MessageLookupByLibrary.simpleMessage(
      "Reactive, prone to redness",
    ),
    "skinSensitiveSign1": MessageLookupByLibrary.simpleMessage(
      "Redness from wind, cold, sun, or new cosmetics.",
    ),
    "skinSensitiveSign2": MessageLookupByLibrary.simpleMessage(
      "Burning, itching, or tingling sensation after washing.",
    ),
    "skinSensitiveSign3": MessageLookupByLibrary.simpleMessage(
      "Vascular network (couperose) often visible.",
    ),
    "skinSensitiveSign4": MessageLookupByLibrary.simpleMessage(
      "Skin is thin and easily flushes at touch.",
    ),
    "skinSensitiveTitle": MessageLookupByLibrary.simpleMessage("Sensitive"),
    "skinStatusLabel": MessageLookupByLibrary.simpleMessage("Status"),
    "skinTypeCombination": MessageLookupByLibrary.simpleMessage("Combination"),
    "skinTypeDry": MessageLookupByLibrary.simpleMessage("Dry"),
    "skinTypeLabel": MessageLookupByLibrary.simpleMessage("Skin type"),
    "skinTypeNormal": MessageLookupByLibrary.simpleMessage("Normal"),
    "skinTypeOily": MessageLookupByLibrary.simpleMessage("Oily"),
    "skinTypeSensitive": MessageLookupByLibrary.simpleMessage("Sensitive"),
    "skinWithoutMakeupHint": MessageLookupByLibrary.simpleMessage(
      "Make sure skin is free of makeup and products",
    ),
    "skipButton": MessageLookupByLibrary.simpleMessage("Skip"),
    "sortAscending": MessageLookupByLibrary.simpleMessage("Ascending"),
    "sortByPriceAsc": MessageLookupByLibrary.simpleMessage(
      "Price: Low to High",
    ),
    "sortByPriceDesc": MessageLookupByLibrary.simpleMessage(
      "Price: High to Low",
    ),
    "sortDescending": MessageLookupByLibrary.simpleMessage("Descending"),
    "sortHighRating": MessageLookupByLibrary.simpleMessage("High rating"),
    "sortLowRating": MessageLookupByLibrary.simpleMessage("Low rating"),
    "sortNewest": MessageLookupByLibrary.simpleMessage("Newest"),
    "sortNewestFirst": MessageLookupByLibrary.simpleMessage("Newest first"),
    "sortOldest": MessageLookupByLibrary.simpleMessage("Oldest"),
    "startSeriesMessage": MessageLookupByLibrary.simpleMessage(
      "Start a series today!",
    ),
    "stepHeader": m20,
    "stepsProgress": m21,
    "strengthClearSkin": MessageLookupByLibrary.simpleMessage("Clear skin"),
    "strengthEvenTone": MessageLookupByLibrary.simpleMessage("Even tone"),
    "strengthHydratedSkin": MessageLookupByLibrary.simpleMessage(
      "Hydrated skin",
    ),
    "strengthSmoothTexture": MessageLookupByLibrary.simpleMessage(
      "Smooth texture",
    ),
    "strengthYouthfulSkin": MessageLookupByLibrary.simpleMessage(
      "Youthful skin",
    ),
    "strengthsLabel": MessageLookupByLibrary.simpleMessage("Strengths"),
    "supportEmailSubject": MessageLookupByLibrary.simpleMessage(
      "Kutu App Support",
    ),
    "supportSection": MessageLookupByLibrary.simpleMessage("Support"),
    "takePhotoAction": MessageLookupByLibrary.simpleMessage("Take photo"),
    "takePhotoButton": MessageLookupByLibrary.simpleMessage("Take photo"),
    "thisMonthLabel": MessageLookupByLibrary.simpleMessage("This month"),
    "tipLabel": MessageLookupByLibrary.simpleMessage("Tip"),
    "tipsLabel": MessageLookupByLibrary.simpleMessage("Tips"),
    "tissueTestStep1": MessageLookupByLibrary.simpleMessage(
      "Wash your face with a gentle cleanser. Do not use scrubs.",
    ),
    "tissueTestStep2": MessageLookupByLibrary.simpleMessage(
      "Do not apply cream or toner. Leave skin bare for 2 hours.",
    ),
    "tissueTestStep3": MessageLookupByLibrary.simpleMessage(
      "Press a thin tissue to your face. Press on forehead, nose, chin, and cheeks.",
    ),
    "tissueTestStep4": MessageLookupByLibrary.simpleMessage(
      "Evaluate the result using the descriptions below.",
    ),
    "tissueTestTitle": MessageLookupByLibrary.simpleMessage(
      "Tissue test (2 hours)",
    ),
    "todayTemperature": m22,
    "topProductsSection": MessageLookupByLibrary.simpleMessage("Helped many"),
    "totalScansLabel": MessageLookupByLibrary.simpleMessage("Total scans"),
    "updateErrorDefault": MessageLookupByLibrary.simpleMessage("Update failed"),
    "uploadError": MessageLookupByLibrary.simpleMessage("Upload error"),
    "verificationCodeSentHint": m23,
    "verifyHint": m24,
    "verifyNewEmailTitle": MessageLookupByLibrary.simpleMessage(
      "Verify\nnew email",
    ),
    "verifyTitle": MessageLookupByLibrary.simpleMessage("Verification\ncode"),
    "viewButton": MessageLookupByLibrary.simpleMessage("View"),
    "weeklyScanButton": MessageLookupByLibrary.simpleMessage(
      "Save as weekly scan",
    ),
    "weeklyScanDoneSubtitle": MessageLookupByLibrary.simpleMessage(
      "Great job! Your progress has been saved and will help track your skin\'s condition.",
    ),
    "weeklyScanDoneTitle": MessageLookupByLibrary.simpleMessage(
      "Weekly scan completed!",
    ),
    "whereToBuyLabel": MessageLookupByLibrary.simpleMessage("Where to buy?"),
    "whyImportantTitle": MessageLookupByLibrary.simpleMessage(
      "Why does it matter?",
    ),
    "youMightLike": MessageLookupByLibrary.simpleMessage("You might like"),
    "yourBestProducts": MessageLookupByLibrary.simpleMessage(
      "Your best products",
    ),
    "yourCareLabel": MessageLookupByLibrary.simpleMessage("Your care"),
    "yourChoiceLabel": MessageLookupByLibrary.simpleMessage("Your choice:"),
    "yourSkinTypeTitle": MessageLookupByLibrary.simpleMessage("Your skin type"),
  };
}
