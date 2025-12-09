import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../models/result_model.dart';
import 'package:http/http.dart' as http;

class ResultsProvider extends ChangeNotifier {
  final ApiService api;
  List<ResultModel> _results = [];
  bool loading = false;
  ResultsProvider({required this.api});

  List<ResultModel> get results => _results;

  Future<void> fetchResults({int skip=0, int limit=50}) async {
    loading = true; notifyListeners();
    final res = await api.get('/results/', queryParams: {'skip': '$skip', 'limit': '$limit'});
    if (res.statusCode == 200) {
      final list = jsonDecode(res.body) as List;
      _results = list.map((e) => ResultModel.fromJson(e)).toList();
    } else {
      _results = [];
    }
    loading = false; notifyListeners();
  }

  Future<ResultModel?> analyzeImage(File imageFile) async {
    final streamed = await api.postMultipart('/results/analyze', imageFile);
    final resp = await http.Response.fromStream(streamed);
    if (resp.statusCode == 201) {
      final json = jsonDecode(resp.body);
      final r = ResultModel.fromJson(json);
      _results.insert(0, r);
      notifyListeners();
      return r;
    } else {
      return null;
    }
  }

  Future<ResultModel?> getResult(String id) async {
    final res = await api.get('/results/$id');
    if (res.statusCode == 200) {
      return ResultModel.fromJson(jsonDecode(res.body));
    }
    return null;
  }

  Future<bool> deleteResult(String id) async {
    final res = await api.delete('/results/$id');
    if (res.statusCode == 200) {
      _results.removeWhere((r) => r.id == id);
      notifyListeners();
      return true;
    }
    return false;
  }
}
