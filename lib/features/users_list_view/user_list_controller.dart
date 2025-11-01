import 'package:get/get.dart';
import 'package:superkeyadmin/features/users_list_view/user_list_service.dart';
import 'package:superkeyadmin/models/user_entity.dart';
import 'package:flutter/material.dart';

import '../../core/globals_variables.dart' as glbv;

class UserListController extends GetxController {
  RxList<UserEntity> children = <UserEntity>[].obs;
  List<UserEntity> users = <UserEntity>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    _loadValues();
  }

  void _loadValues() async {
    users = glbv.cachedUsers;
    if (users.isEmpty) {
      isLoading.value = true;
    }
    users = await UserListService.getList(
      glbv.userEntity.userRole + "-" + glbv.userEntity.userEmail,
    );
    isLoading.value = false;
  }

  void transferKeysToUser(UserEntity user) {
    TextEditingController keysController = TextEditingController();
    TextEditingController commentController = TextEditingController();
    RxBool isTransferStarted = false.obs;
    RxBool isSucess = false.obs;

    Get.defaultDialog(
      title: "",
      backgroundColor: Colors.transparent,
      radius: 0,
      content: Obx(
        () =>
            (isSucess.value)
                ? Container(
                  width: 400,
                  height: 500,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.green[600]!,
                        Colors.green[500]!,
                        Colors.lightGreen[700]!,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        color: Colors.white,
                        size: 80,
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Transfer Successful!",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        "${keysController.text} keys have been successfully\ntransferred to ${user.userName}",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      SizedBox(height: 30),
                      Container(
                        width: 200,
                        child: ElevatedButton(
                          onPressed: () => Get.back(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "Done",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.green[700],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
                : (isTransferStarted.value)
                ? Container(
                  width: 400,
                  height: 500,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.deepPurple[600]!,
                        Colors.purple[500]!,
                        Colors.blue[700]!,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Transferring Keys...",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Please wait while we process your request",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                )
                : Container(
                  width: 400,
                  height: 500,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.deepPurple[600]!,
                        Colors.purple[500]!,
                        Colors.blue[700]!,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header
                      Container(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Icon(
                              Icons.swap_horiz_rounded,
                              color: Colors.white,
                              size: 40,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Transfer Keys",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // White Container for Form
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.all(20),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 20,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 15,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // User Info
                              Container(
                                padding: EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    _buildTransferDetail("User", user.userName),
                                    _buildTransferDetail(
                                      "Email",
                                      user.userEmail,
                                    ),
                                    _buildTransferDetail("Role", user.userRole),
                                  ],
                                ),
                              ),

                              // Form Fields
                              Column(
                                children: [
                                  // Keys Amount Field
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    child: TextFormField(
                                      controller: keysController,
                                      keyboardType: TextInputType.number,
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      decoration: InputDecoration(
                                        labelText: "Number of Keys",
                                        hintText: "Enter keys to transfer",
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        prefixIcon: Icon(
                                          Icons.vpn_key_rounded,
                                          color: Colors.deepPurple,
                                        ),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Please enter number of keys";
                                        }
                                        int? num = int.tryParse(value);
                                        if (num == null) {
                                          return "Please enter valid number";
                                        }
                                        if (num <= 0) {
                                          return "Must be greater than 0";
                                        }
                                        return null;
                                      },
                                    ),
                                  ),

                                  SizedBox(height: 16),

                                  // Comment Field
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    child: TextFormField(
                                      controller: commentController,
                                      decoration: InputDecoration(
                                        labelText: "Comment (Optional)",
                                        hintText: "Add transfer comment",
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        prefixIcon: Icon(
                                          Icons.comment_rounded,
                                          color: Colors.purple,
                                        ),
                                      ),
                                      maxLines: 2,
                                    ),
                                  ),
                                ],
                              ),

                              // Action Buttons
                              Row(
                                children: [
                                  // Cancel Button
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      child: OutlinedButton(
                                        onPressed: () => Get.back(),
                                        style: OutlinedButton.styleFrom(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 16,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          side: BorderSide(
                                            color: Colors.deepPurple,
                                          ),
                                        ),
                                        child: Text(
                                          "Cancel",
                                          style: TextStyle(
                                            color: Colors.deepPurple,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(width: 12),

                                  // Transfer Button
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      child: ElevatedButton(
                                        onPressed: () async {
                                          // Validate keys amount
                                          String? validationError;
                                          if (keysController.text.isEmpty) {
                                            validationError =
                                                "Please enter number of keys";
                                          } else {
                                            int? num = int.tryParse(
                                              keysController.text,
                                            );
                                            if (num == null) {
                                              validationError =
                                                  "Please enter valid number";
                                            } else if (num <= 0) {
                                              validationError =
                                                  "Must be greater than 0";
                                            }
                                          }

                                          if (validationError != null) {
                                            Get.snackbar(
                                              "Error",
                                              validationError,
                                              backgroundColor: Colors.red,
                                              colorText: Colors.white,
                                            );
                                            return;
                                          }

                                          int keys = int.parse(
                                            keysController.text,
                                          );
                                          String comment =
                                              commentController.text;
                                          isTransferStarted.value = true;
                                          isSucess.value =
                                              await UserListService.transferKeys(
                                                "${user.userRole}-${user.userEmail}",
                                                keys,
                                                comment,
                                              );
                                          isTransferStarted.value = false;
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.deepPurple,
                                          padding: EdgeInsets.symmetric(
                                            vertical: 16,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          elevation: 5,
                                        ),
                                        child: Text(
                                          "Transfer Keys",
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
      ),
    );
  }

  // Helper method for transfer details
  Widget _buildTransferDetail(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            "$label: ",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: Colors.grey.shade800),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final searchQuery = ''.obs;
  final viewType = 0.obs; // 0: List, 1: Grid 2, 2: Grid 3

  List<UserEntity> get filteredUsers {
    if (searchQuery.isEmpty) return users;
    return users.where((user) {
      final query = searchQuery.value.toLowerCase();
      return user.userName.toLowerCase().contains(query) ||
          user.userEmail.toLowerCase().contains(query) ||
          user.userRole.toLowerCase().contains(query);
    }).toList();
  }

  bool get isGridView => viewType.value > 0;

  int get gridCrossAxisCount => viewType.value == 1 ? 3 : 3;

  void searchUsers(String query) {
    searchQuery.value = query;
  }

  void clearSearch() {
    searchQuery.value = '';
  }

  void toggleViewType() {
    viewType.value = (viewType.value + 1) % 2;
  }

  void refreshData() {
    // Implement data refresh logic
  }

  // Add your existing controller methods here
}
