import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:template_flutter/helpers/error_message_handler.dart';

void main() {
  group('ErrorMessageHandler.getErrorMessage', () {
    RequestOptions options() => RequestOptions(path: '/products');

    test('returns friendly message for timeout and connection errors', () {
      final timeoutError = DioException(
        requestOptions: options(),
        type: DioExceptionType.connectionTimeout,
      );
      final connectionError = DioException(
        requestOptions: options(),
        type: DioExceptionType.connectionError,
      );

      expect(
        ErrorMessageHandler.getErrorMessage(timeoutError),
        equals('Request timed out. Please check your connection.'),
      );
      expect(
        ErrorMessageHandler.getErrorMessage(connectionError),
        equals('No internet connection. Please check your network.'),
      );
    });

    test('extracts message from JSON error payload when present', () {
      final badResponse = DioException(
        requestOptions: options(),
        type: DioExceptionType.badResponse,
        response: Response<dynamic>(
          requestOptions: options(),
          statusCode: 422,
          data: {'message': 'Email address is already registered.'},
        ),
      );

      expect(
        ErrorMessageHandler.getErrorMessage(badResponse),
        equals('Email address is already registered.'),
      );
    });

    test('falls back to status code message when response has no JSON message', () {
      final unauthorized = DioException(
        requestOptions: options(),
        type: DioExceptionType.badResponse,
        response: Response<dynamic>(
          requestOptions: options(),
          statusCode: 401,
        ),
      );

      expect(
        ErrorMessageHandler.getErrorMessage(unauthorized),
        equals('Session expired. Please login again.'),
      );
    });

    test('handles FormatException cleanly', () {
      expect(
        ErrorMessageHandler.getErrorMessage(const FormatException('bad json')),
        equals('Data format error. Please try again.'),
      );
    });
  });
}
