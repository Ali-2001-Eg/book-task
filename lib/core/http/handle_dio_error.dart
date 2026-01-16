part of "http.dart";

Failure _handleDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.cancel:
      navigatorKey.currentContext?.showTopSnackBar(
        type: SnackBarType.error,
        message: 'Request cancelled',
      );
      return ServerFailure(message: 'Request cancelled');
    case DioExceptionType.connectionTimeout:
      navigatorKey.currentContext?.showTopSnackBar(
        type: SnackBarType.error,
        message: 'Connection timeout',
      );
      return ServerFailure(message: 'Connection timeout');
    case DioExceptionType.receiveTimeout:
      navigatorKey.currentContext?.showTopSnackBar(
        type: SnackBarType.error,
        message: 'Receive timeout',
      );
      return ServerFailure(message: 'Receive timeout');
    case DioExceptionType.sendTimeout:
      navigatorKey.currentContext?.showTopSnackBar(
        type: SnackBarType.error,
        message: 'Send timeout',
      );
      return ServerFailure(message: 'Send timeout');
    case DioExceptionType.badResponse:
      return _handleBadResponse(error);
    case DioExceptionType.badCertificate:
      return ServerFailure(message: 'Connection failed');
    case DioExceptionType.connectionError:
      navigatorKey.currentContext?.showTopSnackBar(
        type: SnackBarType.error,
        message: 'Connection failed',
      );
      return NetworkFailure(message: 'Connection failed');
    case DioExceptionType.unknown:
      return UnknownFailure(message: 'Unexpected error: ${error.message}');
  }
}

Failure _handleBadResponse(DioException error) {
  if (error.response?.data == null) {
    return ServerFailure(
      message: 'Received invalid status code: ${error.response?.statusCode}',
    );
  }

  try {
    final res = error.response!;
    final data = res.data;

    Map<String, dynamic>? decoded;
    String? textMessage;

    if (data is Map<String, dynamic>) {
      decoded = data;
    } else if (data is String) {
      try {
        decoded = json.decode(data) as Map<String, dynamic>;
      } catch (_) {
        textMessage = data.trim();
      }
    }

    // Handle specific status codes
    switch (res.statusCode) {
      case 503:
        return ServerFailure(message: 'network failure ${error.message}');
      case 500:
        return ServerFailure(message: "Server Failure");

      case 401:
        final msg = _extractErrorMessage(decoded, textMessage, 'Unauthorized');
        return ValidationFailure(message: msg, errors: [msg]);
      case 413:
        navigatorKey.currentContext?.showTopSnackBar(
          type: SnackBarType.error,
          message: 'File size is too large',
        );
        return ServerFailure(message: 'File size is too large');
      case 404:
        // scaffoldMessengerKey
        // .currentContext!.showTopSnackBar(type: SnackBarType.error,message: messagemessage:)('لا توجد نتائج');
        return NotFoundFailure(message: 'No results found');
      case 407:
        loggerWarn('APP IS OPENED IN ANOTHER DEVICE');
        return SyncAppFailure(message: 'App opened on another device');
      case 402:
        return PaymentFailure(message: error.message ?? "");
      case 409:
        loggerWarn('VERIFYERROR');
        return VerifyOTPFailure(message: 'OTP verification error');
    }

    // Handle validation errors - check for both 'errors' and 'result' fields
    if (decoded != null && decoded.containsKey('message')) {
      // Check if there's an 'errors' field (new API format)
      if (decoded.containsKey('errors') && decoded['errors'] is Map) {
        return _handleValidationErrors(decoded, errorsKey: 'errors');
      }
      // Check if there's a 'result' field (old API format)
      if (decoded.containsKey('result') && decoded['result'] is Map) {
        return _handleValidationErrors(decoded, errorsKey: 'result');
      }

      String message = decoded['message'];
      return (res.statusCode != null &&
              res.statusCode! >= 400 &&
              res.statusCode! < 500)
          ? ValidationFailure(message: message, errors: [message])
          : ServerFailure(message: message);
    }

    // Handle plain text messages
    if (textMessage != null && textMessage.isNotEmpty) {
      final code = res.statusCode ?? 0;
      if (code >= 400 && code < 500) {
        return ValidationFailure(message: textMessage, errors: [textMessage]);
      }
      return ServerFailure(message: textMessage);
    }
  } catch (e) {
    return ServerFailure(
      message: 'Received invalid status code: ${error.response?.statusCode}',
    );
  }

  return ServerFailure(
    message: 'Received invalid status code: ${error.response?.statusCode}',
  );
}

String _extractErrorMessage(
  Map<String, dynamic>? decoded,
  String? textMessage,
  String defaultMessage,
) {
  if (decoded != null && decoded.containsKey('message')) {
    return decoded['message']?.toString() ?? defaultMessage;
  }
  if (textMessage?.isNotEmpty == true) {
    return textMessage!;
  }
  return defaultMessage;
}

ValidationFailure _handleValidationErrors(
  Map<String, dynamic> decoded, {
  String errorsKey = 'result',
}) {
  final errors = decoded[errorsKey] as Map<String, dynamic>;
  List<String> messages = [];

  errors.forEach((key, value) {
    if (value is List) {
      // Extract just the error message without the field name prefix
      messages.addAll(value.map((e) => e.toString()));
    } else if (value is String) {
      messages.add(value);
    }
  });

  final message = decoded['message'] ?? 'Something went wrong';

  // Show the first actual error message (not "Validation Failed")
  if (messages.isNotEmpty) {
    navigatorKey.currentContext?.showTopSnackBar(
      type: SnackBarType.error,
      message: messages.first,
    );
  }

  return ValidationFailure(
    message: messages.isNotEmpty ? messages.first : message,
    errors: messages,
  );
}
