/// User address model for delivery addresses
class UserAddress {
  final String id;
  final String label; // e.g., "Home", "Work", "Other"
  final String streetAddress;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final String phoneNumber;
  final bool isDefault;

  const UserAddress({
    required this.id,
    required this.label,
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.phoneNumber,
    this.isDefault = false,
  });

  factory UserAddress.fromMap(Map<String, dynamic> data, String id) {
    return UserAddress(
      id: id,
      label: data['label'] ?? 'Address',
      streetAddress: data['streetAddress'] ?? '',
      city: data['city'] ?? '',
      state: data['state'] ?? '',
      postalCode: data['postalCode'] ?? '',
      country: data['country'] ?? 'USA',
      phoneNumber: data['phoneNumber'] ?? '',
      isDefault: data['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'label': label,
      'streetAddress': streetAddress,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
      'phoneNumber': phoneNumber,
      'isDefault': isDefault,
    };
  }

  UserAddress copyWith({
    String? id,
    String? label,
    String? streetAddress,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    String? phoneNumber,
    bool? isDefault,
  }) {
    return UserAddress(
      id: id ?? this.id,
      label: label ?? this.label,
      streetAddress: streetAddress ?? this.streetAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  String get formattedAddress {
    return '$streetAddress, $city, $state $postalCode, $country';
  }
}

/// Payment card model for storing payment methods
class PaymentCard {
  final String id;
  final String cardHolderName;
  final String cardNumber; // Last 4 digits only for security
  final String cardType; // e.g., "Visa", "MasterCard", "Amex"
  final String expiryMonth;
  final String expiryYear;
  final bool isDefault;
  final DateTime createdAt;

  const PaymentCard({
    required this.id,
    required this.cardHolderName,
    required this.cardNumber,
    required this.cardType,
    required this.expiryMonth,
    required this.expiryYear,
    this.isDefault = false,
    required this.createdAt,
  });

  factory PaymentCard.fromMap(Map<String, dynamic> data, String id) {
    return PaymentCard(
      id: id,
      cardHolderName: data['cardHolderName'] ?? '',
      cardNumber: data['cardNumber'] ?? '',
      cardType: data['cardType'] ?? 'Unknown',
      expiryMonth: data['expiryMonth'] ?? '',
      expiryYear: data['expiryYear'] ?? '',
      isDefault: data['isDefault'] ?? false,
      createdAt: data['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cardHolderName': cardHolderName,
      'cardNumber': cardNumber,
      'cardType': cardType,
      'expiryMonth': expiryMonth,
      'expiryYear': expiryYear,
      'isDefault': isDefault,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  PaymentCard copyWith({
    String? id,
    String? cardHolderName,
    String? cardNumber,
    String? cardType,
    String? expiryMonth,
    String? expiryYear,
    bool? isDefault,
    DateTime? createdAt,
  }) {
    return PaymentCard(
      id: id ?? this.id,
      cardHolderName: cardHolderName ?? this.cardHolderName,
      cardNumber: cardNumber ?? this.cardNumber,
      cardType: cardType ?? this.cardType,
      expiryMonth: expiryMonth ?? this.expiryMonth,
      expiryYear: expiryYear ?? this.expiryYear,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  String get maskedCardNumber {
    if (cardNumber.length >= 4) {
      return '•••• •••• •••• ${cardNumber.substring(cardNumber.length - 4)}';
    }
    return '•••• •••• •••• ••••';
  }

  String get formattedExpiry {
    return '$expiryMonth/$expiryYear';
  }

  bool get isExpired {
    final now = DateTime.now();
    final expiryYearInt = int.tryParse(expiryYear) ?? 0;
    final expiryMonthInt = int.tryParse(expiryMonth) ?? 0;
    
    if (expiryYearInt == 0 || expiryMonthInt == 0) return true;
    
    final expiryDate = DateTime(expiryYearInt, expiryMonthInt + 1, 0);
    return now.isAfter(expiryDate);
  }
}

/// User personal details model
class UserPersonalDetails {
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;
  final DateTime? dateOfBirth;
  final String? gender;
  final String? bio;
  final String? profileImageUrl;

  const UserPersonalDetails({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    this.dateOfBirth,
    this.gender,
    this.bio,
    this.profileImageUrl,
  });

  factory UserPersonalDetails.fromMap(Map<String, dynamic> data) {
    return UserPersonalDetails(
      firstName: data['firstName'] ?? '',
      lastName: data['lastName'] ?? '',
      email: data['email'] ?? '',
      phoneNumber: data['phoneNumber'] ?? '',
      dateOfBirth: data['dateOfBirth'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['dateOfBirth'])
          : null,
      gender: data['gender'],
      bio: data['bio'],
      profileImageUrl: data['profileImageUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phoneNumber': phoneNumber,
      if (dateOfBirth != null) 'dateOfBirth': dateOfBirth!.millisecondsSinceEpoch,
      if (gender != null) 'gender': gender,
      if (bio != null) 'bio': bio,
      if (profileImageUrl != null) 'profileImageUrl': profileImageUrl,
    };
  }

  String get fullName => '$firstName $lastName';

  UserPersonalDetails copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    DateTime? dateOfBirth,
    String? gender,
    String? bio,
    String? profileImageUrl,
  }) {
    return UserPersonalDetails(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      bio: bio ?? this.bio,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }
}

/// Complete user profile model
class UserProfile {
  final String userId;
  final UserPersonalDetails personalDetails;
  final List<UserAddress> addresses;
  final List<PaymentCard> paymentCards;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserProfile({
    required this.userId,
    required this.personalDetails,
    this.addresses = const [],
    this.paymentCards = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserProfile.fromMap(Map<String, dynamic> data, String userId) {
    final addressesData = data['addresses'] as Map<String, dynamic>? ?? {};
    final paymentCardsData = data['paymentCards'] as Map<String, dynamic>? ?? {};

    return UserProfile(
      userId: userId,
      personalDetails: UserPersonalDetails.fromMap(data['personalDetails'] ?? {}),
      addresses: addressesData.entries
          .map((e) => UserAddress.fromMap(e.value as Map<String, dynamic>, e.key))
          .toList(),
      paymentCards: paymentCardsData.entries
          .map((e) => PaymentCard.fromMap(e.value as Map<String, dynamic>, e.key))
          .toList(),
      createdAt: data['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['createdAt'])
          : DateTime.now(),
      updatedAt: data['updatedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'personalDetails': personalDetails.toMap(),
      'addresses': {for (var a in addresses) a.id: a.toMap()},
      'paymentCards': {for (var c in paymentCards) c.id: c.toMap()},
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  UserAddress? get defaultAddress {
    try {
      return addresses.firstWhere((a) => a.isDefault);
    } catch (e) {
      return addresses.isNotEmpty ? addresses.first : null;
    }
  }

  PaymentCard? get defaultPaymentCard {
    try {
      return paymentCards.firstWhere((c) => c.isDefault);
    } catch (e) {
      return paymentCards.isNotEmpty ? paymentCards.first : null;
    }
  }

  UserProfile copyWith({
    String? userId,
    UserPersonalDetails? personalDetails,
    List<UserAddress>? addresses,
    List<PaymentCard>? paymentCards,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      userId: userId ?? this.userId,
      personalDetails: personalDetails ?? this.personalDetails,
      addresses: addresses ?? this.addresses,
      paymentCards: paymentCards ?? this.paymentCards,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
