import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lottie/lottie.dart';
import 'package:superkeyadmin/features/login_page/login_page_controller.dart';

class LoginPageView extends GetView<LoginPageController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(11, 3, 71, 1),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Stack(
      children: [
        // Background Animation
        Container(
          height: MediaQuery.of(Get.context!).size.height,
          width: MediaQuery.of(Get.context!).size.width,
          child: Lottie.asset("assets/lottie/bg.json", fit: BoxFit.cover, repeat: false),
        ),

        Container(
          height: MediaQuery.of(Get.context!).size.height,
          width: MediaQuery.of(Get.context!).size.width,
          color: Colors.black.withOpacity(0.4),
        ),

        // Main Content
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [Center(child: _buildLoginCard())],
        ),
      ],
    );
  }

  Widget _buildLoginCard() {
    return Card(
      color: Colors.white.withOpacity(0.1),
      elevation: 100,
      child: Container(
        height: MediaQuery.of(Get.context!).size.height * 0.85,
        width: MediaQuery.of(Get.context!).size.width * 0.9,
        constraints: BoxConstraints(maxWidth: 450),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
             Center(child: CircleAvatar(radius : 40 ,child: Image.asset("assets/icons/login.png",fit: BoxFit.contain,))),
              SizedBox(height: 20),
              Center(
                child: Text(
                  "Welcome Back",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  "Sign in to continue",
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade300,
                    fontSize: 14,
                  ),
                ),
              ),
              SizedBox(height: 30),
              // User Type Tabs
              _buildUserTypeTabs(),
              SizedBox(height: 30),
              // Login Form
              _buildLoginForm(),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserTypeTabs() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            TabBar(
              controller: controller.tabController,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey.shade400,
              indicator: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade600, Colors.purple.shade600],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              labelStyle: GoogleFonts.poppins(
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),

              tabs: [
                Tab(

                  icon: Icon(Icons.admin_panel_settings, size: 18),
                  text: 'Super Admin',
                ),
                Tab(
                  icon: Icon(Icons.supervisor_account, size: 18),
                  text: 'Super Distributor',
                ),
                Tab(
                  icon: Icon(Icons.person, size: 18),
                  text: 'Distributor',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Email Field
          _buildEmailField(),
          SizedBox(height: 20),

          // Password Field
          _buildPasswordField(),
          SizedBox(height: 20),

          // Remember Me & Forgot Password
          _buildRememberMeAndForgot(),
          SizedBox(height: 30),

          // Login Button
          _buildLoginButton(),
        ],
      ),
    );
  }

  Widget _buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Email Address",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        SizedBox(height: 8),
        Obx(
              () => TextFormField(
            controller: controller.emailController,
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              enabled: true,
              hintText: "Enter your email",
              hintStyle: GoogleFonts.poppins(color: Colors.grey.shade500),
              prefixIcon: Icon(Icons.email_outlined, color: Colors.grey.shade400),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: controller.emailError.value.isEmpty
                      ? Colors.grey.shade600
                      : Colors.red,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.blue.shade400),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: controller.emailError.value.isEmpty
                      ? Colors.white
                      : Colors.red,
                ),
              ),
              filled: true,
              fillColor: Colors.black.withOpacity(0.3),
              errorText: controller.emailError.value.isEmpty
                  ? null
                  : controller.emailError.value,
              errorStyle: GoogleFonts.poppins(color: Colors.red, fontSize: 12),
            ),
            onChanged: (value) {
              controller.validateEmail(value);
              controller.checkFormValidity();
            },
            onTap: () {
              if (controller.emailError.value.isNotEmpty) {
                controller.emailError.value = "";
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Password",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        SizedBox(height: 8),
        Obx(
              () => TextFormField(
            controller: controller.passwordController,
            obscureText: controller.isObscureText.value,
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              hintText: "Enter your password",
              hintStyle: GoogleFonts.poppins(color: Colors.grey.shade500),
              enabled: true,
              prefixIcon: Icon(Icons.lock_outline, color: Colors.grey.shade400),
              suffixIcon: InkWell(
                onTap: () {
                  controller.isObscureText.value = !controller.isObscureText.value;
                },
                child: Icon(
                  controller.isObscureText.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: Colors.grey.shade400,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: controller.passwordError.value.isEmpty
                      ? Colors.grey.shade600
                      : Colors.red,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.blue.shade400),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: controller.passwordError.value.isEmpty
                      ? Colors.white
                      : Colors.red,
                ),
              ),
              filled: true,
              fillColor: Colors.black.withOpacity(0.3),
              errorText: controller.passwordError.value.isEmpty
                  ? null
                  : controller.passwordError.value,
              errorStyle: GoogleFonts.poppins(color: Colors.red, fontSize: 12),
            ),
            onChanged: (value) {
              controller.validatePassword(value);
              controller.checkFormValidity();
            },
            onTap: () {
              if (controller.passwordError.value.isNotEmpty) {
                controller.passwordError.value = "";
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRememberMeAndForgot() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Remember Me
        Obx(
              () => Row(
            children: [
              Container(
                width: 20,
                height: 20,
                child: Checkbox(
                  value: controller.rememberMe.value,
                  onChanged: (value) {
                    controller.rememberMe.value = value ?? false;
                  },
                  checkColor: Colors.white,
                  fillColor: MaterialStateProperty.resolveWith<Color>(
                        (Set<MaterialState> states) {
                      if (states.contains(MaterialState.selected)) {
                        return Colors.blue;
                      }
                      return Colors.grey.shade600;
                    },
                  ),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                ),
              ),
              SizedBox(width: 8),
              Text(
                "Remember me",
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade300,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),

        // Forgot Password
        TextButton(
          onPressed: () {
            // Add forgot password functionality
          },
          child: Text(
            "Forgot Password?",
            style: GoogleFonts.poppins(
              color: Colors.blue.shade300,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return Obx(
          () => Container(
        height: 50,
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            disabledBackgroundColor: Colors.grey.shade800,
            backgroundColor: controller.isFormValid.value
                ? Colors.blue.shade600
                : Colors.grey.shade600,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            shadowColor: controller.isFormValid.value
                ? Colors.blue.withOpacity(0.5)
                : Colors.transparent,
          ),
          onPressed: controller.isFormValid.value
              ? () {
            controller.login();
          }
              : null,
          child: controller.isLoading.value
              ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          )
              : Text(
            "Sign In",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }


}