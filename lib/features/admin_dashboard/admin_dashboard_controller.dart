import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:superkeyadmin/core/globals_variables.dart';
import 'package:superkeyadmin/features/admin_dashboard/admin_dashboard_service.dart';
import 'package:superkeyadmin/models/user_entity.dart';

import '../../core/globals_variables.dart' as glbv;
import '../../navigation/routes_constant.dart';

class AdminDashboardController extends GetxController{
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Rx<UserEntity> userEntity =  glbv.userEntity.obs;
  final isLoading = false.obs;
  void openDrawer()
  {
    scaffoldKey.currentState?.openDrawer();
  }


  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
   userEntity =  glbv.userEntity.obs;
    _loadValue();
  }

  @override
  void onInit() {
    // TODO: implement onInit

    super.onInit();

    _loadValue();

  }

  _loadValue()async

  {
    isLoading.value = true;
    userEntity.value = await AdminDashboardService.load();
    isLoading.value = false;
  }

  Widget _buildRoleCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 24,
                ),
              ),
              SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              Spacer(),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.grey[400],
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }




  generateKeys() {
    TextEditingController textEditingController = TextEditingController();
    TextEditingController commentController = TextEditingController();

    Get.defaultDialog(
      title: "",
      backgroundColor: Colors.transparent,
      radius: 0,
      content: Container(
        width: 350,
        height: 450,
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
              child: Text(
                "Generate Keys",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ),

            // White Container for Form
            Expanded(
              child: Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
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
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Amount Field
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: TextFormField(
                        controller: textEditingController,
                        keyboardType: TextInputType.number,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          labelText: "Number of Keys",
                          hintText: "Enter amount (max 9999)",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.vpn_key_rounded),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter amount";
                          }
                          int? num = int.tryParse(value);
                          if (num == null) {
                            return "Please enter valid number";
                          }
                          if (num >= 10000) {
                            return "Amount must be less than 10000";
                          }
                          return null;
                        },
                      ),
                    ),

                    // Comment Field
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: TextFormField(
                        controller: commentController,
                        decoration: InputDecoration(
                          labelText: "Comment (Optional)",
                          hintText: "Add a comment",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.comment_rounded),
                        ),
                        maxLines: 2,
                      ),
                    ),

                    // Generate Button
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: ElevatedButton(
                        onPressed: () {
                          // Validate amount
                          String? validationError;
                          if (textEditingController.text.isEmpty) {
                            validationError = "Please enter amount";
                          } else {
                            int? num = int.tryParse(textEditingController.text);
                            if (num == null) {
                              validationError = "Please enter valid number";
                            } else if (num >= 10000) {
                              validationError = "Amount must be less than 10000";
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

                          // Generate keys
                          int amount = int.parse(textEditingController.text);
                          String comment = commentController.text;

                          // Call admin service
                         AdminDashboardService.generateKey(amount, comment: comment);

                          Get.back(); // Close dialog
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 5,
                        ),
                        child: Text(
                          "Generate Keys",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  registerUser()
  {
    Get.defaultDialog(
      title: "",
      backgroundColor: Colors.transparent,
      radius: 0,
      content: Container(
        width: 350,
        height: 400,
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
              child: Text(
                "Select User Type",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ),

            // White Container for Roles
            Expanded(
              child: Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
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
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Super Distributor
                    if(glbv.userEntity.userRole=="admin")
                    _buildRoleCard(
                      icon: Icons.star_rounded,
                      title: "Super Distributor",
                      color: Colors.deepPurple,
                      onTap: () {
                        glbv.requestedRole.value = "superdistributor";
                        Get.toNamed(RoutesConstant.registerPage);
                      },
                    ),

                    // Distributor
                    if(glbv.userEntity.userRole=="admin"||glbv.userEntity.userRole=="superdistributor")
                    _buildRoleCard(
                      icon: Icons.people_rounded,
                      title: "Distributor",
                      color: Colors.purple,
                      onTap: () {
                        glbv.requestedRole.value = "distributor";
                        Get.toNamed(RoutesConstant.registerPage);
                      },
                    ),

                    // Retailer
                    _buildRoleCard(
                      icon: Icons.store_rounded,
                      title: "Retailer",
                      color: Colors.blue,
                      onTap: () {
                        glbv.requestedRole.value = "Retailer";
                        Get.toNamed(RoutesConstant.registerPage);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

//
  }





  void transferKeys() {
    if (glbv.userEntity.userRole == "admin") {
      Get.defaultDialog(
        title: "",
        backgroundColor: Colors.transparent,
        radius: 0,
        content: Container(
          width: 380,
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
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 25,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.vpn_key_rounded,
                      color: Colors.white,
                      size: 50,
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Key Management",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.8,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Choose your action",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),

              // White Container for Options
              Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Transfer Keys Button
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.back(); // Close dialog
                          Get.toNamed(RoutesConstant.userList);
                        },
                        icon: Icon(Icons.swap_horiz_rounded, size: 22),
                        label: Text(
                          "Transfer Keys",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple[600],
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          shadowColor: Colors.deepPurple.withOpacity(0.3),
                        ),
                      ),
                    ),

                    SizedBox(height: 12),

                    // Generate Keys Button
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.back(); // Close dialog
                          _generateKeys();
                        },
                        icon: Icon(Icons.key_rounded, size: 22),
                        label: Text(
                          "Generate New Keys",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple[500],
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          shadowColor: Colors.purple.withOpacity(0.3),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),

                    // Info Text
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_rounded, color: Colors.blue[600], size: 18),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Transfer keys to users or generate new key pairs",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      // For non-admin users
      Get.defaultDialog(
        title: "",
        backgroundColor: Colors.transparent,
        radius: 0,
        content: Container(
          width: 380,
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
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 25,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.vpn_key_rounded,
                      color: Colors.white,
                      size: 50,
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Key Management",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.8,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Choose your action",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),

              // White Container for Options
              Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Transfer Keys Button
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.back(); // Close dialog
                          Get.toNamed(RoutesConstant.userList);
                        },
                        icon: Icon(Icons.swap_horiz_rounded, size: 22),
                        label: Text(
                          "Transfer Keys",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple[600],
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          shadowColor: Colors.deepPurple.withOpacity(0.3),
                        ),
                      ),
                    ),

                    SizedBox(height: 12),

                    // Generate Keys Button
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.back(); // Close dialog
                          _requestKeyTransferFromParent();
                        },
                        icon: Icon(Icons.key_rounded, size: 22),
                        label: Text(
                          "Request New Keys",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple[500],
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          shadowColor: Colors.purple.withOpacity(0.3),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),

                    // Info Text
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_rounded, color: Colors.blue[600], size: 18),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Transfer keys to users or generate new key pairs",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

// Generate Keys Function
  void _generateKeys() {
    generateKeys();
  }

// Request Key Transfer Function
  void _requestKeyTransferFromParent() {

    Get.back(); // Close dialog

    // Implement request logic here
    Get.snackbar(
      "📨 Request Sent",
      "Key transfer request sent to parent account",
      backgroundColor: Colors.blue[600]!,
      colorText: Colors.white,
    );

    // Your request logic
    // controller.requestKeyTransfer();
  }

























}

class ChartData {
  final String x;
  final double y;
  final Color color;

  ChartData(this.x, this.y, this.color);
}