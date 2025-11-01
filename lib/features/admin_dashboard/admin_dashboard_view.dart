import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:superkeyadmin/features/admin_dashboard/admin_dashboard_controller.dart';
import 'package:superkeyadmin/navigation/routes_constant.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../core/globals_variables.dart' as glbv;

class AdminDashboardView extends GetView<AdminDashboardController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      // drawer: _buildDrawer(),
      backgroundColor: _getBackgroundColor(),
      body: _buildBody(context),
    );
  }


  Widget _buildDrawer()
  {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          _buildDrawerHeader()
        ],
      ) ,
      width: 200,

    );
  }
  Widget _buildDrawerHeader()
  {
    return DrawerHeader(child: Container(child: Text("hi"),));
  }


  Widget _buildRadialBar() {
    // Calculate real values based on your data
    final RxInt totalUsers = glbv.userEntity.children.length.obs;
    final RxInt totalKeys = glbv.userEntity.totalKeys.obs;
    final RxInt totalTransactions = glbv.userEntity.transactionTransactionEntity.length.obs;

    // Calculate percentages for the chart (you can adjust the max values as needed)
    final double usersPercentage = 33.33;
    final double keysPercentage = 33.33;
    final double transactionsPercentage = 33.33;

    return Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],),
      height: 175,
     constraints: BoxConstraints(maxWidth: 500),
      child: Obx(
      ()=> SfCircularChart(
          margin: EdgeInsets.zero,
          legend: Legend(
            isVisible: true,
            position: LegendPosition.right,
            overflowMode: LegendItemOverflowMode.wrap,
            textStyle: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          series: <CircularSeries>[
            DoughnutSeries<ChartData, String>(
              dataSource: [
                ChartData('Users', usersPercentage, Colors.blue.shade600, totalUsers.value),
                ChartData('Keys', keysPercentage, Colors.green.shade600, totalKeys.value),
                ChartData('Transactions', transactionsPercentage, Colors.orange.shade600, totalTransactions.value),
              ],
              xValueMapper: (ChartData data, _) => data.x,
              yValueMapper: (ChartData data, _) => data.y,
              pointColorMapper: (ChartData data, _) => data.color,
              innerRadius: '50%', // Makes it a donut chart
              dataLabelSettings: DataLabelSettings(
                isVisible: true,
                labelPosition: ChartDataLabelPosition.inside,
                textStyle: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                builder: (dynamic data, dynamic point, dynamic series, int pointIndex, int seriesIndex) {
                  return Text('${data.actualValue}');
                },
              ),
              enableTooltip: true,

            )
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    return Colors.grey.shade50;
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.purple.shade50,
      elevation: 2,
      shadowColor: Colors.black12,
      title: Obx(
          ()=> Text(
          "${controller.userEntity.value.userRole.toUpperCase()}'s Dashboard",
          style: GoogleFonts.poppins(
            color: Colors.deepPurple.shade800,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      // leading: IconButton(
      //   onPressed: () {
      //     controller.openDrawer();
      //   },
      //   icon: Icon(Icons.menu, color: Colors.deepPurple.shade800, size: 24),
      // ),
      actions: [
        IconButton(
          icon: Icon(Icons.logout, color: Colors.deepPurple.shade800, size: 24),
          onPressed: () {
            Get.offAllNamed(RoutesConstant.prePage);
          },
        ),
        IconButton(
          icon: Icon(Icons.history, color: Colors.deepPurple.shade800, size: 24),
          onPressed: () {
            Get.toNamed(RoutesConstant.history);
          },
        ),
      ],
    );
  }

  Widget _buildBody(BuildContext context) {
    return Obx(
     ()=> (controller.isLoading.value)?Center(child: CircularProgressIndicator(color: Colors.purple,),) : SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 8),
            _buildWelcomeCard(),
            SizedBox(height: 24),
            _buildStatsSection(context),
            SizedBox(height: 24),
            _buildControlsSection(context),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.deepPurple.shade600,
            Colors.purple.shade600,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.2),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Welcome back,",
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4),
          Text(
            controller.userEntity.value.userName,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Here's your activity summary",
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(0.8),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context) {
    final bool isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Column(
        children: [
          Text(
            "Profile Overview",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
          SizedBox(height: 16),
          if (isSmallScreen) ..._buildMobileStats() else ..._buildDesktopStats(),
        ],
      );
  }

  List<Widget> _buildMobileStats() {
    return [
      Column(
        children: [
          _buildStatCard(
            icon: Icons.people,

            title: "My Users",
            value: controller.userEntity.value.children.length.toString().obs,
            color: Colors.blue.shade600,
          ),
          SizedBox(height: 12),
          _buildStatCard(
            icon: Icons.key,
            title: "Total Keys",
            value: controller.userEntity.value.totalKeys.toString().obs,
            color: Colors.green.shade600,
          ),
          SizedBox(height: 12),
          _buildStatCard(
            icon: Icons.receipt_long,
            title: "Transactions",
            value: controller.userEntity.value.transactionTransactionEntity.length.toString().obs,
            color: Colors.orange.shade600,
          ),
        ],
      ),
      SizedBox(height: 16,),
      _buildRadialBar(),
    ];
  }

  List<Widget> _buildDesktopStats() {
    return [
      Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 80,
                        child: _buildStatCard(
                          icon: Icons.people,
                          title: "My Users",
                          value: controller.userEntity.value.children.length.toString().obs,
                          color: Colors.blue.shade600,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 80,
                        child: _buildStatCard(
                          icon: Icons.key,
                          title: "Total Keys",
                          value: controller.userEntity.value.totalKeys.toString().obs,
                          color: Colors.green.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                SizedBox(
                  height: 80,
                  child: _buildStatCard(
                    icon: Icons.receipt_long,
                    title: "Transactions",
                    value: controller.userEntity.value.transactionTransactionEntity.length.toString().obs,
                    color: Colors.orange.shade600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
          Expanded(child: _buildRadialBar()),

        ],
      ),
    ];
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required RxString value,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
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
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Obx(
                  ()=> Text(
                    value.value,
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade900,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlsSection(BuildContext context) {
    final bool isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.purple.shade800,
            Colors.deepPurple.shade800,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "Quick Actions",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Manage your system efficiently",
            style: GoogleFonts.poppins(
              color: Colors.white.withOpacity(0.8),
              fontSize: 12,
            ),
          ),
          SizedBox(height: 20),
          isSmallScreen ? _buildMobileControls() : _buildDesktopControls(),
        ],
      ),
    );
  }

  Widget _buildMobileControls() {
    return Column(
      children: [
        SizedBox(
          width: 300,
          child: _buildControlCard(
            icon: Icons.add_moderator,
            title: "Register User",
            description: "Add new user to system",
            color: Colors.purple.shade600,
            onTap: () {
             controller.registerUser();
            },
          ),
        ),
        SizedBox(height: 12),
        SizedBox(
          width: 300,
          child: _buildControlCard(
            icon: Icons.key_sharp,
            title: "Transfer Keys",
            description: "Transfer keys to users",
            color: Colors.blue.shade600,
            onTap: () {
              controller.transferKeys();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopControls() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 200,
            child: _buildControlCard(
              icon: Icons.add_moderator,
              title: "Register User",
              description: "Add new user to system",
              color: Colors.purple.shade600,
              onTap: () {
               controller.registerUser();
              },
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 200,
            child: _buildControlCard(
              icon: Icons.key_outlined,
              title: "Transfer Keys",
              description: "Transfer keys to users",
              color: Colors.blue.shade600,
              onTap: () {
                controller.transferKeys();
              },
            ),
          ),
        ),

      ],
    );
  }

  Widget _buildControlCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              SizedBox(height: 16),
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade800,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                description,
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChartData {
  final String x;
  final double y;
  final Color color;
  final int actualValue;

  ChartData(this.x, this.y, this.color, this.actualValue);
}