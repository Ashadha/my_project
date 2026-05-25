import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._authService) {
    _init();
  }

  final AuthService _authService;
  StreamSubscription<firebase_auth.User?>? _authSubscription;
  
  firebase_auth.User? _user;
  bool _isLoading = true;

  bool get signedIn => _user != null;
  firebase_auth.User? get user => _user;
  bool get isLoading => _isLoading;

  void _init() {
    _authSubscription = _authService.authStateChanges.listen((user) {
      _user = user;
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> signIn(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _authService.signInWithEmailAndPassword(email, password);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(String email, String password, {String? displayName}) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _authService.createUserWithEmailAndPassword(email, password);
      if (displayName != null && displayName.isNotEmpty) {
        await _authService.updateProfile(displayName: displayName);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProfile(String displayName) async {
    await _authService.updateProfile(displayName: displayName);
    // Reload user manually to trigger listeners with updated display name
    await _user?.reload();
    _user = firebase_auth.FirebaseAuth.instance.currentUser;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}
