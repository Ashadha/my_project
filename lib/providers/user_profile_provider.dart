import 'package:flutter/foundation.dart';
import '../models/user_profile.dart';
import '../services/firestore_service.dart';

class UserProfileProvider extends ChangeNotifier {
  final FirestoreService _firestoreService;
  String _userId;

  UserProfileProvider(this._firestoreService, this._userId) {
    if (_userId.isNotEmpty) {
      _loadUserProfile();
    }
  }

  UserProfile? _profile;
  List<UserAddress> _addresses = [];
  List<PaymentCard> _paymentCards = [];
  bool _isLoading = false;
  String? _error;

  UserProfile? get profile => _profile;
  List<UserAddress> get addresses => _addresses;
  List<PaymentCard> get paymentCards => _paymentCards;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get userId => _userId;
  UserAddress? get defaultAddress => _addresses.isNotEmpty
      ? _addresses.firstWhere((a) => a.isDefault, orElse: () => _addresses.first)
      : null;
  PaymentCard? get defaultPaymentCard => _paymentCards.isNotEmpty
      ? _paymentCards.firstWhere((c) => c.isDefault, orElse: () => _paymentCards.first)
      : null;

  void updateUserId(String newUserId) {
    if (newUserId != _userId && newUserId.isNotEmpty) {
      _userId = newUserId;
      _loadUserProfile();
    }
  }

  Future<void> _loadUserProfile() async {
    if (_userId.isEmpty) {
      debugPrint('UserProfileProvider: Cannot load profile - userId is empty');
      return;
    }
    
    _isLoading = true;
    notifyListeners();

    try {
      _profile = await _firestoreService.getUserProfile(_userId);
      _addresses = await _firestoreService.getUserAddresses(_userId);
      _paymentCards = await _firestoreService.getUserPaymentCards(_userId);
      _error = null;
    } catch (e) {
      _error = 'Failed to load profile: $e';
      debugPrint(_error);
    } finally {
      _isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  bool _isDisposed = false;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  Future<void> refresh() async {
    await _loadUserProfile();
  }

  // Address Management
  Future<void> addAddress(UserAddress address) async {
    try {
      await _firestoreService.addUserAddress(userId, address);
      await _loadUserProfile();
      _addresses = await _firestoreService.getUserAddresses(userId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add address: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  Future<void> updateAddress(UserAddress address) async {
    try {
      await _firestoreService.updateUserAddress(userId, address);
      _addresses = await _firestoreService.getUserAddresses(userId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update address: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  Future<void> deleteAddress(String addressId) async {
    try {
      await _firestoreService.deleteUserAddress(userId, addressId);
      _addresses.removeWhere((a) => a.id == addressId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete address: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  Future<void> setDefaultAddress(String addressId) async {
    try {
      final address = _addresses.firstWhere((a) => a.id == addressId);
      final updatedAddress = address.copyWith(isDefault: true);
      await _firestoreService.updateUserAddress(userId, updatedAddress);
      
      // Update local state
      _addresses = _addresses.map((a) {
        if (a.id == addressId) {
          return a.copyWith(isDefault: true);
        }
        return a.copyWith(isDefault: false);
      }).toList();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to set default address: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  // Payment Card Management
  Future<void> addPaymentCard(PaymentCard card) async {
    try {
      await _firestoreService.addPaymentCard(userId, card);
      _paymentCards = await _firestoreService.getUserPaymentCards(userId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add payment card: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  Future<void> updatePaymentCard(PaymentCard card) async {
    try {
      await _firestoreService.updatePaymentCard(userId, card);
      _paymentCards = await _firestoreService.getUserPaymentCards(userId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update payment card: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  Future<void> deletePaymentCard(String cardId) async {
    try {
      await _firestoreService.deletePaymentCard(userId, cardId);
      _paymentCards.removeWhere((c) => c.id == cardId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete payment card: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  Future<void> setDefaultPaymentCard(String cardId) async {
    try {
      final card = _paymentCards.firstWhere((c) => c.id == cardId);
      final updatedCard = card.copyWith(isDefault: true);
      await _firestoreService.updatePaymentCard(userId, updatedCard);
      
      // Update local state
      _paymentCards = _paymentCards.map((c) {
        if (c.id == cardId) {
          return c.copyWith(isDefault: true);
        }
        return c.copyWith(isDefault: false);
      }).toList();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to set default payment card: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  // Personal Details
  Future<void> updatePersonalDetails(UserPersonalDetails details) async {
    try {
      await _firestoreService.updatePersonalDetails(userId, details);
      await _loadUserProfile();
    } catch (e) {
      _error = 'Failed to update personal details: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  // Create initial profile
  Future<void> createInitialProfile(String email, String displayName) async {
    try {
      final names = displayName.split(' ');
      final firstName = names.isNotEmpty ? names.first : '';
      final lastName = names.length > 1 ? names.sublist(1).join(' ') : '';
      
      final profile = UserProfile(
        userId: userId,
        personalDetails: UserPersonalDetails(
          firstName: firstName,
          lastName: lastName,
          email: email,
          phoneNumber: '',
        ),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      await _firestoreService.saveUserProfile(userId, profile);
      await _loadUserProfile();
    } catch (e) {
      _error = 'Failed to create profile: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }
}
