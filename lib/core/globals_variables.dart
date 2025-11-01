import 'package:get/get.dart';
import 'package:superkeyadmin/models/user_entity.dart';
import 'package:superkeyadmin/models/transaction_entity.dart';

RxString roleSelected = "".obs;
RxString apiUrl = "http://localhost:3000".obs;
RxString requestedRole = "".obs;
UserEntity userEntity = UserEntity(id: "id", userName: "userName", password: "password", userEmail: "userEmail", userRole: roleSelected.value, totalKeys: 0, keysLeft: 0, children: [], transactionTransactionEntity: []);
Rx<UserEntity> selectedUser = userEntity.obs;
List<TransactionEntity> cachedTransaction= <TransactionEntity>[];
List<UserEntity> cachedUsers= <UserEntity>[];
int id =1 ;