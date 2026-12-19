import 'package:flutter/foundation.dart';

abstract class BaseViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? error;

  Future<void> load();

  Future<void> runLoading(Future<void> Function() action) async {
    if (isLoading) return;

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await action();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
