import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'secure_storage.dart';

class ApiService {
  final SecureStorage storage;
  ApiService(this.storage);
  static const String baseUrl = "http://192.168.18.8:8000"; // ajusta
  static const String apiPrefix = "/api/v1";

  Future<http.Response> postJson(
    String path,
    Map body, {
    Map<String, String>? headers,
  }) {
    final url = Uri.parse("$baseUrl$apiPrefix$path");
    final h = {'Content-Type': 'application/json', ...?headers};
    return http.post(url, headers: h, body: jsonEncode(body));
  }

  Future<http.StreamedResponse> postMultipart(
    String path,
    File file, {
    Map<String, String>? fields,
  }) async {
    final url = Uri.parse("$baseUrl$apiPrefix$path");
    final request = http.MultipartRequest('POST', url);
    final token = await storage.getAccessToken();
    if (token != null) request.headers['Authorization'] = 'Bearer $token';

    final mimeType = lookupMimeType(file.path) ?? 'application/octet-stream';
    final parts = mimeType.split('/');
    final fileStream = http.MultipartFile.fromBytes(
      'image',
      await file.readAsBytes(),
      filename: file.path.split("/").last,
      contentType: MediaType(parts[0], parts[1]),
    );
    request.files.add(fileStream);
    if (fields != null) request.fields.addAll(fields);
    return request.send();
  }

  Future<http.Response> get(
    String path, {
    Map<String, String>? queryParams,
  }) async {
    final uri = Uri.parse(
      "$baseUrl$apiPrefix$path",
    ).replace(queryParameters: queryParams);
    final token = await storage.getAccessToken();
    final headers = <String, String>{};
    if (token != null) headers['Authorization'] = 'Bearer $token';
    return http.get(uri, headers: headers);
  }

  Future<http.Response> delete(String path) async {
    final uri = Uri.parse("$baseUrl$apiPrefix$path");
    final token = await storage.getAccessToken();
    final headers = <String, String>{};
    if (token != null) headers['Authorization'] = 'Bearer $token';
    return http.delete(uri, headers: headers);
  }
}
