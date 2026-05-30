import 'package:flutter/material.dart';

import '../models/pics_model.dart';
import '../services/api_service.dart';

class PicsProvider extends ChangeNotifier {
  List<PicsModel> photos = [];
  bool isLoading = false;

  Future<void> fetchPhotos() async {
    isLoading = true;
    notifyListeners();

    photos = await ApiService().fetchPics();

    isLoading = false;
    notifyListeners();
  }
}