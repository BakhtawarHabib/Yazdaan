class UserModel {
  final String uid;
  final String name;
  final String email;
  final String contact;
  final String country;
  final String identityType;
  final String identityValue;
  final String address;
  final NextOfKin nextOfKin;
  final List<BankDetail> bankDetails;
  final bool isActive;
  final bool withdrawEnabled;
  final num referralLevel;
  final num initialCapital;
  final num currentCapital;
  final String? referredBy;
  final String creationDate;
  final Permissions permissions;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.contact,
    required this.country,
    required this.identityType,
    required this.identityValue,
    required this.address,
    required this.nextOfKin,
    required this.bankDetails,
    required this.isActive,
    required this.withdrawEnabled,
    required this.referralLevel,
    required this.initialCapital,
    required this.currentCapital,
    this.referredBy,
    required this.creationDate,
    required this.permissions,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'],
      name: json['name'],
      email: json['email'],
      contact: json['contact'],
      country: json['country'],
      identityType: json['identity_type'],
      identityValue: json['identity_value'],
      address: json['address'],
      nextOfKin: NextOfKin.fromJson(json['next_of_kin']),
      bankDetails: (json['bank_details'] as List)
          .map((e) => BankDetail.fromJson(e))
          .toList(),
      isActive: json['isActive'],
      withdrawEnabled: json['withdraw_enabled'],
      referralLevel: json['referral_level'],
      initialCapital: json['initial_capital'],
      currentCapital: json['current_capital'],
      referredBy: json['referred_by'],
      creationDate: json['creation_date'],
      permissions: Permissions.fromJson(json['permissions']),
    );
  }
}

class NextOfKin {
  final String number;
  final String idType;
  final String idValue;
  final String relation;
  final String fullName;

  NextOfKin({
    required this.number,
    required this.idType,
    required this.idValue,
    required this.relation,
    required this.fullName,
  });

  factory NextOfKin.fromJson(Map<String, dynamic> json) {
    return NextOfKin(
      number: json['number'],
      idType: json['id_type'],
      idValue: json['id_value'],
      relation: json['relation'],
      fullName: json['full_name'],
    );
  }
}

class BankDetail {
  final String id;
  final String accountTitle;
  final String bankName;
  final String iban;
  final bool isPrimary;

  BankDetail({
    required this.id,
    required this.accountTitle,
    required this.bankName,
    required this.iban,
    required this.isPrimary,
  });

  factory BankDetail.fromJson(Map<String, dynamic> json) {
    return BankDetail(
      id: json['id'],
      accountTitle: json['account_title'],
      bankName: json['bank_name'],
      iban: json['iban'],
      isPrimary: json['is_primary'],
    );
  }
}

class Permissions {
  final bool canViewReferrals;
  final bool canViewReferralDetails;
  final bool canViewSubReferrals;
  final bool canViewSubReferralDetails;
  final bool canWithdraw;

  Permissions({
    required this.canViewReferrals,
    required this.canViewReferralDetails,
    required this.canViewSubReferrals,
    required this.canViewSubReferralDetails,
    required this.canWithdraw,
  });

  factory Permissions.fromJson(Map<String, dynamic> json) {
    return Permissions(
      canViewReferrals: json['can_view_referrals'],
      canViewReferralDetails: json['can_view_referral_details'],
      canViewSubReferrals: json['can_view_sub_referrals'],
      canViewSubReferralDetails: json['can_view_sub_referral_details'],
      canWithdraw: json['can_withdraw'],
    );
  }
}
