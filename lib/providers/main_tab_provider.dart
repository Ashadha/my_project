import 'package:flutter/foundation.dart';

/// Bottom nav: 0 Home, 1 Cart, 2 Profile (Stitch mobile nav).
class MainTabProvider extends ChangeNotifier {
  int _index = 0;

  int get index => _index;

  void setIndex(int i) {
    if (i == _index) return;
    _index = i;
    notifyListeners();
  }
}
