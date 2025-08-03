import 'package:flutter/material.dart';
import 'package:testing/models/KontenPengguna.dart';
import 'package:testing/models/konten.dart';
import 'package:testing/services/contentService.dart';

class ContentProvider extends ChangeNotifier {
  final ContentService _contentService = ContentService();

  Future<bool> addArticle(Konten data) async {
    bool isSuccess = await _contentService.addArticle(data);
    notifyListeners();
    return isSuccess;
  }

  List<KontenPengguna>? _dataArticles;
  List<KontenPengguna>? get dataArticles => _dataArticles;

  Future<void> getDataArticles() async {
    _dataArticles = await _contentService.getDataArticles();
    notifyListeners();
  }

  List<Konten>? _dataVideos;
  List<Konten>? get dataVideos => _dataVideos;

  Future<void> getDataVideos() async {
    _dataVideos = await _contentService.getDataVideos();
    notifyListeners();
  }
}
