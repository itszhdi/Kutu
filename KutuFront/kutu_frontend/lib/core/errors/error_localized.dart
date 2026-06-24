import 'package:flutter/material.dart';
import 'package:kutu_frontend/generated/l10n.dart';

String getLocalizedError(BuildContext context, String errorKey) {
  final s = S.of(context);
  switch (errorKey) {
    case 'errIncorrectEmailOrPassword':
      return s.errIncorrectEmailOrPassword;
    case 'errUserNotFound':
      return s.errUserNotFound;
    case 'errUserAlreadyExists':
      return s.errUserAlreadyExists;
    case 'errInvalidVerificationCode':
      return s.errInvalidVerificationCode;
    case 'errorPasswordMismatch':
      return s.errorPasswordMismatch;
    case 'errResourceNotFound':
      return s.errResourceNotFound;
    case 'errConflict':
      return s.errUserAlreadyExists;
    case 'errInternalServer':
      return s.errInternalServer;
    case 'errUnknown':
      return s.errUnknown;
    case 'msgVerificationRequired':
      return s.msgVerificationRequired;
    default:
      return errorKey;
  }
}
