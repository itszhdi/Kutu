// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Data updated successfully`
  String get accountDataUpdated {
    return Intl.message(
      'Data updated successfully',
      name: 'accountDataUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Email updated. Please verify it.`
  String get accountEmailUpdatedCheck {
    return Intl.message(
      'Email updated. Please verify it.',
      name: 'accountEmailUpdatedCheck',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully`
  String get accountPasswordChanged {
    return Intl.message(
      'Password changed successfully',
      name: 'accountPasswordChanged',
      desc: '',
      args: [],
    );
  }

  /// `Account deleted`
  String get accountDeleted {
    return Intl.message(
      'Account deleted',
      name: 'accountDeleted',
      desc: '',
      args: [],
    );
  }

  /// `Email verified successfully`
  String get emailVerifiedSuccess {
    return Intl.message(
      'Email verified successfully',
      name: 'emailVerifiedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Verify\nnew email`
  String get verifyNewEmailTitle {
    return Intl.message(
      'Verify\nnew email',
      name: 'verifyNewEmailTitle',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirmButton {
    return Intl.message('Confirm', name: 'confirmButton', desc: '', args: []);
  }

  /// `Verification code sent to {email}`
  String verificationCodeSentHint(String email) {
    return Intl.message(
      'Verification code sent to $email',
      name: 'verificationCodeSentHint',
      desc: 'Hint with email address',
      args: [email],
    );
  }

  /// `Account`
  String get accountTitle {
    return Intl.message('Account', name: 'accountTitle', desc: '', args: []);
  }

  /// `Account deleted`
  String get accountDeletedDefault {
    return Intl.message(
      'Account deleted',
      name: 'accountDeletedDefault',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load data`
  String get loadDataFailed {
    return Intl.message(
      'Failed to load data',
      name: 'loadDataFailed',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retryButton {
    return Intl.message('Retry', name: 'retryButton', desc: '', args: []);
  }

  /// `Personal Data`
  String get personalDataSection {
    return Intl.message(
      'Personal Data',
      name: 'personalDataSection',
      desc: '',
      args: [],
    );
  }

  /// `Name: {name}`
  String nameInfo(Object name) {
    return Intl.message(
      'Name: $name',
      name: 'nameInfo',
      desc: '',
      args: [name],
    );
  }

  /// `Age: {age}`
  String ageInfo(Object age) {
    return Intl.message('Age: $age', name: 'ageInfo', desc: '', args: [age]);
  }

  /// `Gender: {sex}`
  String sexInfo(Object sex) {
    return Intl.message('Gender: $sex', name: 'sexInfo', desc: '', args: [sex]);
  }

  /// `Not specified`
  String get notSpecified {
    return Intl.message(
      'Not specified',
      name: 'notSpecified',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get emailSection {
    return Intl.message('Email', name: 'emailSection', desc: '', args: []);
  }

  /// `Password`
  String get passwordSection {
    return Intl.message(
      'Password',
      name: 'passwordSection',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get logoutButton {
    return Intl.message('Log out', name: 'logoutButton', desc: '', args: []);
  }

  /// `Delete account`
  String get deleteAccountButton {
    return Intl.message(
      'Delete account',
      name: 'deleteAccountButton',
      desc: '',
      args: [],
    );
  }

  /// `Male`
  String get genderMale {
    return Intl.message('Male', name: 'genderMale', desc: '', args: []);
  }

  /// `Female`
  String get genderFemale {
    return Intl.message('Female', name: 'genderFemale', desc: '', args: []);
  }

  /// `Other`
  String get genderOther {
    return Intl.message('Other', name: 'genderOther', desc: '', args: []);
  }

  /// `Update failed`
  String get updateErrorDefault {
    return Intl.message(
      'Update failed',
      name: 'updateErrorDefault',
      desc: '',
      args: [],
    );
  }

  /// `Personal data`
  String get personalDataTitle {
    return Intl.message(
      'Personal data',
      name: 'personalDataTitle',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get nameFieldLabel {
    return Intl.message('Name', name: 'nameFieldLabel', desc: '', args: []);
  }

  /// `Age`
  String get ageFieldLabel {
    return Intl.message('Age', name: 'ageFieldLabel', desc: '', args: []);
  }

  /// `Gender`
  String get sexFieldLabel {
    return Intl.message('Gender', name: 'sexFieldLabel', desc: '', args: []);
  }

  /// `Save`
  String get saveButton {
    return Intl.message('Save', name: 'saveButton', desc: '', args: []);
  }

  /// `Failed to change email`
  String get changeEmailErrorDefault {
    return Intl.message(
      'Failed to change email',
      name: 'changeEmailErrorDefault',
      desc: '',
      args: [],
    );
  }

  /// `Change email`
  String get changeEmailTitle {
    return Intl.message(
      'Change email',
      name: 'changeEmailTitle',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get emailFieldLabel {
    return Intl.message('Email', name: 'emailFieldLabel', desc: '', args: []);
  }

  /// `We will send a verification code to change to the new email!`
  String get changeEmailInfoText {
    return Intl.message(
      'We will send a verification code to change to the new email!',
      name: 'changeEmailInfoText',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully`
  String get passwordChangeSuccess {
    return Intl.message(
      'Password changed successfully',
      name: 'passwordChangeSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Password change failed`
  String get passwordChangeError {
    return Intl.message(
      'Password change failed',
      name: 'passwordChangeError',
      desc: '',
      args: [],
    );
  }

  /// `Change password`
  String get changePasswordTitle {
    return Intl.message(
      'Change password',
      name: 'changePasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Current password`
  String get currentPasswordLabel {
    return Intl.message(
      'Current password',
      name: 'currentPasswordLabel',
      desc: '',
      args: [],
    );
  }

  /// `Enter current password`
  String get enterCurrentPasswordError {
    return Intl.message(
      'Enter current password',
      name: 'enterCurrentPasswordError',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get newPasswordLabel {
    return Intl.message(
      'New password',
      name: 'newPasswordLabel',
      desc: '',
      args: [],
    );
  }

  /// `Enter new password`
  String get enterNewPasswordError {
    return Intl.message(
      'Enter new password',
      name: 'enterNewPasswordError',
      desc: '',
      args: [],
    );
  }

  /// `Minimum 6 characters`
  String get passwordMinLengthError {
    return Intl.message(
      'Minimum 6 characters',
      name: 'passwordMinLengthError',
      desc: '',
      args: [],
    );
  }

  /// `Needs at least one uppercase letter`
  String get passwordUppercaseError {
    return Intl.message(
      'Needs at least one uppercase letter',
      name: 'passwordUppercaseError',
      desc: '',
      args: [],
    );
  }

  /// `Needs at least one digit`
  String get passwordDigitError {
    return Intl.message(
      'Needs at least one digit',
      name: 'passwordDigitError',
      desc: '',
      args: [],
    );
  }

  /// `Needs at least one special char (!@#...)`
  String get passwordSpecialCharError {
    return Intl.message(
      'Needs at least one special char (!@#...)',
      name: 'passwordSpecialCharError',
      desc: '',
      args: [],
    );
  }

  /// `Repeat new password`
  String get confirmPasswordLabel {
    return Intl.message(
      'Repeat new password',
      name: 'confirmPasswordLabel',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordsDoNotMatchError {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordsDoNotMatchError',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to\ndelete your account?`
  String get deleteAccountConfirmation {
    return Intl.message(
      'Are you sure you want to\ndelete your account?',
      name: 'deleteAccountConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get deleteButton {
    return Intl.message('Delete', name: 'deleteButton', desc: '', args: []);
  }

  /// `Cancel`
  String get cancelButton {
    return Intl.message('Cancel', name: 'cancelButton', desc: '', args: []);
  }

  /// `Sign in to\nyour account`
  String get signInTitle {
    return Intl.message(
      'Sign in to\nyour account',
      name: 'signInTitle',
      desc: '',
      args: [],
    );
  }

  /// `Create\nyour account`
  String get signUpTitle {
    return Intl.message(
      'Create\nyour account',
      name: 'signUpTitle',
      desc: '',
      args: [],
    );
  }

  /// `Verification\ncode`
  String get verifyTitle {
    return Intl.message(
      'Verification\ncode',
      name: 'verifyTitle',
      desc: '',
      args: [],
    );
  }

  /// `E-mail`
  String get labelEmail {
    return Intl.message('E-mail', name: 'labelEmail', desc: '', args: []);
  }

  /// `Password`
  String get labelPassword {
    return Intl.message('Password', name: 'labelPassword', desc: '', args: []);
  }

  /// `Your name`
  String get labelName {
    return Intl.message('Your name', name: 'labelName', desc: '', args: []);
  }

  /// `Confirm password`
  String get labelConfirmPassword {
    return Intl.message(
      'Confirm password',
      name: 'labelConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get btnSignIn {
    return Intl.message('Sign In', name: 'btnSignIn', desc: '', args: []);
  }

  /// `Get Started`
  String get btnStart {
    return Intl.message('Get Started', name: 'btnStart', desc: '', args: []);
  }

  /// `Confirm`
  String get btnVerify {
    return Intl.message('Confirm', name: 'btnVerify', desc: '', args: []);
  }

  /// `Forgot password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account? `
  String get noAccount {
    return Intl.message(
      'Don\'t have an account? ',
      name: 'noAccount',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? `
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account? ',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get linkRegister {
    return Intl.message('Sign Up', name: 'linkRegister', desc: '', args: []);
  }

  /// `Sign In`
  String get linkSignIn {
    return Intl.message('Sign In', name: 'linkSignIn', desc: '', args: []);
  }

  /// `Verification code was sent to {email}`
  String verifyHint(Object email) {
    return Intl.message(
      'Verification code was sent to $email',
      name: 'verifyHint',
      desc: '',
      args: [email],
    );
  }

  /// `Resend code`
  String get resendCode {
    return Intl.message('Resend code', name: 'resendCode', desc: '', args: []);
  }

  /// `Code sent to email`
  String get codeResentMessage {
    return Intl.message(
      'Code sent to email',
      name: 'codeResentMessage',
      desc: '',
      args: [],
    );
  }

  /// `Enter your name`
  String get errorEmptyName {
    return Intl.message(
      'Enter your name',
      name: 'errorEmptyName',
      desc: '',
      args: [],
    );
  }

  /// `Enter email`
  String get errorEmptyEmail {
    return Intl.message(
      'Enter email',
      name: 'errorEmptyEmail',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email format`
  String get errorInvalidEmail {
    return Intl.message(
      'Invalid email format',
      name: 'errorInvalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Enter password`
  String get errorEmptyPassword {
    return Intl.message(
      'Enter password',
      name: 'errorEmptyPassword',
      desc: '',
      args: [],
    );
  }

  /// `Minimum 6 characters`
  String get errorShortPassword {
    return Intl.message(
      'Minimum 6 characters',
      name: 'errorShortPassword',
      desc: '',
      args: [],
    );
  }

  /// `Must contain at least one uppercase letter`
  String get errorNoUppercase {
    return Intl.message(
      'Must contain at least one uppercase letter',
      name: 'errorNoUppercase',
      desc: '',
      args: [],
    );
  }

  /// `Must contain at least one digit`
  String get errorNoDigit {
    return Intl.message(
      'Must contain at least one digit',
      name: 'errorNoDigit',
      desc: '',
      args: [],
    );
  }

  /// `Must contain at least one special char (!@#...)`
  String get errorNoSpecialChar {
    return Intl.message(
      'Must contain at least one special char (!@#...)',
      name: 'errorNoSpecialChar',
      desc: '',
      args: [],
    );
  }

  /// `Confirm your password`
  String get errorEmptyConfirmPassword {
    return Intl.message(
      'Confirm your password',
      name: 'errorEmptyConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get errorPasswordMismatch {
    return Intl.message(
      'Passwords do not match',
      name: 'errorPasswordMismatch',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect email or password`
  String get errIncorrectEmailOrPassword {
    return Intl.message(
      'Incorrect email or password',
      name: 'errIncorrectEmailOrPassword',
      desc: '',
      args: [],
    );
  }

  /// `User not found`
  String get errUserNotFound {
    return Intl.message(
      'User not found',
      name: 'errUserNotFound',
      desc: '',
      args: [],
    );
  }

  /// `User with this email already exists`
  String get errUserAlreadyExists {
    return Intl.message(
      'User with this email already exists',
      name: 'errUserAlreadyExists',
      desc: '',
      args: [],
    );
  }

  /// `Invalid verification code`
  String get errInvalidVerificationCode {
    return Intl.message(
      'Invalid verification code',
      name: 'errInvalidVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Resource not found`
  String get errResourceNotFound {
    return Intl.message(
      'Resource not found',
      name: 'errResourceNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Internal server error`
  String get errInternalServer {
    return Intl.message(
      'Internal server error',
      name: 'errInternalServer',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Check connection.`
  String get errUnknown {
    return Intl.message(
      'Something went wrong. Check connection.',
      name: 'errUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Verification required`
  String get msgVerificationRequired {
    return Intl.message(
      'Verification required',
      name: 'msgVerificationRequired',
      desc: '',
      args: [],
    );
  }

  /// `Rating & Reviews`
  String get reviewsTitle {
    return Intl.message(
      'Rating & Reviews',
      name: 'reviewsTitle',
      desc: '',
      args: [],
    );
  }

  /// `All reviews`
  String get allReviewsTitle {
    return Intl.message(
      'All reviews',
      name: 'allReviewsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Write a review`
  String get addReviewTitle {
    return Intl.message(
      'Write a review',
      name: 'addReviewTitle',
      desc: '',
      args: [],
    );
  }

  /// `No reviews yet. Be the first!`
  String get noReviewsYet {
    return Intl.message(
      'No reviews yet. Be the first!',
      name: 'noReviewsYet',
      desc: '',
      args: [],
    );
  }

  /// `Add review`
  String get btnAddReview {
    return Intl.message('Add review', name: 'btnAddReview', desc: '', args: []);
  }

  /// `All reviews`
  String get btnAllReviews {
    return Intl.message(
      'All reviews',
      name: 'btnAllReviews',
      desc: '',
      args: [],
    );
  }

  /// `{count} ratings`
  String ratingsCount(Object count) {
    return Intl.message(
      '$count ratings',
      name: 'ratingsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Newest`
  String get sortNewest {
    return Intl.message('Newest', name: 'sortNewest', desc: '', args: []);
  }

  /// `Oldest`
  String get sortOldest {
    return Intl.message('Oldest', name: 'sortOldest', desc: '', args: []);
  }

  /// `High rating`
  String get sortHighRating {
    return Intl.message(
      'High rating',
      name: 'sortHighRating',
      desc: '',
      args: [],
    );
  }

  /// `Low rating`
  String get sortLowRating {
    return Intl.message(
      'Low rating',
      name: 'sortLowRating',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0{No reviews} one{1 review} other{{count} reviews}}`
  String reviewsCount(num count) {
    return Intl.plural(
      count,
      zero: 'No reviews',
      one: '1 review',
      other: '$count reviews',
      name: 'reviewsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Your rating`
  String get labelYourRating {
    return Intl.message(
      'Your rating',
      name: 'labelYourRating',
      desc: '',
      args: [],
    );
  }

  /// `Review text`
  String get labelReviewText {
    return Intl.message(
      'Review text',
      name: 'labelReviewText',
      desc: '',
      args: [],
    );
  }

  /// `Share your impressions...`
  String get hintReviewText {
    return Intl.message(
      'Share your impressions...',
      name: 'hintReviewText',
      desc: '',
      args: [],
    );
  }

  /// `Photos`
  String get labelPhotos {
    return Intl.message('Photos', name: 'labelPhotos', desc: '', args: []);
  }

  /// `Add photo`
  String get btnAddPhoto {
    return Intl.message('Add photo', name: 'btnAddPhoto', desc: '', args: []);
  }

  /// `Add more photos`
  String get btnAddMorePhotos {
    return Intl.message(
      'Add more photos',
      name: 'btnAddMorePhotos',
      desc: '',
      args: [],
    );
  }

  /// `Publish`
  String get btnPublish {
    return Intl.message('Publish', name: 'btnPublish', desc: '', args: []);
  }

  /// `Publishing...`
  String get btnPublishing {
    return Intl.message(
      'Publishing...',
      name: 'btnPublishing',
      desc: '',
      args: [],
    );
  }

  /// `Write review text`
  String get msgEnterText {
    return Intl.message(
      'Write review text',
      name: 'msgEnterText',
      desc: '',
      args: [],
    );
  }

  /// `Rate the product`
  String get msgSetRating {
    return Intl.message(
      'Rate the product',
      name: 'msgSetRating',
      desc: '',
      args: [],
    );
  }

  /// `Review published!`
  String get msgReviewPublished {
    return Intl.message(
      'Review published!',
      name: 'msgReviewPublished',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load reviews`
  String get errLoadReviews {
    return Intl.message(
      'Failed to load reviews',
      name: 'errLoadReviews',
      desc: '',
      args: [],
    );
  }

  /// `Failed to post review`
  String get errPostReview {
    return Intl.message(
      'Failed to post review',
      name: 'errPostReview',
      desc: '',
      args: [],
    );
  }

  /// `Anonymous`
  String get anonymousUser {
    return Intl.message('Anonymous', name: 'anonymousUser', desc: '', args: []);
  }

  /// `Photo saved successfully`
  String get accountPhotoUpdated {
    return Intl.message(
      'Photo saved successfully',
      name: 'accountPhotoUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Favorites`
  String get favoritesTitle {
    return Intl.message(
      'Favorites',
      name: 'favoritesTitle',
      desc: '',
      args: [],
    );
  }

  /// `Brand`
  String get brandLabel {
    return Intl.message('Brand', name: 'brandLabel', desc: '', args: []);
  }

  /// `Purpose`
  String get purposeLabel {
    return Intl.message('Purpose', name: 'purposeLabel', desc: '', args: []);
  }

  /// `Price: High to Low`
  String get sortByPriceDesc {
    return Intl.message(
      'Price: High to Low',
      name: 'sortByPriceDesc',
      desc: '',
      args: [],
    );
  }

  /// `Price: Low to High`
  String get sortByPriceAsc {
    return Intl.message(
      'Price: Low to High',
      name: 'sortByPriceAsc',
      desc: '',
      args: [],
    );
  }

  /// `No products match the filters`
  String get noProductsMatchFilters {
    return Intl.message(
      'No products match the filters',
      name: 'noProductsMatchFilters',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get allFilter {
    return Intl.message('All', name: 'allFilter', desc: '', args: []);
  }

  /// `Date of birth`
  String get dateOfBirthLabel {
    return Intl.message(
      'Date of birth',
      name: 'dateOfBirthLabel',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get skinStatusLabel {
    return Intl.message('Status', name: 'skinStatusLabel', desc: '', args: []);
  }

  /// `Enter code`
  String get enterCodeError {
    return Intl.message(
      'Enter code',
      name: 'enterCodeError',
      desc: '',
      args: [],
    );
  }

  /// `Code must be 6 digits`
  String get codeMustBe6Digits {
    return Intl.message(
      'Code must be 6 digits',
      name: 'codeMustBe6Digits',
      desc: '',
      args: [],
    );
  }

  /// `Code must contain only digits`
  String get codeMustBeNumbers {
    return Intl.message(
      'Code must contain only digits',
      name: 'codeMustBeNumbers',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get errorLabel {
    return Intl.message('Error', name: 'errorLabel', desc: '', args: []);
  }

  /// `No analysis data`
  String get noAnalysisData {
    return Intl.message(
      'No analysis data',
      name: 'noAnalysisData',
      desc: '',
      args: [],
    );
  }

  /// `Go to home`
  String get goToHome {
    return Intl.message('Go to home', name: 'goToHome', desc: '', args: []);
  }

  /// `Good morning`
  String get greetingMorning {
    return Intl.message(
      'Good morning',
      name: 'greetingMorning',
      desc: '',
      args: [],
    );
  }

  /// `Good afternoon`
  String get greetingAfternoon {
    return Intl.message(
      'Good afternoon',
      name: 'greetingAfternoon',
      desc: '',
      args: [],
    );
  }

  /// `Good evening`
  String get greetingEvening {
    return Intl.message(
      'Good evening',
      name: 'greetingEvening',
      desc: '',
      args: [],
    );
  }

  /// `Good night`
  String get greetingNight {
    return Intl.message(
      'Good night',
      name: 'greetingNight',
      desc: '',
      args: [],
    );
  }

  /// `Your care`
  String get yourCareLabel {
    return Intl.message('Your care', name: 'yourCareLabel', desc: '', args: []);
  }

  /// `Plan`
  String get planLabel {
    return Intl.message('Plan', name: 'planLabel', desc: '', args: []);
  }

  /// `No plan\nfor now`
  String get noPlanNow {
    return Intl.message(
      'No plan\nfor now',
      name: 'noPlanNow',
      desc: '',
      args: [],
    );
  }

  /// `Skin condition`
  String get skinConditionLabel {
    return Intl.message(
      'Skin condition',
      name: 'skinConditionLabel',
      desc: '',
      args: [],
    );
  }

  /// `Interesting`
  String get interestingSection {
    return Intl.message(
      'Interesting',
      name: 'interestingSection',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notificationsTitle {
    return Intl.message(
      'Notifications',
      name: 'notificationsTitle',
      desc: '',
      args: [],
    );
  }

  /// `No new notifications`
  String get noNewNotifications {
    return Intl.message(
      'No new notifications',
      name: 'noNewNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get notifGroupToday {
    return Intl.message('Today', name: 'notifGroupToday', desc: '', args: []);
  }

  /// `Yesterday`
  String get notifGroupYesterday {
    return Intl.message(
      'Yesterday',
      name: 'notifGroupYesterday',
      desc: '',
      args: [],
    );
  }

  /// `Last 7 days`
  String get notifGroupLastWeek {
    return Intl.message(
      'Last 7 days',
      name: 'notifGroupLastWeek',
      desc: '',
      args: [],
    );
  }

  /// `Earlier`
  String get notifGroupEarlier {
    return Intl.message(
      'Earlier',
      name: 'notifGroupEarlier',
      desc: '',
      args: [],
    );
  }

  /// `Code resent to email`
  String get codeResentToEmail {
    return Intl.message(
      'Code resent to email',
      name: 'codeResentToEmail',
      desc: '',
      args: [],
    );
  }

  /// `Enter\ncode`
  String get enterCodeTitle {
    return Intl.message(
      'Enter\ncode',
      name: 'enterCodeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your password has been changed successfully`
  String get passwordChangedSuccess {
    return Intl.message(
      'Your password has been changed successfully',
      name: 'passwordChangedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Enter\nnew password`
  String get enterNewPasswordTitle {
    return Intl.message(
      'Enter\nnew password',
      name: 'enterNewPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Remember password? `
  String get rememberPassword {
    return Intl.message(
      'Remember password? ',
      name: 'rememberPassword',
      desc: '',
      args: [],
    );
  }

  /// `Forgot\npassword?`
  String get forgotPasswordTitle {
    return Intl.message(
      'Forgot\npassword?',
      name: 'forgotPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Reset`
  String get resetButton {
    return Intl.message('Reset', name: 'resetButton', desc: '', args: []);
  }

  /// `We'll send a verification code to your email!`
  String get sendCodeToEmailHint {
    return Intl.message(
      'We\'ll send a verification code to your email!',
      name: 'sendCodeToEmailHint',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get descriptionLabel {
    return Intl.message(
      'Description',
      name: 'descriptionLabel',
      desc: '',
      args: [],
    );
  }

  /// `Application`
  String get applicationLabel {
    return Intl.message(
      'Application',
      name: 'applicationLabel',
      desc: '',
      args: [],
    );
  }

  /// `Composition`
  String get compositionLabel {
    return Intl.message(
      'Composition',
      name: 'compositionLabel',
      desc: '',
      args: [],
    );
  }

  /// `Where to buy?`
  String get whereToBuyLabel {
    return Intl.message(
      'Where to buy?',
      name: 'whereToBuyLabel',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get countryLabel {
    return Intl.message('Country', name: 'countryLabel', desc: '', args: []);
  }

  /// `Add to care`
  String get addToCareButton {
    return Intl.message(
      'Add to care',
      name: 'addToCareButton',
      desc: '',
      args: [],
    );
  }

  /// `No description`
  String get noDescription {
    return Intl.message(
      'No description',
      name: 'noDescription',
      desc: '',
      args: [],
    );
  }

  /// `No application info`
  String get noApplicationInfo {
    return Intl.message(
      'No application info',
      name: 'noApplicationInfo',
      desc: '',
      args: [],
    );
  }

  /// `No composition info`
  String get noCompositionInfo {
    return Intl.message(
      'No composition info',
      name: 'noCompositionInfo',
      desc: '',
      args: [],
    );
  }

  /// `Unfortunately, no store links yet.`
  String get noStoreLinks {
    return Intl.message(
      'Unfortunately, no store links yet.',
      name: 'noStoreLinks',
      desc: '',
      args: [],
    );
  }

  /// `Failed to open link`
  String get failedToOpenLink {
    return Intl.message(
      'Failed to open link',
      name: 'failedToOpenLink',
      desc: '',
      args: [],
    );
  }

  /// `Log in to add to favorites`
  String get loginToFavorite {
    return Intl.message(
      'Log in to add to favorites',
      name: 'loginToFavorite',
      desc: '',
      args: [],
    );
  }

  /// `No description available.`
  String get noBrandDescription {
    return Intl.message(
      'No description available.',
      name: 'noBrandDescription',
      desc: '',
      args: [],
    );
  }

  /// `For you`
  String get forYouSection {
    return Intl.message('For you', name: 'forYouSection', desc: '', args: []);
  }

  /// `You might like`
  String get youMightLike {
    return Intl.message(
      'You might like',
      name: 'youMightLike',
      desc: '',
      args: [],
    );
  }

  /// `Helped many`
  String get topProductsSection {
    return Intl.message(
      'Helped many',
      name: 'topProductsSection',
      desc: '',
      args: [],
    );
  }

  /// `Your best products`
  String get yourBestProducts {
    return Intl.message(
      'Your best products',
      name: 'yourBestProducts',
      desc: '',
      args: [],
    );
  }

  /// `Please log in`
  String get pleaseLogin {
    return Intl.message(
      'Please log in',
      name: 'pleaseLogin',
      desc: '',
      args: [],
    );
  }

  /// `Products not found`
  String get productsNotFound {
    return Intl.message(
      'Products not found',
      name: 'productsNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Recommendations`
  String get recommendationsTitle {
    return Intl.message(
      'Recommendations',
      name: 'recommendationsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Saving...`
  String get savingLabel {
    return Intl.message('Saving...', name: 'savingLabel', desc: '', args: []);
  }

  /// `Get plan`
  String get getPlanButton {
    return Intl.message('Get plan', name: 'getPlanButton', desc: '', args: []);
  }

  /// `Required step`
  String get requiredStep {
    return Intl.message(
      'Required step',
      name: 'requiredStep',
      desc: '',
      args: [],
    );
  }

  /// `Optional step`
  String get optionalStep {
    return Intl.message(
      'Optional step',
      name: 'optionalStep',
      desc: '',
      args: [],
    );
  }

  /// `Multiple allowed`
  String get multipleAllowed {
    return Intl.message(
      'Multiple allowed',
      name: 'multipleAllowed',
      desc: '',
      args: [],
    );
  }

  /// `Only one`
  String get onlyOne {
    return Intl.message('Only one', name: 'onlyOne', desc: '', args: []);
  }

  /// `Price`
  String get priceLabel {
    return Intl.message('Price', name: 'priceLabel', desc: '', args: []);
  }

  /// `Rating`
  String get ratingLabel {
    return Intl.message('Rating', name: 'ratingLabel', desc: '', args: []);
  }

  /// `Ascending`
  String get sortAscending {
    return Intl.message('Ascending', name: 'sortAscending', desc: '', args: []);
  }

  /// `Descending`
  String get sortDescending {
    return Intl.message(
      'Descending',
      name: 'sortDescending',
      desc: '',
      args: [],
    );
  }

  /// `Newest first`
  String get sortNewestFirst {
    return Intl.message(
      'Newest first',
      name: 'sortNewestFirst',
      desc: '',
      args: [],
    );
  }

  /// `My reviews`
  String get myReviewsTitle {
    return Intl.message(
      'My reviews',
      name: 'myReviewsTitle',
      desc: '',
      args: [],
    );
  }

  /// `You have no reviews yet`
  String get noReviewsYetPersonal {
    return Intl.message(
      'You have no reviews yet',
      name: 'noReviewsYetPersonal',
      desc: '',
      args: [],
    );
  }

  /// `Review updated successfully`
  String get reviewUpdatedSuccess {
    return Intl.message(
      'Review updated successfully',
      name: 'reviewUpdatedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Edit review`
  String get editReviewTitle {
    return Intl.message(
      'Edit review',
      name: 'editReviewTitle',
      desc: '',
      args: [],
    );
  }

  /// `Uploading new photos will replace all existing ones. Leave empty to keep current.`
  String get editPhotoWarning {
    return Intl.message(
      'Uploading new photos will replace all existing ones. Leave empty to keep current.',
      name: 'editPhotoWarning',
      desc: '',
      args: [],
    );
  }

  /// `Save changes`
  String get saveChangesButton {
    return Intl.message(
      'Save changes',
      name: 'saveChangesButton',
      desc: '',
      args: [],
    );
  }

  /// `Go to product`
  String get goToProductButton {
    return Intl.message(
      'Go to product',
      name: 'goToProductButton',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get editButton {
    return Intl.message('Edit', name: 'editButton', desc: '', args: []);
  }

  /// `View`
  String get viewButton {
    return Intl.message('View', name: 'viewButton', desc: '', args: []);
  }

  /// `Delete this review?`
  String get deleteReviewTitle {
    return Intl.message(
      'Delete this review?',
      name: 'deleteReviewTitle',
      desc: '',
      args: [],
    );
  }

  /// `This action cannot be undone.`
  String get deleteReviewConfirmation {
    return Intl.message(
      'This action cannot be undone.',
      name: 'deleteReviewConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Morning care`
  String get morningCareLabel {
    return Intl.message(
      'Morning care',
      name: 'morningCareLabel',
      desc: '',
      args: [],
    );
  }

  /// `Evening care`
  String get eveningCareLabel {
    return Intl.message(
      'Evening care',
      name: 'eveningCareLabel',
      desc: '',
      args: [],
    );
  }

  /// `Additional`
  String get additionalCareLabel {
    return Intl.message(
      'Additional',
      name: 'additionalCareLabel',
      desc: '',
      args: [],
    );
  }

  /// `Your care plan is empty`
  String get carePlanEmpty {
    return Intl.message(
      'Your care plan is empty',
      name: 'carePlanEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Go to the scanning section to find suitable cosmetics.`
  String get goToScanSection {
    return Intl.message(
      'Go to the scanning section to find suitable cosmetics.',
      name: 'goToScanSection',
      desc: '',
      args: [],
    );
  }

  /// `Select care`
  String get selectCareButton {
    return Intl.message(
      'Select care',
      name: 'selectCareButton',
      desc: '',
      args: [],
    );
  }

  /// `Tip`
  String get tipLabel {
    return Intl.message('Tip', name: 'tipLabel', desc: '', args: []);
  }

  /// `Don't forget to care for your skin!`
  String get skinCareReminder {
    return Intl.message(
      'Don\'t forget to care for your skin!',
      name: 'skinCareReminder',
      desc: '',
      args: [],
    );
  }

  /// `Tips`
  String get tipsLabel {
    return Intl.message('Tips', name: 'tipsLabel', desc: '', args: []);
  }

  /// `Recommended products`
  String get recommendedProducts {
    return Intl.message(
      'Recommended products',
      name: 'recommendedProducts',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get searchLabel {
    return Intl.message('Search', name: 'searchLabel', desc: '', args: []);
  }

  /// `Nothing found!`
  String get nothingFound {
    return Intl.message(
      'Nothing found!',
      name: 'nothingFound',
      desc: '',
      args: [],
    );
  }

  /// `Loading products...`
  String get loadingProducts {
    return Intl.message(
      'Loading products...',
      name: 'loadingProducts',
      desc: '',
      args: [],
    );
  }

  /// `Filters`
  String get filtersTitle {
    return Intl.message('Filters', name: 'filtersTitle', desc: '', args: []);
  }

  /// `Skin type`
  String get skinTypeLabel {
    return Intl.message('Skin type', name: 'skinTypeLabel', desc: '', args: []);
  }

  /// `Only popular`
  String get onlyPopular {
    return Intl.message(
      'Only popular',
      name: 'onlyPopular',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get applyButton {
    return Intl.message('Apply', name: 'applyButton', desc: '', args: []);
  }

  /// `Any`
  String get anyOption {
    return Intl.message('Any', name: 'anyOption', desc: '', args: []);
  }

  /// `Your metrics`
  String get overallStatisticsTitle {
    return Intl.message(
      'Your metrics',
      name: 'overallStatisticsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Care execution`
  String get careExecutionTitle {
    return Intl.message(
      'Care execution',
      name: 'careExecutionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Activity by month`
  String get activityByMonthTitle {
    return Intl.message(
      'Activity by month',
      name: 'activityByMonthTitle',
      desc: '',
      args: [],
    );
  }

  /// `Care composition`
  String get careCompositionTitle {
    return Intl.message(
      'Care composition',
      name: 'careCompositionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Skin progress`
  String get skinProgressTitle {
    return Intl.message(
      'Skin progress',
      name: 'skinProgressTitle',
      desc: '',
      args: [],
    );
  }

  /// `Support`
  String get supportSection {
    return Intl.message('Support', name: 'supportSection', desc: '', args: []);
  }

  /// `Help`
  String get helpTitle {
    return Intl.message('Help', name: 'helpTitle', desc: '', args: []);
  }

  /// `Privacy policy`
  String get privacyPolicyTitle {
    return Intl.message(
      'Privacy policy',
      name: 'privacyPolicyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Contact us`
  String get contactUsTitle {
    return Intl.message(
      'Contact us',
      name: 'contactUsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Start a series today!`
  String get startSeriesMessage {
    return Intl.message(
      'Start a series today!',
      name: 'startSeriesMessage',
      desc: '',
      args: [],
    );
  }

  /// `Series`
  String get seriesLabel {
    return Intl.message('Series', name: 'seriesLabel', desc: '', args: []);
  }

  /// `Execution for 30 days`
  String get executionFor30Days {
    return Intl.message(
      'Execution for 30 days',
      name: 'executionFor30Days',
      desc: '',
      args: [],
    );
  }

  /// `No data`
  String get noDataLabel {
    return Intl.message('No data', name: 'noDataLabel', desc: '', args: []);
  }

  /// `FAQ`
  String get faqTitle {
    return Intl.message('FAQ', name: 'faqTitle', desc: '', args: []);
  }

  /// `Ask your question`
  String get askQuestionButton {
    return Intl.message(
      'Ask your question',
      name: 'askQuestionButton',
      desc: '',
      args: [],
    );
  }

  /// `If you didn't find an answer to your question, write to us directly.`
  String get notFoundAnswerText {
    return Intl.message(
      'If you didn\'t find an answer to your question, write to us directly.',
      name: 'notFoundAnswerText',
      desc: '',
      args: [],
    );
  }

  /// `Question category`
  String get questionCategoryLabel {
    return Intl.message(
      'Question category',
      name: 'questionCategoryLabel',
      desc: '',
      args: [],
    );
  }

  /// `Select category`
  String get selectCategoryHint {
    return Intl.message(
      'Select category',
      name: 'selectCategoryHint',
      desc: '',
      args: [],
    );
  }

  /// `Message`
  String get messageLabel {
    return Intl.message('Message', name: 'messageLabel', desc: '', args: []);
  }

  /// `Enter message`
  String get enterMessageHint {
    return Intl.message(
      'Enter message',
      name: 'enterMessageHint',
      desc: '',
      args: [],
    );
  }

  /// `Send question`
  String get sendQuestionButton {
    return Intl.message(
      'Send question',
      name: 'sendQuestionButton',
      desc: '',
      args: [],
    );
  }

  /// `Your question has been sent! We will reply soon.`
  String get questionSentMessage {
    return Intl.message(
      'Your question has been sent! We will reply soon.',
      name: 'questionSentMessage',
      desc: '',
      args: [],
    );
  }

  /// `Russian`
  String get russianLanguage {
    return Intl.message('Russian', name: 'russianLanguage', desc: '', args: []);
  }

  /// `Language`
  String get languageTitle {
    return Intl.message('Language', name: 'languageTitle', desc: '', args: []);
  }

  /// `Total scans`
  String get totalScansLabel {
    return Intl.message(
      'Total scans',
      name: 'totalScansLabel',
      desc: '',
      args: [],
    );
  }

  /// `This month`
  String get thisMonthLabel {
    return Intl.message(
      'This month',
      name: 'thisMonthLabel',
      desc: '',
      args: [],
    );
  }

  /// `Days series`
  String get daysSeriesLabel {
    return Intl.message(
      'Days series',
      name: 'daysSeriesLabel',
      desc: '',
      args: [],
    );
  }

  /// `Best series`
  String get bestSeriesLabel {
    return Intl.message(
      'Best series',
      name: 'bestSeriesLabel',
      desc: '',
      args: [],
    );
  }

  /// `days`
  String get daysLabel {
    return Intl.message('days', name: 'daysLabel', desc: '', args: []);
  }

  /// `Products in care`
  String get productsInCareLabel {
    return Intl.message(
      'Products in care',
      name: 'productsInCareLabel',
      desc: '',
      args: [],
    );
  }

  /// `Last 30 days`
  String get last30DaysLabel {
    return Intl.message(
      'Last 30 days',
      name: 'last30DaysLabel',
      desc: '',
      args: [],
    );
  }

  /// `Scans and care execution`
  String get scansAndCareTitle {
    return Intl.message(
      'Scans and care execution',
      name: 'scansAndCareTitle',
      desc: '',
      args: [],
    );
  }

  /// `Scans`
  String get scansLabel {
    return Intl.message('Scans', name: 'scansLabel', desc: '', args: []);
  }

  /// `Steps %`
  String get carePercentLabel {
    return Intl.message(
      'Steps %',
      name: 'carePercentLabel',
      desc: '',
      args: [],
    );
  }

  /// `Product categories`
  String get careCategories {
    return Intl.message(
      'Product categories',
      name: 'careCategories',
      desc: '',
      args: [],
    );
  }

  /// `Your care by types`
  String get careByTypes {
    return Intl.message(
      'Your care by types',
      name: 'careByTypes',
      desc: '',
      args: [],
    );
  }

  /// `Skin condition progress`
  String get skinProgressStats {
    return Intl.message(
      'Skin condition progress',
      name: 'skinProgressStats',
      desc: '',
      args: [],
    );
  }

  /// `Rating history`
  String get ratingHistory {
    return Intl.message(
      'Rating history',
      name: 'ratingHistory',
      desc: '',
      args: [],
    );
  }

  /// `Products: {count}`
  String productsCount(Object count) {
    return Intl.message(
      'Products: $count',
      name: 'productsCount',
      desc: 'Number of products',
      args: [count],
    );
  }

  /// `{completed}/{total} steps`
  String stepsProgress(Object completed, Object total) {
    return Intl.message(
      '$completed/$total steps',
      name: 'stepsProgress',
      desc: 'Steps progress',
      args: [completed, total],
    );
  }

  /// `Loading error: {message}`
  String loadingError(Object message) {
    return Intl.message(
      'Loading error: $message',
      name: 'loadingError',
      desc: 'Loading error with message',
      args: [message],
    );
  }

  /// `We sent a code to {email}`
  String resetCodeSentTo(String email) {
    return Intl.message(
      'We sent a code to $email',
      name: 'resetCodeSentTo',
      desc: 'Reset code sent to email',
      args: [email],
    );
  }

  /// `Step {stepNumber}: {categoryName}`
  String stepHeader(Object stepNumber, Object categoryName) {
    return Intl.message(
      'Step $stepNumber: $categoryName',
      name: 'stepHeader',
      desc: 'Step header with number and name',
      args: [stepNumber, categoryName],
    );
  }

  /// `{completed}/{total} done`
  String completedSteps(Object completed, Object total) {
    return Intl.message(
      '$completed/$total done',
      name: 'completedSteps',
      desc: 'Completed steps count',
      args: [completed, total],
    );
  }

  /// `Today: {temp}°C`
  String todayTemperature(Object temp) {
    return Intl.message(
      'Today: $temp°C',
      name: 'todayTemperature',
      desc: 'Today temperature',
      args: [temp],
    );
  }

  /// `{count} photos`
  String photoCount(Object count) {
    return Intl.message(
      '$count photos',
      name: 'photoCount',
      desc: 'Number of photos',
      args: [count],
    );
  }

  /// `{count} scans`
  String scanCountLabel(Object count) {
    return Intl.message(
      '$count scans',
      name: 'scanCountLabel',
      desc: 'Scan count label',
      args: [count],
    );
  }

  /// `{count} days in a row!`
  String daysInRow(Object count) {
    return Intl.message(
      '$count days in a row!',
      name: 'daysInRow',
      desc: 'Days in a row streak',
      args: [count],
    );
  }

  /// `Best result: {days} days`
  String bestResultDays(Object days) {
    return Intl.message(
      'Best result: $days days',
      name: 'bestResultDays',
      desc: 'Best result in days',
      args: [days],
    );
  }

  /// `{brand} • {volume} ml`
  String productVolumeMl(Object brand, Object volume) {
    return Intl.message(
      '$brand • $volume ml',
      name: 'productVolumeMl',
      desc: 'Product brand and volume in ml',
      args: [brand, volume],
    );
  }

  /// `Error: {error}`
  String searchError(Object error) {
    return Intl.message(
      'Error: $error',
      name: 'searchError',
      desc: 'Search error message',
      args: [error],
    );
  }

  /// `Scan history`
  String get historyScanningTitle {
    return Intl.message(
      'Scan history',
      name: 'historyScanningTitle',
      desc: '',
      args: [],
    );
  }

  /// `Score`
  String get scoreLabel {
    return Intl.message('Score', name: 'scoreLabel', desc: '', args: []);
  }

  /// `Your choice:`
  String get yourChoiceLabel {
    return Intl.message(
      'Your choice:',
      name: 'yourChoiceLabel',
      desc: '',
      args: [],
    );
  }

  /// `Strengths`
  String get strengthsLabel {
    return Intl.message(
      'Strengths',
      name: 'strengthsLabel',
      desc: '',
      args: [],
    );
  }

  /// `Areas of concern`
  String get concernsLabel {
    return Intl.message(
      'Areas of concern',
      name: 'concernsLabel',
      desc: '',
      args: [],
    );
  }

  /// `History is empty`
  String get historyEmpty {
    return Intl.message(
      'History is empty',
      name: 'historyEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Analysis results`
  String get analysisResultsTitle {
    return Intl.message(
      'Analysis results',
      name: 'analysisResultsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Overall score: `
  String get overallScoreLabel {
    return Intl.message(
      'Overall score: ',
      name: 'overallScoreLabel',
      desc: '',
      args: [],
    );
  }

  /// `Your skin is in excellent condition! Regular care will help maintain the result.`
  String get skinExcellentMessage {
    return Intl.message(
      'Your skin is in excellent condition! Regular care will help maintain the result.',
      name: 'skinExcellentMessage',
      desc: '',
      args: [],
    );
  }

  /// `Your skin needs attention. Check the recommendations below.`
  String get skinNeedsAttentionMessage {
    return Intl.message(
      'Your skin needs attention. Check the recommendations below.',
      name: 'skinNeedsAttentionMessage',
      desc: '',
      args: [],
    );
  }

  /// `Concern zones`
  String get concernZonesLabel {
    return Intl.message(
      'Concern zones',
      name: 'concernZonesLabel',
      desc: '',
      args: [],
    );
  }

  /// `Get care`
  String get getCareButton {
    return Intl.message('Get care', name: 'getCareButton', desc: '', args: []);
  }

  /// `Finish`
  String get finishButton {
    return Intl.message('Finish', name: 'finishButton', desc: '', args: []);
  }

  /// `Your Results`
  String get scanChoiceTitle {
    return Intl.message(
      'Your Results',
      name: 'scanChoiceTitle',
      desc: '',
      args: [],
    );
  }

  /// `What would you like to do?`
  String get scanChoiceQuestion {
    return Intl.message(
      'What would you like to do?',
      name: 'scanChoiceQuestion',
      desc: '',
      args: [],
    );
  }

  /// `Save as weekly scan`
  String get weeklyScanButton {
    return Intl.message(
      'Save as weekly scan',
      name: 'weeklyScanButton',
      desc: '',
      args: [],
    );
  }

  /// `Update care routine`
  String get newCareButton {
    return Intl.message(
      'Update care routine',
      name: 'newCareButton',
      desc: '',
      args: [],
    );
  }

  /// `Dry`
  String get skinTypeDry {
    return Intl.message('Dry', name: 'skinTypeDry', desc: '', args: []);
  }

  /// `Oily`
  String get skinTypeOily {
    return Intl.message('Oily', name: 'skinTypeOily', desc: '', args: []);
  }

  /// `Normal`
  String get skinTypeNormal {
    return Intl.message('Normal', name: 'skinTypeNormal', desc: '', args: []);
  }

  /// `Sensitive`
  String get skinTypeSensitive {
    return Intl.message(
      'Sensitive',
      name: 'skinTypeSensitive',
      desc: '',
      args: [],
    );
  }

  /// `Combination`
  String get skinTypeCombination {
    return Intl.message(
      'Combination',
      name: 'skinTypeCombination',
      desc: '',
      args: [],
    );
  }

  /// `Acne`
  String get issueAcne {
    return Intl.message('Acne', name: 'issueAcne', desc: '', args: []);
  }

  /// `Eye bags`
  String get issueBags {
    return Intl.message('Eye bags', name: 'issueBags', desc: '', args: []);
  }

  /// `Redness`
  String get issueRedness {
    return Intl.message('Redness', name: 'issueRedness', desc: '', args: []);
  }

  /// `Wrinkles`
  String get issueWrinkles {
    return Intl.message('Wrinkles', name: 'issueWrinkles', desc: '', args: []);
  }

  /// `Pigmentation`
  String get issuePigmentation {
    return Intl.message(
      'Pigmentation',
      name: 'issuePigmentation',
      desc: '',
      args: [],
    );
  }

  /// `Scars`
  String get issueScars {
    return Intl.message('Scars', name: 'issueScars', desc: '', args: []);
  }

  /// `Dark circles`
  String get issueDarkCircles {
    return Intl.message(
      'Dark circles',
      name: 'issueDarkCircles',
      desc: '',
      args: [],
    );
  }

  /// `Pores`
  String get issuePores {
    return Intl.message('Pores', name: 'issuePores', desc: '', args: []);
  }

  /// `Even tone`
  String get strengthEvenTone {
    return Intl.message(
      'Even tone',
      name: 'strengthEvenTone',
      desc: '',
      args: [],
    );
  }

  /// `Clear skin`
  String get strengthClearSkin {
    return Intl.message(
      'Clear skin',
      name: 'strengthClearSkin',
      desc: '',
      args: [],
    );
  }

  /// `Smooth texture`
  String get strengthSmoothTexture {
    return Intl.message(
      'Smooth texture',
      name: 'strengthSmoothTexture',
      desc: '',
      args: [],
    );
  }

  /// `Youthful skin`
  String get strengthYouthfulSkin {
    return Intl.message(
      'Youthful skin',
      name: 'strengthYouthfulSkin',
      desc: '',
      args: [],
    );
  }

  /// `Hydrated skin`
  String get strengthHydratedSkin {
    return Intl.message(
      'Hydrated skin',
      name: 'strengthHydratedSkin',
      desc: '',
      args: [],
    );
  }

  /// `Skin\nanalysis`
  String get analysisSkinTitle {
    return Intl.message(
      'Skin\nanalysis',
      name: 'analysisSkinTitle',
      desc: '',
      args: [],
    );
  }

  /// `Step 1`
  String get introStep1Title {
    return Intl.message('Step 1', name: 'introStep1Title', desc: '', args: []);
  }

  /// `Answer three simple questions.`
  String get introStep1Desc {
    return Intl.message(
      'Answer three simple questions.',
      name: 'introStep1Desc',
      desc: '',
      args: [],
    );
  }

  /// `Step 2`
  String get introStep2Title {
    return Intl.message('Step 2', name: 'introStep2Title', desc: '', args: []);
  }

  /// `Take a photo of your face for analysis.`
  String get introStep2Desc {
    return Intl.message(
      'Take a photo of your face for analysis.',
      name: 'introStep2Desc',
      desc: '',
      args: [],
    );
  }

  /// `Step 3`
  String get introStep3Title {
    return Intl.message('Step 3', name: 'introStep3Title', desc: '', args: []);
  }

  /// `Open the detailed report with a care plan.`
  String get introStep3Desc {
    return Intl.message(
      'Open the detailed report with a care plan.',
      name: 'introStep3Desc',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get forwardButton {
    return Intl.message('Next', name: 'forwardButton', desc: '', args: []);
  }

  /// `Next`
  String get nextButton {
    return Intl.message('Next', name: 'nextButton', desc: '', args: []);
  }

  /// `Select your gender`
  String get chooseSexTitle {
    return Intl.message(
      'Select your gender',
      name: 'chooseSexTitle',
      desc: '',
      args: [],
    );
  }

  /// `Enter your date of birth`
  String get chooseDateTitle {
    return Intl.message(
      'Enter your date of birth',
      name: 'chooseDateTitle',
      desc: '',
      args: [],
    );
  }

  /// `Prefer not to say`
  String get genderNotSpecify {
    return Intl.message(
      'Prefer not to say',
      name: 'genderNotSpecify',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueButton {
    return Intl.message('Continue', name: 'continueButton', desc: '', args: []);
  }

  /// `Your skin type`
  String get yourSkinTypeTitle {
    return Intl.message(
      'Your skin type',
      name: 'yourSkinTypeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Cannot determine`
  String get cannotDetermineButton {
    return Intl.message(
      'Cannot determine',
      name: 'cannotDetermineButton',
      desc: '',
      args: [],
    );
  }

  /// `Take photo`
  String get takePhotoButton {
    return Intl.message(
      'Take photo',
      name: 'takePhotoButton',
      desc: '',
      args: [],
    );
  }

  /// `Retake`
  String get retakePhotoButton {
    return Intl.message(
      'Retake',
      name: 'retakePhotoButton',
      desc: '',
      args: [],
    );
  }

  /// `Scan`
  String get scanButton {
    return Intl.message('Scan', name: 'scanButton', desc: '', args: []);
  }

  /// `Processing results...`
  String get processingResults {
    return Intl.message(
      'Processing results...',
      name: 'processingResults',
      desc: '',
      args: [],
    );
  }

  /// `Make sure skin is free of makeup and products`
  String get skinWithoutMakeupHint {
    return Intl.message(
      'Make sure skin is free of makeup and products',
      name: 'skinWithoutMakeupHint',
      desc: '',
      args: [],
    );
  }

  /// `File preparation error: {error}`
  String filePreparationError(Object error) {
    return Intl.message(
      'File preparation error: $error',
      name: 'filePreparationError',
      desc: 'File preparation error',
      args: [error],
    );
  }

  /// `Photo uploaded successfully!`
  String get photoUploadedSuccess {
    return Intl.message(
      'Photo uploaded successfully!',
      name: 'photoUploadedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Upload error`
  String get uploadError {
    return Intl.message(
      'Upload error',
      name: 'uploadError',
      desc: '',
      args: [],
    );
  }

  /// `How would you rate your skin condition now?`
  String get skinRatingQuestion {
    return Intl.message(
      'How would you rate your skin condition now?',
      name: 'skinRatingQuestion',
      desc: '',
      args: [],
    );
  }

  /// `Instruction not found`
  String get instructionNotFound {
    return Intl.message(
      'Instruction not found',
      name: 'instructionNotFound',
      desc: '',
      args: [],
    );
  }

  /// `pt`
  String get scorePointLabel {
    return Intl.message('pt', name: 'scorePointLabel', desc: '', args: []);
  }

  /// `Error: product ID not provided`
  String get productIdMissingError {
    return Intl.message(
      'Error: product ID not provided',
      name: 'productIdMissingError',
      desc: '',
      args: [],
    );
  }

  /// `Policy`
  String get policyTitle {
    return Intl.message('Policy', name: 'policyTitle', desc: '', args: []);
  }

  /// `Age`
  String get ageLabel {
    return Intl.message('Age', name: 'ageLabel', desc: '', args: []);
  }

  /// `Skin type guide`
  String get skinGuideTitle {
    return Intl.message(
      'Skin type guide',
      name: 'skinGuideTitle',
      desc: '',
      args: [],
    );
  }

  /// `Why does it matter?`
  String get whyImportantTitle {
    return Intl.message(
      'Why does it matter?',
      name: 'whyImportantTitle',
      desc: '',
      args: [],
    );
  }

  /// `Correctly identifying your skin type is 90% of skincare success. Our database has 8 categories: 4 base types and 4 conditions. Take the simple test below to find your profile.`
  String get skinGuideIntro {
    return Intl.message(
      'Correctly identifying your skin type is 90% of skincare success. Our database has 8 categories: 4 base types and 4 conditions. Take the simple test below to find your profile.',
      name: 'skinGuideIntro',
      desc: '',
      args: [],
    );
  }

  /// `How to determine your type?`
  String get howToDetermineTitle {
    return Intl.message(
      'How to determine your type?',
      name: 'howToDetermineTitle',
      desc: '',
      args: [],
    );
  }

  /// `Base skin types`
  String get baseTypesTitle {
    return Intl.message(
      'Base skin types',
      name: 'baseTypesTitle',
      desc: '',
      args: [],
    );
  }

  /// `Determined by genetics and doesn't change (except with age)`
  String get baseTypesSubtitle {
    return Intl.message(
      'Determined by genetics and doesn\'t change (except with age)',
      name: 'baseTypesSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Skin conditions`
  String get skinConditionsSection {
    return Intl.message(
      'Skin conditions',
      name: 'skinConditionsSection',
      desc: '',
      args: [],
    );
  }

  /// `Characteristics that any skin type can have and that can change`
  String get skinConditionsSubtitle {
    return Intl.message(
      'Characteristics that any skin type can have and that can change',
      name: 'skinConditionsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Tissue test (2 hours)`
  String get tissueTestTitle {
    return Intl.message(
      'Tissue test (2 hours)',
      name: 'tissueTestTitle',
      desc: '',
      args: [],
    );
  }

  /// `Wash your face with a gentle cleanser. Do not use scrubs.`
  String get tissueTestStep1 {
    return Intl.message(
      'Wash your face with a gentle cleanser. Do not use scrubs.',
      name: 'tissueTestStep1',
      desc: '',
      args: [],
    );
  }

  /// `Do not apply cream or toner. Leave skin bare for 2 hours.`
  String get tissueTestStep2 {
    return Intl.message(
      'Do not apply cream or toner. Leave skin bare for 2 hours.',
      name: 'tissueTestStep2',
      desc: '',
      args: [],
    );
  }

  /// `Press a thin tissue to your face. Press on forehead, nose, chin, and cheeks.`
  String get tissueTestStep3 {
    return Intl.message(
      'Press a thin tissue to your face. Press on forehead, nose, chin, and cheeks.',
      name: 'tissueTestStep3',
      desc: '',
      args: [],
    );
  }

  /// `Evaluate the result using the descriptions below.`
  String get tissueTestStep4 {
    return Intl.message(
      'Evaluate the result using the descriptions below.',
      name: 'tissueTestStep4',
      desc: '',
      args: [],
    );
  }

  /// `How to tell?`
  String get howToKnowLabel {
    return Intl.message(
      'How to tell?',
      name: 'howToKnowLabel',
      desc: '',
      args: [],
    );
  }

  /// `Photo not found`
  String get photoNotFound {
    return Intl.message(
      'Photo not found',
      name: 'photoNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Normal`
  String get skinNormalTitle {
    return Intl.message('Normal', name: 'skinNormalTitle', desc: '', args: []);
  }

  /// `Balance and comfort`
  String get skinNormalShort {
    return Intl.message(
      'Balance and comfort',
      name: 'skinNormalShort',
      desc: '',
      args: [],
    );
  }

  /// `A rare and balanced type. Skin is neither too oily nor too dry.`
  String get skinNormalDesc {
    return Intl.message(
      'A rare and balanced type. Skin is neither too oily nor too dry.',
      name: 'skinNormalDesc',
      desc: '',
      args: [],
    );
  }

  /// `Tissue is clean or has barely visible traces of oil.`
  String get skinNormalSign1 {
    return Intl.message(
      'Tissue is clean or has barely visible traces of oil.',
      name: 'skinNormalSign1',
      desc: '',
      args: [],
    );
  }

  /// `Pores are small and barely noticeable.`
  String get skinNormalSign2 {
    return Intl.message(
      'Pores are small and barely noticeable.',
      name: 'skinNormalSign2',
      desc: '',
      args: [],
    );
  }

  /// `No tightness after washing.`
  String get skinNormalSign3 {
    return Intl.message(
      'No tightness after washing.',
      name: 'skinNormalSign3',
      desc: '',
      args: [],
    );
  }

  /// `Oily shine appears rarely, usually only in strong heat.`
  String get skinNormalSign4 {
    return Intl.message(
      'Oily shine appears rarely, usually only in strong heat.',
      name: 'skinNormalSign4',
      desc: '',
      args: [],
    );
  }

  /// `Breakouts are extremely rare.`
  String get skinNormalSign5 {
    return Intl.message(
      'Breakouts are extremely rare.',
      name: 'skinNormalSign5',
      desc: '',
      args: [],
    );
  }

  /// `Dry`
  String get skinDryTitle {
    return Intl.message('Dry', name: 'skinDryTitle', desc: '', args: []);
  }

  /// `Thin and matte`
  String get skinDryShort {
    return Intl.message(
      'Thin and matte',
      name: 'skinDryShort',
      desc: '',
      args: [],
    );
  }

  /// `Skin lacks lipids (oil). It is thin, matte, and delicate but prone to early aging.`
  String get skinDryDesc {
    return Intl.message(
      'Skin lacks lipids (oil). It is thin, matte, and delicate but prone to early aging.',
      name: 'skinDryDesc',
      desc: '',
      args: [],
    );
  }

  /// `Tissue is completely clean, no oil anywhere.`
  String get skinDrySign1 {
    return Intl.message(
      'Tissue is completely clean, no oil anywhere.',
      name: 'skinDrySign1',
      desc: '',
      args: [],
    );
  }

  /// `Pores are virtually invisible.`
  String get skinDrySign2 {
    return Intl.message(
      'Pores are virtually invisible.',
      name: 'skinDrySign2',
      desc: '',
      args: [],
    );
  }

  /// `Strong tightness felt after washing.`
  String get skinDrySign3 {
    return Intl.message(
      'Strong tightness felt after washing.',
      name: 'skinDrySign3',
      desc: '',
      args: [],
    );
  }

  /// `Skin is matte and dull, lacking natural radiance.`
  String get skinDrySign4 {
    return Intl.message(
      'Skin is matte and dull, lacking natural radiance.',
      name: 'skinDrySign4',
      desc: '',
      args: [],
    );
  }

  /// `Flaking often occurs, especially on the nose and cheeks.`
  String get skinDrySign5 {
    return Intl.message(
      'Flaking often occurs, especially on the nose and cheeks.',
      name: 'skinDrySign5',
      desc: '',
      args: [],
    );
  }

  /// `Oily`
  String get skinOilyTitle {
    return Intl.message('Oily', name: 'skinOilyTitle', desc: '', args: []);
  }

  /// `Dense and shiny`
  String get skinOilyShort {
    return Intl.message(
      'Dense and shiny',
      name: 'skinOilyShort',
      desc: '',
      args: [],
    );
  }

  /// `Sebaceous glands are overactive. Skin is dense but ages more slowly.`
  String get skinOilyDesc {
    return Intl.message(
      'Sebaceous glands are overactive. Skin is dense but ages more slowly.',
      name: 'skinOilyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Tissue absorbed oil in all zones (forehead, nose, chin, cheeks).`
  String get skinOilySign1 {
    return Intl.message(
      'Tissue absorbed oil in all zones (forehead, nose, chin, cheeks).',
      name: 'skinOilySign1',
      desc: '',
      args: [],
    );
  }

  /// `Pores are enlarged and clearly visible (orange peel effect).`
  String get skinOilySign2 {
    return Intl.message(
      'Pores are enlarged and clearly visible (orange peel effect).',
      name: 'skinOilySign2',
      desc: '',
      args: [],
    );
  }

  /// `Face starts to shine within an hour of washing.`
  String get skinOilySign3 {
    return Intl.message(
      'Face starts to shine within an hour of washing.',
      name: 'skinOilySign3',
      desc: '',
      args: [],
    );
  }

  /// `Makeup slides during the day.`
  String get skinOilySign4 {
    return Intl.message(
      'Makeup slides during the day.',
      name: 'skinOilySign4',
      desc: '',
      args: [],
    );
  }

  /// `Prone to blackheads and frequent breakouts.`
  String get skinOilySign5 {
    return Intl.message(
      'Prone to blackheads and frequent breakouts.',
      name: 'skinOilySign5',
      desc: '',
      args: [],
    );
  }

  /// `Combination`
  String get skinComboTitle {
    return Intl.message(
      'Combination',
      name: 'skinComboTitle',
      desc: '',
      args: [],
    );
  }

  /// `Oily T-zone`
  String get skinComboShort {
    return Intl.message(
      'Oily T-zone',
      name: 'skinComboShort',
      desc: '',
      args: [],
    );
  }

  /// `The most common type. Combines areas of oily and normal/dry skin.`
  String get skinComboDesc {
    return Intl.message(
      'The most common type. Combines areas of oily and normal/dry skin.',
      name: 'skinComboDesc',
      desc: '',
      args: [],
    );
  }

  /// `Oily marks on tissue only in the T-zone (forehead, nose, chin).`
  String get skinComboSign1 {
    return Intl.message(
      'Oily marks on tissue only in the T-zone (forehead, nose, chin).',
      name: 'skinComboSign1',
      desc: '',
      args: [],
    );
  }

  /// `Cheeks remain dry or normal (tissue is clean).`
  String get skinComboSign2 {
    return Intl.message(
      'Cheeks remain dry or normal (tissue is clean).',
      name: 'skinComboSign2',
      desc: '',
      args: [],
    );
  }

  /// `Pores enlarged only near the nose and on the forehead.`
  String get skinComboSign3 {
    return Intl.message(
      'Pores enlarged only near the nose and on the forehead.',
      name: 'skinComboSign3',
      desc: '',
      args: [],
    );
  }

  /// `In summer skin is closer to oily, in winter — to dry.`
  String get skinComboSign4 {
    return Intl.message(
      'In summer skin is closer to oily, in winter — to dry.',
      name: 'skinComboSign4',
      desc: '',
      args: [],
    );
  }

  /// `Sensitive`
  String get skinSensitiveTitle {
    return Intl.message(
      'Sensitive',
      name: 'skinSensitiveTitle',
      desc: '',
      args: [],
    );
  }

  /// `Reactive, prone to redness`
  String get skinSensitiveShort {
    return Intl.message(
      'Reactive, prone to redness',
      name: 'skinSensitiveShort',
      desc: '',
      args: [],
    );
  }

  /// `A reactive condition. Skin reacts strongly to external irritants.`
  String get skinSensitiveDesc {
    return Intl.message(
      'A reactive condition. Skin reacts strongly to external irritants.',
      name: 'skinSensitiveDesc',
      desc: '',
      args: [],
    );
  }

  /// `Redness from wind, cold, sun, or new cosmetics.`
  String get skinSensitiveSign1 {
    return Intl.message(
      'Redness from wind, cold, sun, or new cosmetics.',
      name: 'skinSensitiveSign1',
      desc: '',
      args: [],
    );
  }

  /// `Burning, itching, or tingling sensation after washing.`
  String get skinSensitiveSign2 {
    return Intl.message(
      'Burning, itching, or tingling sensation after washing.',
      name: 'skinSensitiveSign2',
      desc: '',
      args: [],
    );
  }

  /// `Vascular network (couperose) often visible.`
  String get skinSensitiveSign3 {
    return Intl.message(
      'Vascular network (couperose) often visible.',
      name: 'skinSensitiveSign3',
      desc: '',
      args: [],
    );
  }

  /// `Skin is thin and easily flushes at touch.`
  String get skinSensitiveSign4 {
    return Intl.message(
      'Skin is thin and easily flushes at touch.',
      name: 'skinSensitiveSign4',
      desc: '',
      args: [],
    );
  }

  /// `Dehydrated`
  String get skinDehydratedTitle {
    return Intl.message(
      'Dehydrated',
      name: 'skinDehydratedTitle',
      desc: '',
      args: [],
    );
  }

  /// `Moisture-lacking`
  String get skinDehydratedShort {
    return Intl.message(
      'Moisture-lacking',
      name: 'skinDehydratedShort',
      desc: '',
      args: [],
    );
  }

  /// `A temporary state of moisture (water) deficiency. Can occur even in oily skin.`
  String get skinDehydratedDesc {
    return Intl.message(
      'A temporary state of moisture (water) deficiency. Can occur even in oily skin.',
      name: 'skinDehydratedDesc',
      desc: '',
      args: [],
    );
  }

  /// `Tightness feeling even if face is shiny with oil.`
  String get skinDehydratedSign1 {
    return Intl.message(
      'Tightness feeling even if face is shiny with oil.',
      name: 'skinDehydratedSign1',
      desc: '',
      args: [],
    );
  }

  /// `Fine lines with active expressions that disappear after moisturizer.`
  String get skinDehydratedSign2 {
    return Intl.message(
      'Fine lines with active expressions that disappear after moisturizer.',
      name: 'skinDehydratedSign2',
      desc: '',
      args: [],
    );
  }

  /// `Dull, grayish complexion.`
  String get skinDehydratedSign3 {
    return Intl.message(
      'Dull, grayish complexion.',
      name: 'skinDehydratedSign3',
      desc: '',
      args: [],
    );
  }

  /// `Skin feels rough, foundation applies unevenly.`
  String get skinDehydratedSign4 {
    return Intl.message(
      'Skin feels rough, foundation applies unevenly.',
      name: 'skinDehydratedSign4',
      desc: '',
      args: [],
    );
  }

  /// `Problematic`
  String get skinProblematicTitle {
    return Intl.message(
      'Problematic',
      name: 'skinProblematicTitle',
      desc: '',
      args: [],
    );
  }

  /// `Acne and breakouts`
  String get skinProblematicShort {
    return Intl.message(
      'Acne and breakouts',
      name: 'skinProblematicShort',
      desc: '',
      args: [],
    );
  }

  /// `Skin with chronic inflammatory processes (acne).`
  String get skinProblematicDesc {
    return Intl.message(
      'Skin with chronic inflammatory processes (acne).',
      name: 'skinProblematicDesc',
      desc: '',
      args: [],
    );
  }

  /// `Regular breakouts (pimples, blackheads, cysts).`
  String get skinProblematicSign1 {
    return Intl.message(
      'Regular breakouts (pimples, blackheads, cysts).',
      name: 'skinProblematicSign1',
      desc: '',
      args: [],
    );
  }

  /// `Post-acne (spots and scars after pimples).`
  String get skinProblematicSign2 {
    return Intl.message(
      'Post-acne (spots and scars after pimples).',
      name: 'skinProblematicSign2',
      desc: '',
      args: [],
    );
  }

  /// `Uneven skin texture.`
  String get skinProblematicSign3 {
    return Intl.message(
      'Uneven skin texture.',
      name: 'skinProblematicSign3',
      desc: '',
      args: [],
    );
  }

  /// `Often accompanied by excess oiliness.`
  String get skinProblematicSign4 {
    return Intl.message(
      'Often accompanied by excess oiliness.',
      name: 'skinProblematicSign4',
      desc: '',
      args: [],
    );
  }

  /// `Mature`
  String get skinMatureTitle {
    return Intl.message('Mature', name: 'skinMatureTitle', desc: '', args: []);
  }

  /// `Loss of firmness`
  String get skinMatureShort {
    return Intl.message(
      'Loss of firmness',
      name: 'skinMatureShort',
      desc: '',
      args: [],
    );
  }

  /// `Age-related changes due to reduced collagen and estrogen production.`
  String get skinMatureDesc {
    return Intl.message(
      'Age-related changes due to reduced collagen and estrogen production.',
      name: 'skinMatureDesc',
      desc: '',
      args: [],
    );
  }

  /// `Reduced firmness (turgor), sagging facial contours.`
  String get skinMatureSign1 {
    return Intl.message(
      'Reduced firmness (turgor), sagging facial contours.',
      name: 'skinMatureSign1',
      desc: '',
      args: [],
    );
  }

  /// `Deep and expression wrinkles.`
  String get skinMatureSign2 {
    return Intl.message(
      'Deep and expression wrinkles.',
      name: 'skinMatureSign2',
      desc: '',
      args: [],
    );
  }

  /// `Appearance of age spots.`
  String get skinMatureSign3 {
    return Intl.message(
      'Appearance of age spots.',
      name: 'skinMatureSign3',
      desc: '',
      args: [],
    );
  }

  /// `Skin becomes drier and thinner with age.`
  String get skinMatureSign4 {
    return Intl.message(
      'Skin becomes drier and thinner with age.',
      name: 'skinMatureSign4',
      desc: '',
      args: [],
    );
  }

  /// `Technical problem`
  String get faqTechProblem {
    return Intl.message(
      'Technical problem',
      name: 'faqTechProblem',
      desc: '',
      args: [],
    );
  }

  /// `Error in the application data`
  String get faqCompositionError {
    return Intl.message(
      'Error in the application data',
      name: 'faqCompositionError',
      desc: '',
      args: [],
    );
  }

  /// `Improvement suggestion`
  String get faqImprovementSuggestion {
    return Intl.message(
      'Improvement suggestion',
      name: 'faqImprovementSuggestion',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get faqOther {
    return Intl.message('Other', name: 'faqOther', desc: '', args: []);
  }

  /// `Select a category`
  String get faqCategoryValidator {
    return Intl.message(
      'Select a category',
      name: 'faqCategoryValidator',
      desc: '',
      args: [],
    );
  }

  /// `How does the app determine exactly what my skin needs, and why should I trust these recommendations?`
  String get faqQ1 {
    return Intl.message(
      'How does the app determine exactly what my skin needs, and why should I trust these recommendations?',
      name: 'faqQ1',
      desc: '',
      args: [],
    );
  }

  /// `We go beyond simply matching products to a 'skin type.' Our algorithm analyzes three layers of data: global dermatological standards, your personal skin dynamics, and specific product formulations. If the AI detects redness or inflammation, it doesn't just suggest a generic 'acne cream'; it scans our database for products with clinically proven concentrations of niacinamide, centella, or salicylic acid. We rely on ingredient chemistry rather than brand marketing promises.`
  String get faqA1 {
    return Intl.message(
      'We go beyond simply matching products to a \'skin type.\' Our algorithm analyzes three layers of data: global dermatological standards, your personal skin dynamics, and specific product formulations. If the AI detects redness or inflammation, it doesn\'t just suggest a generic \'acne cream\'; it scans our database for products with clinically proven concentrations of niacinamide, centella, or salicylic acid. We rely on ingredient chemistry rather than brand marketing promises.',
      name: 'faqA1',
      desc: '',
      args: [],
    );
  }

  /// `Does the app account for the female cycle or the specific needs of male skin?`
  String get faqQ2 {
    return Intl.message(
      'Does the app account for the female cycle or the specific needs of male skin?',
      name: 'faqQ2',
      desc: '',
      args: [],
    );
  }

  /// `Yes, this is one of our core features. For women: We understand that skin becomes more prone to oiliness and breakouts during certain phases of the cycle. During these periods, the system automatically increases the 'weight' of soothing and sebum-regulating ingredients in your recommendations. For men: We take into account that male skin is typically thicker and frequently irritated by shaving. Therefore, the focus shifts toward restoring the protective barrier and deep hydration (panthenol, aloe).`
  String get faqA2 {
    return Intl.message(
      'Yes, this is one of our core features. For women: We understand that skin becomes more prone to oiliness and breakouts during certain phases of the cycle. During these periods, the system automatically increases the \'weight\' of soothing and sebum-regulating ingredients in your recommendations. For men: We take into account that male skin is typically thicker and frequently irritated by shaving. Therefore, the focus shifts toward restoring the protective barrier and deep hydration (panthenol, aloe).',
      name: 'faqA2',
      desc: '',
      args: [],
    );
  }

  /// `How will this app help me stop buying unnecessary skincare products?`
  String get faqQ3 {
    return Intl.message(
      'How will this app help me stop buying unnecessary skincare products?',
      name: 'faqQ3',
      desc: '',
      args: [],
    );
  }

  /// `Our goal is 'skinimalism.' We teach you how active ingredients work. Instead of five products with similar effects, the app helps you build a 'basic wardrobe' of 3–4 products that truly address your skin's needs. We analyze formulations for duplicating or conflicting components, ensuring you invest in results rather than marketing hype.`
  String get faqA3 {
    return Intl.message(
      'Our goal is \'skinimalism.\' We teach you how active ingredients work. Instead of five products with similar effects, the app helps you build a \'basic wardrobe\' of 3–4 products that truly address your skin\'s needs. We analyze formulations for duplicating or conflicting components, ensuring you invest in results rather than marketing hype.',
      name: 'faqA3',
      desc: '',
      args: [],
    );
  }

  /// `Why should I log my routine in the tracker every day?`
  String get faqQ4 {
    return Intl.message(
      'Why should I log my routine in the tracker every day?',
      name: 'faqQ4',
      desc: '',
      args: [],
    );
  }

  /// `Your skin is a living organ that changes based on weather, stress, and diet. Daily logging allows the algorithm to build your skin's 'personal curve.' After 2–3 weeks of tracking, the app can show you: 'Look, this routine has improved your skin by 20%,' or conversely, warn you that a current product is causing irritation and suggest a replacement.`
  String get faqA4 {
    return Intl.message(
      'Your skin is a living organ that changes based on weather, stress, and diet. Daily logging allows the algorithm to build your skin\'s \'personal curve.\' After 2–3 weeks of tracking, the app can show you: \'Look, this routine has improved your skin by 20%,\' or conversely, warn you that a current product is causing irritation and suggest a replacement.',
      name: 'faqA4',
      desc: '',
      args: [],
    );
  }

  /// `Do I need to be a chemistry expert to understand ingredients through the app?`
  String get faqQ5 {
    return Intl.message(
      'Do I need to be a chemistry expert to understand ingredients through the app?',
      name: 'faqQ5',
      desc: '',
      args: [],
    );
  }

  /// `Not at all. We handle the complex decoding of INCI lists for you. In the app, you will find educational articles explaining in simple terms why you shouldn't fear sulfates in wash-off products, how retinol works, and why SPF is necessary even on cloudy days. We provide you with the knowledge to confidently read the labels of any brand in a store.`
  String get faqA5 {
    return Intl.message(
      'Not at all. We handle the complex decoding of INCI lists for you. In the app, you will find educational articles explaining in simple terms why you shouldn\'t fear sulfates in wash-off products, how retinol works, and why SPF is necessary even on cloudy days. We provide you with the knowledge to confidently read the labels of any brand in a store.',
      name: 'faqA5',
      desc: '',
      args: [],
    );
  }

  /// `Can the app replace a visit to a dermatologist?`
  String get faqQ6 {
    return Intl.message(
      'Can the app replace a visit to a dermatologist?',
      name: 'faqQ6',
      desc: '',
      args: [],
    );
  }

  /// `Our app is a high-tech skincare assistant and educational platform, not a medical replacement. We help manage everyday skin conditions, such as mild acne, dryness, or age-related changes. However, if the algorithm detects signs of serious skin conditions, we will be the first to recommend seeing a professional. Our mission is prevention and expert-level daily care.`
  String get faqA6 {
    return Intl.message(
      'Our app is a high-tech skincare assistant and educational platform, not a medical replacement. We help manage everyday skin conditions, such as mild acne, dryness, or age-related changes. However, if the algorithm detects signs of serious skin conditions, we will be the first to recommend seeing a professional. Our mission is prevention and expert-level daily care.',
      name: 'faqA6',
      desc: '',
      args: [],
    );
  }

  /// `Enter a message`
  String get enterMessageError {
    return Intl.message(
      'Enter a message',
      name: 'enterMessageError',
      desc: '',
      args: [],
    );
  }

  /// `Uploading new photos will completely replace the old ones. Leave empty to keep the current photos.`
  String get photoReplaceHint {
    return Intl.message(
      'Uploading new photos will completely replace the old ones. Leave empty to keep the current photos.',
      name: 'photoReplaceHint',
      desc: '',
      args: [],
    );
  }

  /// `The care used`
  String get careHistory {
    return Intl.message(
      'The care used',
      name: 'careHistory',
      desc: '',
      args: [],
    );
  }

  /// `Weekly scan completed!`
  String get weeklyScanDoneTitle {
    return Intl.message(
      'Weekly scan completed!',
      name: 'weeklyScanDoneTitle',
      desc: '',
      args: [],
    );
  }

  /// `Great job! Your progress has been saved and will help track your skin's condition.`
  String get weeklyScanDoneSubtitle {
    return Intl.message(
      'Great job! Your progress has been saved and will help track your skin\'s condition.',
      name: 'weeklyScanDoneSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Go to care`
  String get goToCareButton {
    return Intl.message(
      'Go to care',
      name: 'goToCareButton',
      desc: '',
      args: [],
    );
  }

  /// `Additional Information`
  String get skinDetailsTitle {
    return Intl.message(
      'Additional Information',
      name: 'skinDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Allergies`
  String get allergiesLabel {
    return Intl.message(
      'Allergies',
      name: 'allergiesLabel',
      desc: '',
      args: [],
    );
  }

  /// `Specify your allergies (if any)`
  String get allergiesHint {
    return Intl.message(
      'Specify your allergies (if any)',
      name: 'allergiesHint',
      desc: '',
      args: [],
    );
  }

  /// `Comment`
  String get commentLabel {
    return Intl.message('Comment', name: 'commentLabel', desc: '', args: []);
  }

  /// `Additional information about your skin`
  String get commentHint {
    return Intl.message(
      'Additional information about your skin',
      name: 'commentHint',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skipButton {
    return Intl.message('Skip', name: 'skipButton', desc: '', args: []);
  }

  /// `Message sent!`
  String get helpThankYouTitle {
    return Intl.message(
      'Message sent!',
      name: 'helpThankYouTitle',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for your message! We will send the answer to {email}.`
  String helpThankYouBody(String email) {
    return Intl.message(
      'Thank you for your message! We will send the answer to $email.',
      name: 'helpThankYouBody',
      desc: 'Thank you message with user email',
      args: [email],
    );
  }

  /// `Failed to send message. Please try again.`
  String get helpSendError {
    return Intl.message(
      'Failed to send message. Please try again.',
      name: 'helpSendError',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get okButton {
    return Intl.message('OK', name: 'okButton', desc: '', args: []);
  }

  /// `Products`
  String get productsLabel {
    return Intl.message('Products', name: 'productsLabel', desc: '', args: []);
  }

  /// `Address`
  String get addressLabel {
    return Intl.message('Address', name: 'addressLabel', desc: '', args: []);
  }

  /// `No products from this brand yet.`
  String get noBrandProducts {
    return Intl.message(
      'No products from this brand yet.',
      name: 'noBrandProducts',
      desc: '',
      args: [],
    );
  }

  /// `Rating saved successfully!`
  String get skinRatingSaved {
    return Intl.message(
      'Rating saved successfully!',
      name: 'skinRatingSaved',
      desc: '',
      args: [],
    );
  }

  /// `Active ingredient conflict`
  String get conflictDialogTitle {
    return Intl.message(
      'Active ingredient conflict',
      name: 'conflictDialogTitle',
      desc: '',
      args: [],
    );
  }

  /// `Find another product`
  String get findAnotherProduct {
    return Intl.message(
      'Find another product',
      name: 'findAnotherProduct',
      desc: '',
      args: [],
    );
  }

  /// `Remove conflicts and add`
  String get deleteConflictingAndAdd {
    return Intl.message(
      'Remove conflicts and add',
      name: 'deleteConflictingAndAdd',
      desc: '',
      args: [],
    );
  }

  /// `Replace`
  String get replaceTooltip {
    return Intl.message('Replace', name: 'replaceTooltip', desc: '', args: []);
  }

  /// `Replace product`
  String get productReplaceDialogTitle {
    return Intl.message(
      'Replace product',
      name: 'productReplaceDialogTitle',
      desc: '',
      args: [],
    );
  }

  /// `Product removed from care`
  String get careItemRemoved {
    return Intl.message(
      'Product removed from care',
      name: 'careItemRemoved',
      desc: '',
      args: [],
    );
  }

  /// `Product added to care`
  String get careItemAdded {
    return Intl.message(
      'Product added to care',
      name: 'careItemAdded',
      desc: '',
      args: [],
    );
  }

  /// `Product added to care successfully`
  String get productAddedToCareSuccess {
    return Intl.message(
      'Product added to care successfully',
      name: 'productAddedToCareSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Your care already has a «{type}» type product. Make a replacement.`
  String productTypeConflictMessage(String type) {
    return Intl.message(
      'Your care already has a «$type» type product. Make a replacement.',
      name: 'productTypeConflictMessage',
      desc: '',
      args: [type],
    );
  }

  /// `Take photo`
  String get takePhotoAction {
    return Intl.message(
      'Take photo',
      name: 'takePhotoAction',
      desc: '',
      args: [],
    );
  }

  /// `Choose from gallery`
  String get pickFromGallery {
    return Intl.message(
      'Choose from gallery',
      name: 'pickFromGallery',
      desc: '',
      args: [],
    );
  }

  /// `Composition recognized successfully!`
  String get compositionRecognizedSuccess {
    return Intl.message(
      'Composition recognized successfully!',
      name: 'compositionRecognizedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Fill in all required fields`
  String get fillRequiredFields {
    return Intl.message(
      'Fill in all required fields',
      name: 'fillRequiredFields',
      desc: '',
      args: [],
    );
  }

  /// `Photo`
  String get photoLabel {
    return Intl.message('Photo', name: 'photoLabel', desc: '', args: []);
  }

  /// `Product name *`
  String get productNameField {
    return Intl.message(
      'Product name *',
      name: 'productNameField',
      desc: '',
      args: [],
    );
  }

  /// `Category *`
  String get categoryField {
    return Intl.message(
      'Category *',
      name: 'categoryField',
      desc: '',
      args: [],
    );
  }

  /// `Product type *`
  String get productTypeField {
    return Intl.message(
      'Product type *',
      name: 'productTypeField',
      desc: '',
      args: [],
    );
  }

  /// `Brand (optional)`
  String get brandOptionalField {
    return Intl.message(
      'Brand (optional)',
      name: 'brandOptionalField',
      desc: '',
      args: [],
    );
  }

  /// `Composition (INCI)`
  String get compositionInciField {
    return Intl.message(
      'Composition (INCI)',
      name: 'compositionInciField',
      desc: '',
      args: [],
    );
  }

  /// `Scan composition`
  String get scanCompositionTooltip {
    return Intl.message(
      'Scan composition',
      name: 'scanCompositionTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Add product`
  String get addProductButton {
    return Intl.message(
      'Add product',
      name: 'addProductButton',
      desc: '',
      args: [],
    );
  }

  /// `Required field`
  String get requiredFieldError {
    return Intl.message(
      'Required field',
      name: 'requiredFieldError',
      desc: '',
      args: [],
    );
  }

  /// `Select a category`
  String get selectCategoryError {
    return Intl.message(
      'Select a category',
      name: 'selectCategoryError',
      desc: '',
      args: [],
    );
  }

  /// `Select a type`
  String get selectTypeError {
    return Intl.message(
      'Select a type',
      name: 'selectTypeError',
      desc: '',
      args: [],
    );
  }

  /// `Add your product`
  String get addOwnProductTitle {
    return Intl.message(
      'Add your product',
      name: 'addOwnProductTitle',
      desc: '',
      args: [],
    );
  }

  /// `Good morning! ☀️`
  String get notificationMorningTitle {
    return Intl.message(
      'Good morning! ☀️',
      name: 'notificationMorningTitle',
      desc: '',
      args: [],
    );
  }

  /// `Time for your morning skincare.`
  String get notificationMorningBody {
    return Intl.message(
      'Time for your morning skincare.',
      name: 'notificationMorningBody',
      desc: '',
      args: [],
    );
  }

  /// `Good evening! 🌙`
  String get notificationEveningTitle {
    return Intl.message(
      'Good evening! 🌙',
      name: 'notificationEveningTitle',
      desc: '',
      args: [],
    );
  }

  /// `Don't forget your evening care.`
  String get notificationEveningBody {
    return Intl.message(
      'Don\'t forget your evening care.',
      name: 'notificationEveningBody',
      desc: '',
      args: [],
    );
  }

  /// `Weekly scan`
  String get notifWeeklyScanTitle {
    return Intl.message(
      'Weekly scan',
      name: 'notifWeeklyScanTitle',
      desc: '',
      args: [],
    );
  }

  /// `Time to complete your weekly skin scan.`
  String get notifWeeklyScanBody {
    return Intl.message(
      'Time to complete your weekly skin scan.',
      name: 'notifWeeklyScanBody',
      desc: '',
      args: [],
    );
  }

  /// `Update your skincare routine`
  String get notifQuarterlyTitle {
    return Intl.message(
      'Update your skincare routine',
      name: 'notifQuarterlyTitle',
      desc: '',
      args: [],
    );
  }

  /// `3 months have passed — we recommend refreshing your care plan.`
  String get notifQuarterlyBody {
    return Intl.message(
      '3 months have passed — we recommend refreshing your care plan.',
      name: 'notifQuarterlyBody',
      desc: '',
      args: [],
    );
  }

  /// `Cleansing`
  String get categoryCleansing {
    return Intl.message(
      'Cleansing',
      name: 'categoryCleansing',
      desc: '',
      args: [],
    );
  }

  /// `Toning`
  String get categoryToning {
    return Intl.message('Toning', name: 'categoryToning', desc: '', args: []);
  }

  /// `Moisturizing`
  String get categoryMoisturizing {
    return Intl.message(
      'Moisturizing',
      name: 'categoryMoisturizing',
      desc: '',
      args: [],
    );
  }

  /// `Eye area care`
  String get categoryEyeCare {
    return Intl.message(
      'Eye area care',
      name: 'categoryEyeCare',
      desc: '',
      args: [],
    );
  }

  /// `Nourishing`
  String get categoryNourishing {
    return Intl.message(
      'Nourishing',
      name: 'categoryNourishing',
      desc: '',
      args: [],
    );
  }

  /// `Sun protection (SPF)`
  String get categorySunProtection {
    return Intl.message(
      'Sun protection (SPF)',
      name: 'categorySunProtection',
      desc: '',
      args: [],
    );
  }

  /// `Additional care`
  String get categoryAdditionalCare {
    return Intl.message(
      'Additional care',
      name: 'categoryAdditionalCare',
      desc: '',
      args: [],
    );
  }

  /// `The Art of Cleansing`
  String get instructionCleansingTitle {
    return Intl.message(
      'The Art of Cleansing',
      name: 'instructionCleansingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Why does it matter?`
  String get instructionCleansingHeader1 {
    return Intl.message(
      'Why does it matter?',
      name: 'instructionCleansingHeader1',
      desc: '',
      args: [],
    );
  }

  /// `The way you wash your face can significantly affect your appearance. Follow these dermatologist tips to keep facial skin healthy.`
  String get instructionCleansingText1 {
    return Intl.message(
      'The way you wash your face can significantly affect your appearance. Follow these dermatologist tips to keep facial skin healthy.',
      name: 'instructionCleansingText1',
      desc: '',
      args: [],
    );
  }

  /// `Face washing: the basics`
  String get instructionCleansingHeader2 {
    return Intl.message(
      'Face washing: the basics',
      name: 'instructionCleansingHeader2',
      desc: '',
      args: [],
    );
  }

  /// `Wet your face with lukewarm water and apply a cleanser using your fingertips. Using a washcloth, mesh sponge, or anything other than your fingertips may irritate skin. Resist the urge to scrub because scrubbing irritates skin. Rinse with lukewarm water and pat dry with a soft towel.`
  String get instructionCleansingText2 {
    return Intl.message(
      'Wet your face with lukewarm water and apply a cleanser using your fingertips. Using a washcloth, mesh sponge, or anything other than your fingertips may irritate skin. Resist the urge to scrub because scrubbing irritates skin. Rinse with lukewarm water and pat dry with a soft towel.',
      name: 'instructionCleansingText2',
      desc: '',
      args: [],
    );
  }

  /// `Limit washing to twice a day and only after sweating.`
  String get instructionCleansingTip1 {
    return Intl.message(
      'Limit washing to twice a day and only after sweating.',
      name: 'instructionCleansingTip1',
      desc: '',
      args: [],
    );
  }

  /// `Wash your face once in the morning and once in the evening, as well as after heavy sweating. Sweat, especially when wearing a hat or helmet, irritates skin. Wash as soon as possible after sweating.`
  String get instructionCleansingText3 {
    return Intl.message(
      'Wash your face once in the morning and once in the evening, as well as after heavy sweating. Sweat, especially when wearing a hat or helmet, irritates skin. Wash as soon as possible after sweating.',
      name: 'instructionCleansingText3',
      desc: '',
      args: [],
    );
  }

  /// `About Toner`
  String get instructionToningTitle {
    return Intl.message(
      'About Toner',
      name: 'instructionToningTitle',
      desc: '',
      args: [],
    );
  }

  /// `Why use toner?`
  String get instructionToningHeader1 {
    return Intl.message(
      'Why use toner?',
      name: 'instructionToningHeader1',
      desc: '',
      args: [],
    );
  }

  /// `Toner is a multi-functional product aimed at nourishing and cleansing the skin, brightening and moisturizing it. Some toners help exfoliate dead skin cells, others work to mattify the skin or soften it. If the formula contains soothing ingredients, the toner will help deal with heightened sensitivity and relieve irritation.`
  String get instructionToningText1 {
    return Intl.message(
      'Toner is a multi-functional product aimed at nourishing and cleansing the skin, brightening and moisturizing it. Some toners help exfoliate dead skin cells, others work to mattify the skin or soften it. If the formula contains soothing ingredients, the toner will help deal with heightened sensitivity and relieve irritation.',
      name: 'instructionToningText1',
      desc: '',
      args: [],
    );
  }

  /// `Using toner: method №1`
  String get instructionToningHeader2 {
    return Intl.message(
      'Using toner: method №1',
      name: 'instructionToningHeader2',
      desc: '',
      args: [],
    );
  }

  /// `Toner is applied with the fingertips. This method suits all skin types and ages. It helps improve blood circulation in the skin and deeply moisturize it. How to use toner this way? Apply a small amount to your fingers and distribute the toner across the entire face. Do not rub — just gently pat it into the skin with tapping motions using your fingertips.`
  String get instructionToningText2 {
    return Intl.message(
      'Toner is applied with the fingertips. This method suits all skin types and ages. It helps improve blood circulation in the skin and deeply moisturize it. How to use toner this way? Apply a small amount to your fingers and distribute the toner across the entire face. Do not rub — just gently pat it into the skin with tapping motions using your fingertips.',
      name: 'instructionToningText2',
      desc: '',
      args: [],
    );
  }

  /// `Method №2`
  String get instructionToningHeader3 {
    return Intl.message(
      'Method №2',
      name: 'instructionToningHeader3',
      desc: '',
      args: [],
    );
  }

  /// `Another popular way to use toner is with a cotton pad. This method is similar to using cleansing milk or micellar water. Apply a small amount to the pad and wipe your face along massage lines. In addition to its main effect, the toner in this case acts as a massage product, effectively cleansing the skin of excess oil, makeup particles, and dust. With this application method, toner does not clog pores or weigh down the skin.`
  String get instructionToningText3 {
    return Intl.message(
      'Another popular way to use toner is with a cotton pad. This method is similar to using cleansing milk or micellar water. Apply a small amount to the pad and wipe your face along massage lines. In addition to its main effect, the toner in this case acts as a massage product, effectively cleansing the skin of excess oil, makeup particles, and dust. With this application method, toner does not clog pores or weigh down the skin.',
      name: 'instructionToningText3',
      desc: '',
      args: [],
    );
  }

  /// `Best summer use: method №3`
  String get instructionToningHeader4 {
    return Intl.message(
      'Best summer use: method №3',
      name: 'instructionToningHeader4',
      desc: '',
      args: [],
    );
  }

  /// `You can find toners in spray bottles. Such mists are ideal for use in warm weather and for freshening the face at any convenient time. Simply spray the contents on the skin. This method avoids stickiness and a greasy feeling during prolonged exposure to uncomfortable hot conditions. Excess toner along with dirt can be blotted with a tissue.`
  String get instructionToningText4 {
    return Intl.message(
      'You can find toners in spray bottles. Such mists are ideal for use in warm weather and for freshening the face at any convenient time. Simply spray the contents on the skin. This method avoids stickiness and a greasy feeling during prolonged exposure to uncomfortable hot conditions. Excess toner along with dirt can be blotted with a tissue.',
      name: 'instructionToningText4',
      desc: '',
      args: [],
    );
  }

  /// `Method №4`
  String get instructionToningHeader5 {
    return Intl.message(
      'Method №4',
      name: 'instructionToningHeader5',
      desc: '',
      args: [],
    );
  }

  /// `For dry skin prone to flaking, it is recommended to apply toner as a mask. To do this, apply a generous layer to tissues or cotton pads and distribute them across the facial skin. Allow 10–15 minutes of contact. Using toner as a mask helps eliminate dryness and flaking, redness, irritation, and even out skin tone and texture.`
  String get instructionToningText5 {
    return Intl.message(
      'For dry skin prone to flaking, it is recommended to apply toner as a mask. To do this, apply a generous layer to tissues or cotton pads and distribute them across the facial skin. Allow 10–15 minutes of contact. Using toner as a mask helps eliminate dryness and flaking, redness, irritation, and even out skin tone and texture.',
      name: 'instructionToningText5',
      desc: '',
      args: [],
    );
  }

  /// `Method №5`
  String get instructionToningHeader6 {
    return Intl.message(
      'Method №5',
      name: 'instructionToningHeader6',
      desc: '',
      args: [],
    );
  }

  /// `Another popular toner application technique is layering. In this case, the product is applied to the skin in several stages:`
  String get instructionToningText6 {
    return Intl.message(
      'Another popular toner application technique is layering. In this case, the product is applied to the skin in several stages:',
      name: 'instructionToningText6',
      desc: '',
      args: [],
    );
  }

  /// `Layer 1 is applied with fingers to damp skin; subsequent layers (7 total, including the first) are applied with patting palm motions. A light moisturizer suited to your skin type is applied over the seven toner layers. This approach helps saturate the skin with the maximum amount of beneficial substances.`
  String get instructionToningText7 {
    return Intl.message(
      'Layer 1 is applied with fingers to damp skin; subsequent layers (7 total, including the first) are applied with patting palm motions. A light moisturizer suited to your skin type is applied over the seven toner layers. This approach helps saturate the skin with the maximum amount of beneficial substances.',
      name: 'instructionToningText7',
      desc: '',
      args: [],
    );
  }

  /// `Cream Application Rules`
  String get instructionCreamTitle {
    return Intl.message(
      'Cream Application Rules',
      name: 'instructionCreamTitle',
      desc: '',
      args: [],
    );
  }

  /// `Basic principles`
  String get instructionCreamHeader1 {
    return Intl.message(
      'Basic principles',
      name: 'instructionCreamHeader1',
      desc: '',
      args: [],
    );
  }

  /// `Any skincare procedure should start with a 'clean slate.' Always wash your face with warm water and a product suited to your skin type before applying cream. Right after that, you can additionally rinse with cold water and gently pat dry with a soft towel.`
  String get instructionCreamText1 {
    return Intl.message(
      'Any skincare procedure should start with a \'clean slate.\' Always wash your face with warm water and a product suited to your skin type before applying cream. Right after that, you can additionally rinse with cold water and gently pat dry with a soft towel.',
      name: 'instructionCreamText1',
      desc: '',
      args: [],
    );
  }

  /// `Common mistakes`
  String get instructionCreamHeader2 {
    return Intl.message(
      'Common mistakes',
      name: 'instructionCreamHeader2',
      desc: '',
      args: [],
    );
  }

  /// `One of the main mistakes when applying face cream is the quantity. Light moisturizing creams with low oil content absorb faster and therefore require more product. Rich nourishing creams, in turn, can cover most of the face with the smallest amount.`
  String get instructionCreamText2 {
    return Intl.message(
      'One of the main mistakes when applying face cream is the quantity. Light moisturizing creams with low oil content absorb faster and therefore require more product. Rich nourishing creams, in turn, can cover most of the face with the smallest amount.',
      name: 'instructionCreamText2',
      desc: '',
      args: [],
    );
  }

  /// `Instead of dipping your fingers into the cream and rubbing it all over your face, get into the habit of applying all skincare products gradually:\n1. Squeeze a pea-sized amount from a tube onto the back of your hand; from a jar — scoop the same amount with a clean spatula.\n2. Distribute a small amount of cream from your palm to one part of your face. Apply in small dots, then massage the skin in light circular upward motions. Never pull the skin downward and remember to stay about 1.5 cm away from the eyes (use a separate eye cream for that area, as most face creams are not suitable for the sensitive skin around the eyes).\n3. Only after covering one area move on to the next. This allows you to correctly assess how much cream still needs to be applied.\n4. Don't forget to apply face cream to the neck as well. Many people tend to forget about it, but neck skin is very thin and prone to premature aging.\n5. At the end of the procedure, carefully inspect your face and remove any excess cream with a cotton pad or soft tissue.`
  String get instructionCreamText3 {
    return Intl.message(
      'Instead of dipping your fingers into the cream and rubbing it all over your face, get into the habit of applying all skincare products gradually:\n1. Squeeze a pea-sized amount from a tube onto the back of your hand; from a jar — scoop the same amount with a clean spatula.\n2. Distribute a small amount of cream from your palm to one part of your face. Apply in small dots, then massage the skin in light circular upward motions. Never pull the skin downward and remember to stay about 1.5 cm away from the eyes (use a separate eye cream for that area, as most face creams are not suitable for the sensitive skin around the eyes).\n3. Only after covering one area move on to the next. This allows you to correctly assess how much cream still needs to be applied.\n4. Don\'t forget to apply face cream to the neck as well. Many people tend to forget about it, but neck skin is very thin and prone to premature aging.\n5. At the end of the procedure, carefully inspect your face and remove any excess cream with a cotton pad or soft tissue.',
      name: 'instructionCreamText3',
      desc: '',
      args: [],
    );
  }

  /// `Applying cream along massage lines`
  String get instructionCreamHeader3 {
    return Intl.message(
      'Applying cream along massage lines',
      name: 'instructionCreamHeader3',
      desc: '',
      args: [],
    );
  }

  /// `There are many different techniques and ways to massage the face with cream. The main rules:\n1. It's best to massage the face with the ring finger.\n2. Cheeks and forehead should be massaged in circular motions from the center of the face upward and outward.\n3. Nose, chin, and neck are massaged with straight motions. Glide fingers up and down along the wings of the nose, then move horizontally: along the upper lip and along the lower lip across the chin. Finally, gently stroke the neck from bottom to top.`
  String get instructionCreamText4 {
    return Intl.message(
      'There are many different techniques and ways to massage the face with cream. The main rules:\n1. It\'s best to massage the face with the ring finger.\n2. Cheeks and forehead should be massaged in circular motions from the center of the face upward and outward.\n3. Nose, chin, and neck are massaged with straight motions. Glide fingers up and down along the wings of the nose, then move horizontally: along the upper lip and along the lower lip across the chin. Finally, gently stroke the neck from bottom to top.',
      name: 'instructionCreamText4',
      desc: '',
      args: [],
    );
  }

  /// `In general, applying cream along massage lines can be done in both circular and straight motions. The key is direction — upward. Most specialists agree that light, non-dragging circular fingertip motions are the right way to achieve softness and elasticity. However, if you cannot move in circles without stretching the thin facial skin, it is better to use smooth gliding motions.`
  String get instructionCreamText5 {
    return Intl.message(
      'In general, applying cream along massage lines can be done in both circular and straight motions. The key is direction — upward. Most specialists agree that light, non-dragging circular fingertip motions are the right way to achieve softness and elasticity. However, if you cannot move in circles without stretching the thin facial skin, it is better to use smooth gliding motions.',
      name: 'instructionCreamText5',
      desc: '',
      args: [],
    );
  }

  /// `Once you have applied the moisturizing day cream, wait 2–3 minutes for your skin to absorb all its benefits. Only then can you proceed with applying other cosmetic products.`
  String get instructionCreamText6 {
    return Intl.message(
      'Once you have applied the moisturizing day cream, wait 2–3 minutes for your skin to absorb all its benefits. Only then can you proceed with applying other cosmetic products.',
      name: 'instructionCreamText6',
      desc: '',
      args: [],
    );
  }

  /// `Sun Protection`
  String get instructionSunTitle {
    return Intl.message(
      'Sun Protection',
      name: 'instructionSunTitle',
      desc: '',
      args: [],
    );
  }

  /// `When do you need sunscreen?`
  String get instructionSunHeader1 {
    return Intl.message(
      'When do you need sunscreen?',
      name: 'instructionSunHeader1',
      desc: '',
      args: [],
    );
  }

  /// `Regular use of sunscreens has its benefits:\n1. Slowing down aging processes;\n2. Fighting free radicals;\n3. Maintaining skin elasticity and firmness;\n4. Preventing the appearance of pigmentation and uneven tone.`
  String get instructionSunText1 {
    return Intl.message(
      'Regular use of sunscreens has its benefits:\n1. Slowing down aging processes;\n2. Fighting free radicals;\n3. Maintaining skin elasticity and firmness;\n4. Preventing the appearance of pigmentation and uneven tone.',
      name: 'instructionSunText1',
      desc: '',
      args: [],
    );
  }

  /// `Sunscreens should be applied not only at the beach or poolside. UV rays are no less dangerous in urban environments (both sunny and overcast days), indoors, and in transportation. Part of the rays easily penetrates clouds, window panes, or car glass, negatively affecting skin condition. To protect skin from photoaging, it is important to know how to properly use SPF cream.`
  String get instructionSunText2 {
    return Intl.message(
      'Sunscreens should be applied not only at the beach or poolside. UV rays are no less dangerous in urban environments (both sunny and overcast days), indoors, and in transportation. Part of the rays easily penetrates clouds, window panes, or car glass, negatively affecting skin condition. To protect skin from photoaging, it is important to know how to properly use SPF cream.',
      name: 'instructionSunText2',
      desc: '',
      args: [],
    );
  }

  /// `How do SPF creams work?`
  String get instructionSunHeader2 {
    return Intl.message(
      'How do SPF creams work?',
      name: 'instructionSunHeader2',
      desc: '',
      args: [],
    );
  }

  /// `SPF (Sun Protection Factor) is the degree of skin protection from sunlight. This indicator causes much debate and confusion in beauty recommendations. The numeric index next to the SPF label shows how many UV rays your cream can neutralize.\n\nSimply put: 100% is all the sunlight hitting your skin. If you apply SPF 30, only 3.3% of solar radiation reaches the skin, while 96.7% is blocked.\n\nHow often should you reapply sunscreen? The SPF value is not related to how long you can stay in the sun without burning. For all sunscreens, the general rule is: reapply every 2–3 hours and immediately after contact with water or after toweling.`
  String get instructionSunText3 {
    return Intl.message(
      'SPF (Sun Protection Factor) is the degree of skin protection from sunlight. This indicator causes much debate and confusion in beauty recommendations. The numeric index next to the SPF label shows how many UV rays your cream can neutralize.\n\nSimply put: 100% is all the sunlight hitting your skin. If you apply SPF 30, only 3.3% of solar radiation reaches the skin, while 96.7% is blocked.\n\nHow often should you reapply sunscreen? The SPF value is not related to how long you can stay in the sun without burning. For all sunscreens, the general rule is: reapply every 2–3 hours and immediately after contact with water or after toweling.',
      name: 'instructionSunText3',
      desc: '',
      args: [],
    );
  }

  /// `Another difference in how SPF creams work is the type of filters used:\n1. Chemical — absorb solar radiation, binding its energy in chemical bonds.\n2. Physical (mineral) — create an invisible barrier layer on the face that reflects UV rays.\n3. Encapsulated — with special microcapsules that provide prolonged sun protection.`
  String get instructionSunText4 {
    return Intl.message(
      'Another difference in how SPF creams work is the type of filters used:\n1. Chemical — absorb solar radiation, binding its energy in chemical bonds.\n2. Physical (mineral) — create an invisible barrier layer on the face that reflects UV rays.\n3. Encapsulated — with special microcapsules that provide prolonged sun protection.',
      name: 'instructionSunText4',
      desc: '',
      args: [],
    );
  }

  /// `Application rules`
  String get instructionSunHeader3 {
    return Intl.message(
      'Application rules',
      name: 'instructionSunHeader3',
      desc: '',
      args: [],
    );
  }

  /// `Pay special attention to 'problem' zones`
  String get instructionSunTip1 {
    return Intl.message(
      'Pay special attention to \'problem\' zones',
      name: 'instructionSunTip1',
      desc: '',
      args: [],
    );
  }

  /// `It's no secret that some skin areas are especially vulnerable to sunlight. These include moles, skin areas with pigmentation and post-acne, and areas that tan first (nose, ears, hair partings). Pay special attention to these when applying sunscreen to avoid negative consequences.`
  String get instructionSunText5 {
    return Intl.message(
      'It\'s no secret that some skin areas are especially vulnerable to sunlight. These include moles, skin areas with pigmentation and post-acne, and areas that tan first (nose, ears, hair partings). Pay special attention to these when applying sunscreen to avoid negative consequences.',
      name: 'instructionSunText5',
      desc: '',
      args: [],
    );
  }

  /// `Eye Area Care`
  String get instructionEyeTitle {
    return Intl.message(
      'Eye Area Care',
      name: 'instructionEyeTitle',
      desc: '',
      args: [],
    );
  }

  /// `The main rule`
  String get instructionEyeHeader1 {
    return Intl.message(
      'The main rule',
      name: 'instructionEyeHeader1',
      desc: '',
      args: [],
    );
  }

  /// `Eye cream is applied first, before all other face creams. This is because the skin in this area is very thin and delicate and requires special care. Applying eye cream before other products allows it to absorb better and provide maximum effectiveness.`
  String get instructionEyeText1 {
    return Intl.message(
      'Eye cream is applied first, before all other face creams. This is because the skin in this area is very thin and delicate and requires special care. Applying eye cream before other products allows it to absorb better and provide maximum effectiveness.',
      name: 'instructionEyeText1',
      desc: '',
      args: [],
    );
  }

  /// `How to apply eye cream`
  String get instructionEyeHeader2 {
    return Intl.message(
      'How to apply eye cream',
      name: 'instructionEyeHeader2',
      desc: '',
      args: [],
    );
  }

  /// `Scoop a tiny amount of product with a clean spatula or cotton swab, apply to the ring finger, and carefully dab around the eyelids, avoiding any pulling of the skin. The ring finger is the weakest finger, making it ideal for caring for the delicate skin around the eyes.`
  String get instructionEyeText2 {
    return Intl.message(
      'Scoop a tiny amount of product with a clean spatula or cotton swab, apply to the ring finger, and carefully dab around the eyelids, avoiding any pulling of the skin. The ring finger is the weakest finger, making it ideal for caring for the delicate skin around the eyes.',
      name: 'instructionEyeText2',
      desc: '',
      args: [],
    );
  }

  /// `Additional Care`
  String get instructionAdditionalTitle {
    return Intl.message(
      'Additional Care',
      name: 'instructionAdditionalTitle',
      desc: '',
      args: [],
    );
  }

  /// `Additional care`
  String get instructionAdditionalHeader1 {
    return Intl.message(
      'Additional care',
      name: 'instructionAdditionalHeader1',
      desc: '',
      args: [],
    );
  }

  /// `Additional care products effectively complement your basic skincare routine. They target specific skin problems: nourish, restore, soothe, and protect. Your skin will receive maximum care thanks to carefully selected formulas that support its health and beauty at every stage.`
  String get instructionAdditionalText1 {
    return Intl.message(
      'Additional care products effectively complement your basic skincare routine. They target specific skin problems: nourish, restore, soothe, and protect. Your skin will receive maximum care thanks to carefully selected formulas that support its health and beauty at every stage.',
      name: 'instructionAdditionalText1',
      desc: '',
      args: [],
    );
  }

  /// `Main types of additional care:`
  String get instructionAdditionalHeader2 {
    return Intl.message(
      'Main types of additional care:',
      name: 'instructionAdditionalHeader2',
      desc: '',
      args: [],
    );
  }

  /// `1. Cleansing: Enzyme powders, scrubs, and acid peels (1–2 times per week) remove dead skin cells, improving complexion.\n2. Moisturizing and nourishing: Sheet, cream, or gel masks intensively nourish the skin.\n3. Intensive treatment: Serums with high concentrations of active ingredients (vitamin C, retinol, hyaluronic acid) address specific tasks — fighting pigmentation, wrinkles, or dryness.`
  String get instructionAdditionalText2 {
    return Intl.message(
      '1. Cleansing: Enzyme powders, scrubs, and acid peels (1–2 times per week) remove dead skin cells, improving complexion.\n2. Moisturizing and nourishing: Sheet, cream, or gel masks intensively nourish the skin.\n3. Intensive treatment: Serums with high concentrations of active ingredients (vitamin C, retinol, hyaluronic acid) address specific tasks — fighting pigmentation, wrinkles, or dryness.',
      name: 'instructionAdditionalText2',
      desc: '',
      args: [],
    );
  }

  /// `When to use additional care?`
  String get instructionAdditionalHeader3 {
    return Intl.message(
      'When to use additional care?',
      name: 'instructionAdditionalHeader3',
      desc: '',
      args: [],
    );
  }

  /// `- As 'emergency help' for dehydration, dullness, or skin irritation.\n- In winter — for protection from wind and frost, in summer — for UV protection.\n- To improve the effectiveness of your basic skincare routine.`
  String get instructionAdditionalText3 {
    return Intl.message(
      '- As \'emergency help\' for dehydration, dullness, or skin irritation.\n- In winter — for protection from wind and frost, in summer — for UV protection.\n- To improve the effectiveness of your basic skincare routine.',
      name: 'instructionAdditionalText3',
      desc: '',
      args: [],
    );
  }

  /// `How to use?`
  String get instructionAdditionalHeader4 {
    return Intl.message(
      'How to use?',
      name: 'instructionAdditionalHeader4',
      desc: '',
      args: [],
    );
  }

  /// `Instructions for using additional care products are described on each product's packaging. Usually they are applied after cleansing and toning, but before moisturizing. For example, serums with active ingredients are applied to clean skin before cream, and masks — 1–2 times a week instead of moisturizer. It is important not to mix too many active ingredients at once to avoid irritation.`
  String get instructionAdditionalText4 {
    return Intl.message(
      'Instructions for using additional care products are described on each product\'s packaging. Usually they are applied after cleansing and toning, but before moisturizing. For example, serums with active ingredients are applied to clean skin before cream, and masks — 1–2 times a week instead of moisturizer. It is important not to mix too many active ingredients at once to avoid irritation.',
      name: 'instructionAdditionalText4',
      desc: '',
      args: [],
    );
  }

  /// `Skin condition improved by {diff}% vs last scan`
  String skinProgressBetter(Object diff) {
    return Intl.message(
      'Skin condition improved by $diff% vs last scan',
      name: 'skinProgressBetter',
      desc: '',
      args: [diff],
    );
  }

  /// `Skin condition worsened by {diff}% vs last scan`
  String skinProgressWorse(Object diff) {
    return Intl.message(
      'Skin condition worsened by $diff% vs last scan',
      name: 'skinProgressWorse',
      desc: '',
      args: [diff],
    );
  }

  /// `Skin condition unchanged vs last scan`
  String get skinProgressUnchanged {
    return Intl.message(
      'Skin condition unchanged vs last scan',
      name: 'skinProgressUnchanged',
      desc: '',
      args: [],
    );
  }

  /// `Any`
  String get filterAny {
    return Intl.message('Any', name: 'filterAny', desc: '', args: []);
  }

  /// `Under 20`
  String get filterUnder20 {
    return Intl.message('Under 20', name: 'filterUnder20', desc: '', args: []);
  }

  /// `No email app found on this device`
  String get emailNoAppError {
    return Intl.message(
      'No email app found on this device',
      name: 'emailNoAppError',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while opening email`
  String get emailOpenError {
    return Intl.message(
      'An error occurred while opening email',
      name: 'emailOpenError',
      desc: '',
      args: [],
    );
  }

  /// `Kutu App Support`
  String get supportEmailSubject {
    return Intl.message(
      'Kutu App Support',
      name: 'supportEmailSubject',
      desc: '',
      args: [],
    );
  }

  /// `Crop photo`
  String get cropImageTitle {
    return Intl.message(
      'Crop photo',
      name: 'cropImageTitle',
      desc: '',
      args: [],
    );
  }

  /// `Select ingredients`
  String get cropOcrTitle {
    return Intl.message(
      'Select ingredients',
      name: 'cropOcrTitle',
      desc: '',
      args: [],
    );
  }

  /// `Camera permission is required`
  String get permissionCameraError {
    return Intl.message(
      'Camera permission is required',
      name: 'permissionCameraError',
      desc: '',
      args: [],
    );
  }

  /// `Gallery access permission is required`
  String get permissionGalleryError {
    return Intl.message(
      'Gallery access permission is required',
      name: 'permissionGalleryError',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'kk'),
      Locale.fromSubtags(languageCode: 'ru'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
