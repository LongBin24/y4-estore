class CustomerAuthModel {
  final String userId;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String passwordHash;
  final DateTime createdDate;
  final String accountStatus;
  final DateTime? loginDate;
  final DateTime? lastLoginDate;
  final String? resetTokenHash;
  final DateTime? resetExpiryDate;
  final DateTime? resetDate;
  final DateTime? logoutDate;

  const CustomerAuthModel({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.passwordHash,
    required this.createdDate,
    this.accountStatus = 'Active',
    this.loginDate,
    this.lastLoginDate,
    this.resetTokenHash,
    this.resetExpiryDate,
    this.resetDate,
    this.logoutDate,
  });
}