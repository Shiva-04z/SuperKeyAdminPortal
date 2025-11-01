import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:superkeyadmin/features/register_user/night_bg.dart';
import 'package:superkeyadmin/features/register_user/register_user_controller.dart';

import '../../core/globals_variables.dart' as glbv;

class RegisterUserView extends GetView<RegisterPageController> {
  final RxBool isShowPassword = false.obs;
  final RxBool isShowConfirmPassword = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [Container(
        height: MediaQuery.of(Get.context!).size.height,
        width: MediaQuery.of(Get.context!).size.width,
          child: NightBg()),_buildBody()]),
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.grey[50],
    );
  }

  Widget _buildBody() {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  child: InkWell(
                    child: Icon(Icons.arrow_back_rounded, color: Colors.white,size: 24,),
                    onTap: () {
                      Get.back();
                    },
                  ),
                ),
              ),
            ],
          ),
        _buildRegisterCard(),
          SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildRegisterCard() {
    return Obx(() {
      return Container(
        width: 400,
        margin: EdgeInsets.symmetric(horizontal: 20),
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
            // Header with Role Info
            Container(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  Text(
                    "Create Account",
                    style: GoogleFonts.poppins(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 0.8,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Registering as ${glbv.requestedRole.value}",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),

            // White Container for Form
            Container(
              height: MediaQuery.of(Get.context!).size.height * 0.7,
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 28),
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
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // User Name Field
                    _buildFormField(
                      label: "Full Name",
                      icon: Icons.person_outline_rounded,
                      controller: controller.nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Name cannot be empty";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),

                    // User Email Field
                    _buildFormField(
                      label: "Email Address",
                      icon: Icons.email_outlined,
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email cannot be empty";
                        }
                        if (!value.contains('@') || !value.contains('.')) {
                          return "Enter a valid email address";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),

                    if (glbv.requestedRole.value == "Retailer")
                      _buildFormField(
                        label: "Shop Name",
                        icon: Icons.warehouse_rounded,
                        controller: controller.shopNameController,
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Shop Name cannot be empty";
                          }
                          return null;
                        },
                      ),

                    if (glbv.requestedRole.value == "Retailer")
                      _buildFormField(
                        label: "Phone Number",
                        icon: Icons.phone_android,
                        controller: controller.phoneController,
                        keyboardType: TextInputType.numberWithOptions(
                          signed: false,
                          decimal: false,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Phone number cannot be empty";
                          }
                          if (value.length != 10 || !(value.isPhoneNumber)) {
                            return "Please enter correct Number";
                          }
                          return null;
                        },
                      ),

                    // Password Field
                    _buildPasswordField(
                      label: "Password",
                      icon: Icons.lock_outline_rounded,
                      controller: controller.passwordController,
                      isPasswordVisible: isShowPassword.value,
                      onToggleVisibility: () {
                        isShowPassword.value = !isShowPassword.value;
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password cannot be empty";
                        }
                        if (value.length < 6) {
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),

                    // Confirm Password Field
                    _buildPasswordField(
                      label: "Confirm Password",
                      icon: Icons.lock_reset_rounded,
                      controller: controller.confirmPasswordController,
                      isPasswordVisible: isShowConfirmPassword.value,
                      onToggleVisibility: () {
                        isShowConfirmPassword.value =
                            !isShowConfirmPassword.value;
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please confirm your password";
                        }
                        if (value != controller.passwordController.text) {
                          return "Passwords do not match";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 28),

                    // Submit Button
                    Container(
                      width: double.infinity,
                      height: 54,
                      child:
                         ElevatedButton(
                                onPressed: () {
                                  controller.register();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepPurple[600],
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 4,
                                  shadowColor: Colors.deepPurple.withOpacity(
                                    0.4,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.app_registration_rounded,
                                      size: 22,
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      "Create Account",
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  // Helper widget for regular form fields
  Widget _buildFormField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey[300]!),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: validator,
            decoration: InputDecoration(
              prefixIcon: Container(
                padding: EdgeInsets.all(14),
                child: Icon(icon, color: Colors.deepPurple[600], size: 22),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              errorStyle: GoogleFonts.poppins(
                color: Colors.red[600],
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.grey[800],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // Special widget for password fields with visibility toggle
  Widget _buildPasswordField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required bool isPasswordVisible,
    required VoidCallback onToggleVisibility,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey[300]!),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: TextFormField(
            controller: controller,
            obscureText: !isPasswordVisible,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: validator,
            decoration: InputDecoration(
              prefixIcon: Container(
                padding: EdgeInsets.all(14),
                child: Icon(icon, color: Colors.deepPurple[600], size: 22),
              ),
              suffixIcon: IconButton(
                onPressed: onToggleVisibility,
                icon: Icon(
                  isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey[600],
                  size: 22,
                ),
                splashRadius: 20,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              errorStyle: GoogleFonts.poppins(
                color: Colors.red[600],
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.grey[800],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
