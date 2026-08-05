import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:lavishly/core/services/api_services/shared_preferences_helper.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:mime/mime.dart';

// Top-level function for isolating JSON decoding

class NetworkResponse {
  final int statusCode;
  final Map<String, dynamic>? responseData;
  final bool isSuccess;
  final String errorMessage;
  NetworkResponse({
    required this.statusCode,
    required this.isSuccess,
    this.responseData,
    this.errorMessage = 'something went wrong',
  });
}

class NetworkCaller {
  final Logger _logger = Logger();

  Future<NetworkResponse> getRequest({required String url}) async {
    try {
      Uri uri = Uri.parse(url);
      String? rawToken = await SharedPreferencesHelper.getAccessToken();
      final token = rawToken?.replaceAll('"', '').trim();

      Map<String, String> headers = {
        'Accept': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      };
      _logger.i(
        'AccessToken attached from SharedPreferences: ${token != null ? "Yes" : "No"}',
      );
      Response response = await http.get(uri, headers: headers);
      _logResponse(url, response);
      final decodeResponse = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
          responseData: decodeResponse,
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          responseData: decodeResponse,
          errorMessage:
              decodeResponse['message'] ??
              decodeResponse['detail'] ??
              'Something went wrong',
        );
      }
    } catch (e) {
      return NetworkResponse(statusCode: -1, isSuccess: false);
    }
  }

  Future<NetworkResponse> postRequest({
    required String url,
    Map<String, dynamic>? body,
    bool useToken = true,
    Duration? customTimeout,
  }) async {
    try {
      String? rawToken = await SharedPreferencesHelper.getAccessToken();
      final token = rawToken?.replaceAll('"', '').trim();

      if (kDebugMode) {
        debugPrint(
          'Token attached from SharedPreferences: ${token != null ? "Yes" : "No"}',
        );
        debugPrint('Body is network, $body');
      }
      Uri uri = Uri.parse(url);
      Map<String, String> headers = {
        if (body != null) 'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
        if (useToken && token != null && token.isNotEmpty)
          'Authorization': 'Bearer $token',
      };
      _logRequest(url, headers, requestBody: body);
      Response response = await http
          .post(
            uri,
            headers: headers,
            body: body == null ? null : jsonEncode(body),
          )
          .timeout(customTimeout ?? const Duration(seconds: 60));
      _logger.i('Reseponse decoded: ${response.body}');
      final decodeData = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
          responseData: decodeData,
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          responseData: decodeData,
          errorMessage: decodeData['message'] ?? 'Something went wrong',
        );
      }
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<NetworkResponse> putRequest({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      String? rawToken = await SharedPreferencesHelper.getAccessToken();

      // Sanitization: Remove double quotes and trim
      final token = rawToken?.replaceAll('"', '').trim();

      Map<String, String> headers = {
        if (body != null) 'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      };

      if (kDebugMode) {
        _logger.i('🚨 [PUT REQUEST] URL: $url');
        _logger.i('🚨 [PUT REQUEST] TOKEN LENGTH: ${token?.length}');
        _logger.i('🚨 [PUT REQUEST] HEADERS: $headers');
      }

      _logRequest(url, headers, requestBody: body);

      Response response = await http
          .put(uri, headers: headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: 60));

      _logResponse(url, response);

      final decodeData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
          responseData: decodeData,
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          responseData: decodeData,
          errorMessage: decodeData['message'] ?? 'Something went wrong',
        );
      }
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<NetworkResponse> patchRequest({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      String? rawToken = await SharedPreferencesHelper.getAccessToken();
      final token = rawToken?.replaceAll('"', '').trim();
      Map<String, String> headers = {
        if (body != null) 'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      };

      _logger.i(headers);
      _logRequest(url, headers);

      Response response;
      if (body != null) {
        response = await http.patch(
          uri,
          headers: headers,
          body: jsonEncode(body),
        );
      } else {
        response = await http.patch(uri, headers: headers);
      }

      _logger.i("Patch response: ${response.body}");
      _logResponse(url, response);

      final decodeData = jsonDecode(response.body);

      return NetworkResponse(
        statusCode: response.statusCode,
        isSuccess: response.statusCode == 200 || response.statusCode == 201,
        responseData: decodeData,
      );
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<NetworkResponse> deleteRequest({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      String? rawToken = await SharedPreferencesHelper.getAccessToken();
      final token = rawToken?.replaceAll('"', '').trim();

      Map<String, String> headers = {
        if (body != null) 'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      };

      _logRequest(url, headers, requestBody: body);

      Response response;
      if (body != null) {
        response = await http
            .delete(uri, headers: headers, body: jsonEncode(body))
            .timeout(const Duration(seconds: 60));
      } else {
        response = await http
            .delete(uri, headers: headers)
            .timeout(const Duration(seconds: 60));
      }

      _logResponse(url, response);

      Map<String, dynamic>? decodeData;
      if (response.body.isNotEmpty) {
        try {
          final decoded = jsonDecode(response.body);
          if (decoded is Map<String, dynamic>) {
            decodeData = decoded;
          }
        } catch (_) {}
      }

      final isSuccess = response.statusCode >= 200 && response.statusCode < 300;

      return NetworkResponse(
        statusCode: response.statusCode,
        isSuccess: isSuccess,
        responseData: decodeData,
        errorMessage:
            decodeData?['message'] ??
            decodeData?['detail'] ??
            (isSuccess ? '' : 'Failed to delete account'),
      );
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<NetworkResponse> multipartRequest({
    required String url,
    String? filePath,
    String? fieldName,
    Map<String, String>? additionalFields,
    bool useToken = true,
    String method = 'POST',
    http.MediaType? fileContentType,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      var request = http.MultipartRequest(method.toUpperCase(), uri);

      // Add authorization header
      if (useToken) {
        final rawToken = await SharedPreferencesHelper.getAccessToken();
        final token = rawToken?.replaceAll('"', '').trim();
        if (token != null && token.isNotEmpty) {
          request.headers['Authorization'] = 'Bearer $token';
        }
      }

      // Validate mime type (Allow images and PDFs)
      if (filePath != null && fieldName != null) {
        final mimeType = lookupMimeType(filePath);
        if (mimeType == null ||
            (!mimeType.startsWith('image/') && mimeType != 'application/pdf')) {
          return NetworkResponse(
            statusCode: 400,
            isSuccess: false,
            errorMessage:
                'Invalid file type: ${mimeType ?? 'unknown'}. Only images and PDFs allowed.',
          );
        }

        final file = await http.MultipartFile.fromPath(
          fieldName,
          filePath,
          contentType: MediaType(
            mimeType.split('/')[0],
            mimeType.split('/')[1],
          ),
        );
        request.files.add(file);
      }

      if (additionalFields != null) {
        request.fields.addAll(additionalFields);
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      final decodeData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
          responseData: decodeData,
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMessage: decodeData['message'] ?? 'Upload failed',
        );
      }
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<NetworkResponse> sendAudioToAI(
    String apiUrl,
    String audioPath, {
    Duration? forceTimeout,
  }) async {
    final uri = Uri.parse(apiUrl);

    final mimeType =
        lookupMimeType(audioPath, headerBytes: [0x52, 0x49, 0x46, 0x46]) ??
        'audio/m4a';
    final mimeTypeData = mimeType.split('/');

    final request = http.MultipartRequest('POST', uri);
    final rawToken = await SharedPreferencesHelper.getAccessToken();
    final token = rawToken?.replaceAll('"', '').trim();
    if (token != null && token.isNotEmpty) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    final audioMultipartFile = await http.MultipartFile.fromPath(
      'audio_file',
      audioPath,
      contentType: MediaType(mimeTypeData[0], mimeTypeData[1]),
    );

    request.files.add(audioMultipartFile);

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      // _logResponse(ApiEndpoints.voiceMessage, response);

      final decodeData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
          responseData: decodeData,
        );
      } else if (response.statusCode == 401) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMessage: decodeData['message'] ?? 'Unauthorized',
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMessage: decodeData['message'] ?? 'Upload failed',
        );
      }
    } catch (e) {
      _logger.e('Multipart request error: $e');
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: e.toString(),
      );
    }
  }

  void _logRequest(
    String url,
    Map<String, dynamic> headers, {
    Map<String, dynamic>? requestBody,
  }) {
    _logger.i('URl => $url\nHeaders => $headers\nRequest Body => $requestBody');
  }

  void _logResponse(String url, Response response) {
    _logger.i(
      'Url => $url\nStatus Code => ${response.statusCode}\nHeaders => ${response.headers}\nBody => ${response.body}',
    );
  }
}
