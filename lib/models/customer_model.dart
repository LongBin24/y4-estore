class CustomerProfileModel {
  final String userId;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String? profilePicture;
  final DateTime updatedDate;

  const CustomerProfileModel({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    this.profilePicture,
    required this.updatedDate,
  });
}

class CustomerAddressModel {
  final String addressId;
  final String userId;
  final String recipientName;
  final String phoneNumber;
  final String address;
  final String city;
  final String province;
  final String postalCode;
  final bool defaultAddress;

  const CustomerAddressModel({
    required this.addressId,
    required this.userId,
    required this.recipientName,
    required this.phoneNumber,
    required this.address,
    required this.city,
    required this.province,
    required this.postalCode,
    this.defaultAddress = false,
  });
}