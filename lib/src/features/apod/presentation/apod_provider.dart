import 'package:flutter/material.dart';
import 'package:myapp/src/features/apod/domain/apod.dart';
import 'package:myapp/src/features/apod/domain/i_apod_service.dart';

enum ApodState { initial, loading, loaded, error }

class ApodProvider with ChangeNotifier {
  final IApodService _apodService;
  Apod? _apod;
  ApodState _state = ApodState.initial;
  String? _errorMessage;

  ApodProvider(this._apodService);

  Apod? get apod => _apod;
  ApodState get state => _state;
  String? get errorMessage => _errorMessage;

  Future<void> fetchApod({String? date}) async {
    _state = ApodState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _apod = await _apodService.getApod(date: date);
      _state = ApodState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = ApodState.error;
    }
    notifyListeners();
  }
}
