import 'transaction_entity.dart';

class UserEntity {
  String id;
  String userName;
  String password;
  String userEmail;
  String userRole;
  String? parentId;
  String? parentRole;
  String? qrUrl;
  String? phoneNumber;
  String? shopName;
  int totalKeys;
  int keysLeft;

  List<TransactionEntity> transactionTransactionEntity;
  List<String> children;

  UserEntity({
    required this.id,
    required this.userName,
    required this.password,
    required this.userEmail,
    required this.userRole,
    required this.totalKeys,
    required this.keysLeft,
    required this.children,
    required this.transactionTransactionEntity,
    this.shopName,
    this.qrUrl,
    this.phoneNumber,
    this.parentId,
    this.parentRole,
  });

  /// ✅ Convert UserEntity → JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'password': password,
      'userEmail': userEmail,
      'userRole': userRole,
      'parentId': parentId,
      'parentRole': parentRole,
      'totalKeys': totalKeys,
      'keysLeft': keysLeft,
      'children': children,
      'transactionTransactionEntity':
      transactionTransactionEntity.map((t) => t.toJson()).toList(),
    };
  }

  /// ✅ Convert JSON → UserEntity
  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] ?? '',
      userName: json['userName'] ?? '',
      password: json['password'] ?? '',
      userEmail: json['userEmail'] ?? '',
      userRole: json['userRole'] ?? '',
      shopName: json['shopName'] ?? '',
      qrUrl: json['qrUrl']??"",
      phoneNumber: json['phoneNumber']??'',
      parentId: json['parentId'],
      parentRole: json['parentRole'],
      totalKeys: json['totalKeys'] ?? 0,
      keysLeft: json['keysLeft'] ?? 0,
      children: (json['children'] as List?)?.map((e) => e.toString()).toList() ?? [],
      transactionTransactionEntity: (json['transactionTransactionEntity'] as List?)
          ?.map((e) => TransactionEntity.fromJson(e))
          .toList() ??
          [],
    );
  }
}
