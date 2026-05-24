import 'dart:async';
import 'dart:io';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tala_app/generated/locale_keys.g.dart';

class Failure {
  const Failure(this.errMessage);

  final String errMessage;
}

class AppFailure extends Failure {
  const AppFailure(super.errMessage);

  factory AppFailure.fromException(dynamic error) {
    debugPrint('AppFailure.fromException: $error');
    if (error is GoogleSignInException) {
      switch (error.code) {
        case GoogleSignInExceptionCode.canceled:
          return const AppFailure('user canceled');
        case GoogleSignInExceptionCode.clientConfigurationError:
          return const AppFailure('client configuration error');
        case GoogleSignInExceptionCode.interrupted:
          return const AppFailure('interrupted');
        case GoogleSignInExceptionCode.providerConfigurationError:
          return const AppFailure('provider configuration error');
        case GoogleSignInExceptionCode.unknownError:
          return const AppFailure('unknown error');
        case GoogleSignInExceptionCode.uiUnavailable:
          return const AppFailure('ui unavailable');
        default:
          return const AppFailure('unknown error');
      }
    }
    if (error is FirebaseFunctionsException) {
      switch (error.code) {
        case 'permission-denied':
          return const AppFailure('Permission denied');

        case 'unauthenticated':
          return const AppFailure('You must login first');

        case 'not-found':
          return const AppFailure('Requested resource not found');

        case 'already-exists':
          return const AppFailure('Data already exists');

        case 'invalid-argument':
          return const AppFailure('Invalid request data');

        case 'failed-precondition':
          return const AppFailure('Operation cannot be completed now');

        case 'aborted':
          return const AppFailure('Operation aborted');

        case 'out-of-range':
          return const AppFailure('Value out of allowed range');

        case 'unimplemented':
          return const AppFailure('Feature not implemented');

        case 'internal':
          return const AppFailure('Internal server error');

        case 'unavailable':
          return const AppFailure('Service temporarily unavailable');

        case 'data-loss':
          return const AppFailure('Data loss occurred');

        case 'deadline-exceeded':
          return const AppFailure('Request timeout');

        case 'resource-exhausted':
          return const AppFailure('Too many requests');

        case 'cancelled':
          return const AppFailure('Operation cancelled');

        case 'unknown':
          return const AppFailure('Unknown error occurred');

        // Stripe custom errors from your backend
        case 'payment-invalid-argument':
          return const AppFailure('Invalid payment request');

        case 'payment-not-found':
          return const AppFailure('Payment or booking not found');

        case 'payment-permission-denied':
          return const AppFailure(
            'You are not allowed to perform this payment',
          );

        case 'payment-failed-precondition':
          return const AppFailure('Payment cannot be completed');

        default:
          return const AppFailure('Unexpected error occurred');
      }
    }

    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return AppFailure(LocaleKeys.connectionTimeout.tr());
        case DioExceptionType.sendTimeout:
          return AppFailure(LocaleKeys.sendTimeout.tr());
        case DioExceptionType.receiveTimeout:
          return AppFailure(LocaleKeys.receiveTimeout.tr());
        case DioExceptionType.cancel:
          return AppFailure(LocaleKeys.cancel.tr());
        case DioExceptionType.connectionError:
          return AppFailure(LocaleKeys.connectionError.tr());
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode ?? 0;
          final serverMessage =
              error.response?.data['message'] ?? 'Something went wrong.';
          return AppFailure(
            LocaleKeys.badResponse.tr(
              namedArgs: {
                'statusCode': statusCode.toString(),
                'message': serverMessage,
              },
            ),
          );
        default:
          return AppFailure(LocaleKeys.unexpected.tr());
      }
    }

    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'invalid-email':
          return AppFailure(LocaleKeys.invalidEmail.tr());
        case 'user-disabled':
          return AppFailure(LocaleKeys.userDisabled.tr());
        case 'user-not-found':
          return AppFailure(LocaleKeys.userNotFound.tr());
        case 'wrong-password':
          return AppFailure(LocaleKeys.wrongPassword.tr());
        case 'email-already-in-use':
          return AppFailure(LocaleKeys.emailInUse.tr());
        case 'weak-password':
          return AppFailure(LocaleKeys.weakPassword.tr());
        case 'too-many-requests':
          return AppFailure(LocaleKeys.tooManyRequests.tr());
        case 'invalid-verification-code':
          return AppFailure(LocaleKeys.invalidOtp.tr());
        case 'invalid-phone-number':
          return AppFailure(LocaleKeys.invalidPhone.tr());
        case 'session-expired':
          return AppFailure(LocaleKeys.sessionExpired.tr());
        case 'missing-verification-code':
          return AppFailure(LocaleKeys.missingOtp.tr());
        case 'invalid-credential':
          return AppFailure(LocaleKeys.invalidCredential.tr());
        case 'unknown':
          final errorMsg = error.message?.toLowerCase() ?? '';
          if (errorMsg.contains('password must contain')) {
            return AppFailure(LocaleKeys.passwordRule.tr());
          }
          return AppFailure(error.message ?? LocaleKeys.authFailed.tr());
        case 'internal-error':
          final errorMsg = error.message?.toLowerCase() ?? '';
          if (errorMsg.contains('print and inspect the error details')) {
            return AppFailure(LocaleKeys.passwordRule.tr());
          }
          return AppFailure(error.message ?? LocaleKeys.authFailed.tr());
        case 'network-request-failed':
          return AppFailure(LocaleKeys.connectionError.tr());

        default:
          return AppFailure(error.message ?? LocaleKeys.authFailed.tr());
      }
    }

    if (error is FirebaseException) {
      return AppFailure(error.message ?? LocaleKeys.firebaseError.tr());
    }

    if (error is PlatformException) {
      if (error.message?.contains('Recaptcha') == true) {
        return AppFailure(LocaleKeys.recaptchaError.tr());
      }
      return AppFailure(error.message ?? LocaleKeys.platformError.tr());
    }

    if (error.toString().contains('RecaptchaAction')) {
      return AppFailure(LocaleKeys.fallbackRecaptcha.tr());
    }
    if (error.toString().contains('invalid-phone-number')) {
      return AppFailure(LocaleKeys.invalidPhone.tr());
    }

    if (error is SocketException) {
      return AppFailure(LocaleKeys.socketError.tr());
    }

    if (error is TimeoutException) {
      return AppFailure(LocaleKeys.timeout.tr());
    }

    return AppFailure(LocaleKeys.unexpected.tr());
  }
}
