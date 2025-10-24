import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/request/request.dart';
import 'package:get_storage/get_storage.dart';
import '../commons/common_model.dart';
import '../constants/app_constants.dart';

abstract class ApiServiceProvider extends GetConnect {
  JsonEncoder jsonEncoder = const JsonEncoder.withIndent('   ');
  final String _baseUrl = appBaseUrl;
  final storage = GetStorage();

  @override
  Future<void> onReady() async {
    httpClient.baseUrl = _baseUrl;
    httpClient.timeout = const Duration(seconds: 25);

    String token = storage.read('auth_token') ?? "";

    httpClient.addResponseModifier((request, response) async {
      return response;
    });

    httpClient.addAuthenticator((Request request) async {
      request.headers["platform"] = Platform.isAndroid ? "android" : "ios";
      request.headers["Content-Type"] = "multipart/form-data";
      request.headers["Accept"] = "application/json";
      request.headers["token"] = token;
      return request;
    });

    httpClient.maxAuthRetries = 3;
  }

  // GET
  Future<dynamic> getMethod(
    String url, {
    Map<String, String>? headers,
    String? contentType,
    Map<String, dynamic>? query,
  }) async {
    try {
      final result =
          await httpClient.get(url, contentType: contentType, query: query);

      log("GET $url");
      log("Status: ${result.statusCode}");
      log("Body: ${result.bodyString}");

      return _handleResponse(result);
    } on TimeoutException {
      return CommonResponseModel(
          message: "Request timed out. Please try again.");
    } on SocketException {
      return CommonResponseModel(message: "No internet connection.");
    } on HttpException {
      return CommonResponseModel(message: "Couldn't find the resource.");
    } catch (e) {
      return CommonResponseModel(message: e.toString());
    }
  }

  // POST
  Future<dynamic> postMethod(
    String url,
    dynamic body, {
    String? contentType,
    Map<String, String>? headers,
    Map<String, dynamic>? query,
    Progress? uploadProgress,
  }) async {
    try {
      final result = await post(
        url,
        body,
        query: query,
        contentType: contentType,
        uploadProgress: uploadProgress,
      );

      log("POST $url");
      log("Status: ${result.statusCode}");
      log("Body: ${result.bodyString}");

      return _handleResponse(result);
    } on TimeoutException {
      return CommonResponseModel(
          message: "Request timed out. Please try again.");
    } on SocketException {
      return CommonResponseModel(message: "No internet connection.");
    } on HttpException {
      return CommonResponseModel(message: "Couldn't find the resource.");
    } catch (e) {
      log("POST Error: $e");
      return CommonResponseModel(message: e.toString());
    }
  }

  // PUT
  Future<dynamic> putMethod(
    String url,
    dynamic body, {
    String? contentType,
    Map<String, String>? headers,
    Map<String, dynamic>? query,
    Progress? uploadProgress,
  }) async {
    try {
      final result = await put(
        url,
        body,
        query: query,
        headers: headers,
        contentType: contentType,
        uploadProgress: uploadProgress,
      );

      log("PUT $url");
      log("Status: ${result.statusCode}");
      log("Body: ${result.bodyString}");

      return _handleResponse(result);
    } on TimeoutException {
      return CommonResponseModel(
          message: "Request timed out. Please try again.");
    } on SocketException {
      return CommonResponseModel(message: "No internet connection.");
    } on HttpException {
      return CommonResponseModel(message: "Couldn't find the resource.");
    } catch (e) {
      return CommonResponseModel(message: e.toString());
    }
  }

  // DELETE
  Future<dynamic> deleteMethod(
    String url, {
    Map<String, String>? headers,
    String? contentType,
    Map<String, dynamic>? query,
  }) async {
    try {
      final result = await delete(
        url,
        query: query,
        headers: headers,
        contentType: contentType,
      );

      log("DELETE $url");
      log("Status: ${result.statusCode}");
      log("Body: ${result.bodyString}");

      return _handleResponse(result);
    } on TimeoutException {
      return CommonResponseModel(
          message: "Request timed out. Please try again.");
    } on SocketException {
      return CommonResponseModel(message: "No internet connection.");
    } on HttpException {
      return CommonResponseModel(message: "Couldn't find the resource.");
    } catch (e) {
      return CommonResponseModel(message: e.toString());
    }
  }

  // PATCH
  Future<dynamic> patchMethod(String url, dynamic body,
      {String? contentType,
      Map<String, String>? headers,
      Map<String, dynamic>? query,
      Progress? uploadProgress}) async {
    try {
      final result = await patch(
        url,
        body,
        query: query,
        headers: headers,
        contentType: contentType,
        uploadProgress: uploadProgress,
      );

      log("PATCH $url");
      log("Status: ${result.statusCode}");
      log("Body: ${result.bodyString}");

      return _handleResponse(result);
    } on TimeoutException {
      return CommonResponseModel(
          message: "Request timed out. Please try again.");
    } on SocketException {
      return CommonResponseModel(message: "No internet connection.");
    } on HttpException {
      return CommonResponseModel(message: "Couldn't find the resource.");
    } catch (e) {
      return CommonResponseModel(message: e.toString());
    }
  }

  /// Common response handler
  dynamic _handleResponse(Response result) {
    try {
      print(result.status.code);
      if (result.body != null) {
        if (result.status.isOk) {
          return result.body;
        } else {
          return CommonResponseModel.fromMap(result.body);
        }
      } else if (result.bodyString != null && result.bodyString!.isNotEmpty) {
        final decoded = jsonDecode(result.bodyString!);
        return CommonResponseModel.fromMap(decoded);
      } else {
        return CommonResponseModel(
          message: "There is an issue on our side. Please try again later.",
        );
      }
    } catch (e) {
      print(e);
      return CommonResponseModel(
          message: "Invalid response format from server.");
    }
  }
}
