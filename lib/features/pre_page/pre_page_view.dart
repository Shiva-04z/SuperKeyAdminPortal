import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:superkeyadmin/features/pre_page/pre_page_controller.dart';

class PrePageView extends GetView<PrePageController> {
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
          child: Lottie.asset(
            "assets/lottie/bg.json",
            fit: BoxFit.cover,
          ),
        ),
        
        Container(
          height: MediaQuery.of(Get.context!).size.height,
          width: MediaQuery.of(Get.context!).size.width,
          color: Colors.black.withOpacity(0.2),
        ),

        // Main Content
        SingleChildScrollView(
          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildHeader(),
                _buildRoleCards(),
                _buildFooter()
               
              ],
           
          ),
        ),
      ],
    );
  }

  Widget _buildCustomIcon(String img) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            Colors.blue.shade400,
            Colors.purple.shade400,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 40,
        backgroundColor: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(
            img,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 500;
        bool isTablet = constraints.maxWidth < 1200;

        if (isMobile) {
          return _buildMobileRoleCards();
        } else if (isTablet) {
          return _buildTabletRoleCards();
        } else {
          return _buildDesktopRoleCards();
        }
      },
    );
  }

  Widget _buildDesktopRoleCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 80),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _buildRoleCard(
              _buildCustomIcon("assets/icons/admin.png"),
              "Super Admin",
              "App owner with full system control. Manages key distribution, provides platform support, and oversees the entire EMI protection ecosystem.",
              Colors.red.shade400,
            ),
          ),
          Expanded(
            child: _buildRoleCard(
              _buildCustomIcon("assets/icons/super_distibute.png"),
              "Super Distributor",
              "Controls regional distributors and manages key allocation flow. Monitors distributor performance and ensures smooth key distribution across territories.",
              Colors.orange.shade400,
            ),
          ),
          Expanded(
            child: _buildRoleCard(
              _buildCustomIcon("assets/icons/distibute.png"),
              "Distributor",
              "Manages retailer networks and distributes keys to retailers. Handles local inventory and ensures proper key allocation to retail partners.",
              Colors.green.shade400,
            ),
          ),
          Expanded(
            child: _buildRoleCard(
              _buildCustomIcon("assets/icons/retail.png"),
              "Retailer",
              "Sells EMI protection keys directly to customers. Manages point-of-sale transactions and provides end-customer support.",
              Colors.blue.shade400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletRoleCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: _buildRoleCard(
                  _buildCustomIcon("assets/icons/admin.png"),
                  "Super Admin",
                  "App owner with full system control and key distribution oversight.",
                  Colors.red.shade400,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: _buildRoleCard(
                  _buildCustomIcon("assets/icons/super_distibute.png"),
                  "Super Distributor",
                  "Controls regional distributors and manages key allocation flow.",
                  Colors.orange.shade400,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: _buildRoleCard(
                  _buildCustomIcon("assets/icons/distibute.png"),
                  "Distributor",
                  "Manages retailer networks and distributes keys to retail partners.",
                  Colors.green.shade400,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: _buildRoleCard(
                  _buildCustomIcon("assets/icons/retail.png"),
                  "Retailer",
                  "Sells EMI protection keys directly to end customers.",
                  Colors.blue.shade400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileRoleCards() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          _buildRoleCard(
            _buildCustomIcon("assets/icons/admin.png"),
            "Super Admin",
            "App owner with full system control and key distribution oversight.",
            Colors.red.shade400,
          ),
          SizedBox(height: 20),
          _buildRoleCard(
            _buildCustomIcon("assets/icons/super_distibute.png"),
            "Super Distributor",
            "Controls regional distributors and manages key allocation flow.",
            Colors.orange.shade400,
          ),
          SizedBox(height: 20),
          _buildRoleCard(
            _buildCustomIcon("assets/icons/distibute.png"),
            "Distributor",
            "Manages retailer networks and distributes keys to retail partners.",
            Colors.green.shade400,
          ),
          SizedBox(height: 20),
          _buildRoleCard(
            _buildCustomIcon("assets/icons/retail.png"),
            "Retailer",
            "Sells EMI protection keys directly to end customers.",
            Colors.blue.shade400,
          ),
        ],
      ),
    );
  }

  Widget _buildRoleCard(Widget icon, String role, String roleDes, Color accentColor) {
    RxBool isHovering = false.obs;

    return Obx(
          () => MouseRegion(
        onEnter: (_) => isHovering.value = true,
        onExit: (_) => isHovering.value = false,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: isHovering.value
                ? LinearGradient(
              colors: [
                accentColor.withOpacity(0.3),
                Colors.white.withOpacity(0.2),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : LinearGradient(
              colors: [
                Colors.white.withOpacity(0.1),
                Colors.white.withOpacity(0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isHovering.value ? accentColor : Colors.white.withOpacity(0.1),
              width: isHovering.value ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isHovering.value ? 0.3 : 0.1),
                blurRadius: isHovering.value ? 20 : 10,
                spreadRadius: isHovering.value ? 2 : 1,
                offset: Offset(0, isHovering.value ? 8 : 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                // Handle role selection
               controller.navigateToLogin(role);
              },
              borderRadius: BorderRadius.circular(24),
              child: Container(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon
                    AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      transform: Matrix4.identity()
                        ..scale(isHovering.value ? 1.1 : 1.0),
                      child: icon,
                    ),

                    SizedBox(height: 20),

                    // Role Title
                    Text(
                      role,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        letterSpacing: 0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 12),

                    // Role Description
                    Text(
                      roleDes,
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 14,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: 20),

                    // Arrow Button
                    AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: isHovering.value ? 70 : 60,
                      height: isHovering.value ? 70 : 60,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            accentColor,
                            accentColor.withOpacity(0.8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: accentColor.withOpacity(0.4),
                            blurRadius: isHovering.value ? 15 : 8,
                            spreadRadius: isHovering.value ? 3 : 1,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: isHovering.value ? 30 : 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.15),
            Colors.white.withOpacity(0.05),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Text(
            controller.head,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 48,
              letterSpacing: 1.2,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: Offset(2, 2),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text(
            "Select your position to access the appropriate dashboard and features",
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(0.8),
              fontSize: 16,
              fontWeight: FontWeight.w300,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Copyright Statement
          Text(
            "© 2025 SuperKey EMI Protection. All Rights Reserved.",
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),

          SizedBox(height: 12),

          // Legal Links with hover effects
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildHoverableLegalLink("Privacy Policy", Icons.privacy_tip),
              Container(
                width: 1,
                height: 16,
                margin: EdgeInsets.symmetric(horizontal: 16),
                color: Colors.white.withOpacity(0.3),
              ),
              _buildHoverableLegalLink("Terms & Conditions", Icons.description),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHoverableLegalLink(String text, IconData icon) {
    final isHovering = false.obs;

    return Obx(
          () => MouseRegion(
        onEnter: (_) => isHovering.value = true,
        onExit: (_) => isHovering.value = false,
        child: TextButton(
          onPressed: () {
            // Handle navigation to legal pages
            if (text == "Privacy Policy") {
              // Get.to(() => PrivacyPolicyPage());
            } else {
              // Get.to(() => TermsConditionsPage());
            }
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 14,
                color: isHovering.value
                    ? Colors.white
                    : Colors.white.withOpacity(0.7),
              ),
              SizedBox(width: 6),
              Text(
                text,
                style: GoogleFonts.poppins(
                  color: isHovering.value
                      ? Colors.white
                      : Colors.white.withOpacity(0.7),
                  fontSize: 12,
                  fontWeight: isHovering.value ? FontWeight.w500 : FontWeight.w400,
                  decoration: isHovering.value ? TextDecoration.underline : TextDecoration.none,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}