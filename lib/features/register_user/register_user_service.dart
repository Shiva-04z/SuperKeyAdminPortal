import 'dart:convert';
import 'dart:js_interop';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:superkeyadmin/core/api_service.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:superkeyadmin/core/globals_variables.dart' as glbv;
import 'package:superkeyadmin/navigation/routes_constant.dart';
import 'package:web/helpers.dart' as web;

class RegisterService
{

  Future<void> register(String username, String userEmail, String password) async
  {
    final apiEndpoint = ApiService.baseUrl  + "/user/register";
    SharedPreferences preferences =await SharedPreferences.getInstance();
    String basicAuthToken = preferences.getString("basicAuthToken") ?? "";
    Map<String,dynamic> body = {
      "id": userEmail,
      "parentRole":glbv.userEntity.userRole,
      "parentId":glbv.userEntity.userEmail,
      "userName": username,
      "userEmail": userEmail,
      "password":password,
      "userRole": glbv.requestedRole.value
    };
    if(basicAuthToken.isEmpty)
      {
        Get.snackbar("Session Expired","Please Login Again");
        return;
      }
    else
      {
        final response = await http.post(Uri.parse(apiEndpoint),
          headers: {
            "Authorization": basicAuthToken,
            "Content-Type": "application/json",
          },
          body: jsonEncode(body)

        );



        if (response.statusCode == 200||response.statusCode == 201) {
          // Extract first 4 letters of email for password
Get.back();
double width = MediaQuery.of(Get.context!).size.width*0.8;
Get.defaultDialog(
  title: "",
  backgroundColor: Colors.transparent,
  radius: 0,
  content: Container(
    constraints: BoxConstraints(maxWidth: 500 ),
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
                Icons.check_circle_rounded,
                color: Colors.white,
                size: 60,
              ),
              SizedBox(height: 12),
              Text(
                "Registration Successful!",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize:  width>600 ? 24: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        // White Container for Content
        Container(
          margin: EdgeInsets.all(width>600?20:10),
          padding: EdgeInsets.symmetric(horizontal: width>600?24: 14, vertical: 28),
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
              Text(
                "Share these credentials with the registered user",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: width>600?15: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 24),

              // Credentials Card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(width>600?20:10),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Column(
                  children: [
                    _buildCredentialItem(
                      icon: Icons.email_rounded,
                      label: "Email",
                      value: userEmail,
                    ),
                    SizedBox(height: 16),
                    _buildCredentialItem(
                      icon: Icons.password_rounded,
                      label: "Password",
                      value: password,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 28),

              // Action Buttons
              Row(
                children: [
                  // Back to Home Button
                  Expanded(
                    child: Container(
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Get.offNamed(RoutesConstant.adminDashboard);
                        },
                        icon: Icon(Icons.home_rounded, size:  20),
                        label: Text(
                          width>600? "Back to Home" : "Cancel",
                          style: GoogleFonts.poppins(
                            fontSize: width>600?14: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.deepPurple[600],
                          side: BorderSide(color: Colors.deepPurple[600]!),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),

                  // Download Button
                  Expanded(
                    child: Container(
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _downloadCredentialsWeb(
                              userEmail: userEmail,
                              password: password,
                              role: glbv.requestedRole.value,
                              body: body
                          );
                        },
                        icon: Icon(Icons.download_rounded, size: 15),
                        label: Text(
                          "Download",
                          style: GoogleFonts.poppins(
                            fontSize: width>600?14:10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple[600],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          shadowColor: Colors.deepPurple.withOpacity(0.3),
                        ),
                      ),
                    ),
                  ),
                ],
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
  }



  Future<void> registerRetailer(String username, String userEmail, String password, String phoneNumber, String shopname) async
  {
    final apiEndpoint = ApiService.baseUrl  + "/retailer/register";
    SharedPreferences preferences =await SharedPreferences.getInstance();
    String basicAuthToken = preferences.getString("basicAuthToken") ?? "";
    Map<String,dynamic> body = {
      "id": userEmail,
      "parentRole":glbv.userEntity.userRole,
      "parentId":glbv.userEntity.userEmail,
      "userName": username,
      "userEmail": userEmail,
      "password":password,
      "userRole": glbv.requestedRole.value,
      "shopName": shopname,
      "phoneNumber": phoneNumber
    };
    if(basicAuthToken.isEmpty)
    {
      Get.snackbar("Session Expired","Please Login Again");
      Get.offAllNamed(RoutesConstant.prePage);
      return;
    }
    else
    {
      final response = await http.post(Uri.parse(apiEndpoint),
          headers: {
            "Authorization": basicAuthToken,
            "Content-Type": "application/json",
          },
          body: jsonEncode(body)

      );



      if (response.statusCode == 200||response.statusCode == 201) {
        // Extract first 4 letters of email for password
        double width = MediaQuery.of(Get.context!).size.width*0.8;
        Get.back();
        Get.defaultDialog(
          title: "",
          backgroundColor: Colors.transparent,
          radius: 0,
          content: Container(
            constraints: BoxConstraints(maxWidth: 500),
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
                        Icons.check_circle_rounded,
                        color: Colors.white,
                        size: 60,
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Registration Successful!",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize:  width>600 ? 24: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                // White Container for Content
                Container(
                  margin: EdgeInsets.all(width>600?20:10),
                  padding: EdgeInsets.symmetric(horizontal: width>600?24: 14, vertical: 28),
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
                      Text(
                        "Share these credentials with the registered user",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: width>600?15: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[700],
                        ),
                      ),
                      SizedBox(height: 24),

                      // Credentials Card
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(width>600?20:10),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Column(
                          children: [
                            _buildCredentialItem(
                              icon: Icons.email_rounded,
                              label: "Email",
                              value: userEmail,
                            ),
                            SizedBox(height: 16),
                            _buildCredentialItem(
                              icon: Icons.password_rounded,
                              label: "Password",
                              value: password,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 28),

                      // Action Buttons
                      Row(
                        children: [
                          // Back to Home Button
                          Expanded(
                            child: Container(
                              height: 50,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Get.offNamed(RoutesConstant.adminDashboard);
                                },
                                icon: Icon(Icons.home_rounded, size:  20),
                                label: Text(
                                  width>600? "Back to Home" : "Cancel",
                                  style: GoogleFonts.poppins(
                                    fontSize: width>600?14: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.deepPurple[600],
                                  side: BorderSide(color: Colors.deepPurple[600]!),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12),

                          // Download Button
                          Expanded(
                            child: Container(
                              height: 50,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  _downloadCredentialsWeb(
                                      userEmail: userEmail,
                                      password: password,
                                      role: glbv.requestedRole.value,
                                      body: body
                                  );
                                },
                                icon: Icon(Icons.download_rounded, size: 15),
                                label: Text(
                                  "Download",
                                  style: GoogleFonts.poppins(
                                    fontSize: width>600?14:10,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepPurple[600],
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 3,
                                  shadowColor: Colors.deepPurple.withOpacity(0.3),
                                ),
                              ),
                            ),
                          ),
                        ],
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
  }


  // Helper widget for credential items
  Widget _buildCredentialItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.deepPurple.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.deepPurple[600],
            size: 18,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 2),
            ],
          ),
        ),
      ],
    );
  }

// Web-specific download function
// Helper function to create a safe file name (you'll need to define this)
  String _sanitizeFileName(String email) {
    return email.replaceAll(RegExp(r'[^\w\d\.]'), '_');
  }

  void _downloadCredentialsWeb({
    required String userEmail,
    required String password,
    required String role,
    required Map<String, dynamic> body,
  }) {
    try {
      // 1. Prepare the credentials data
      Map<String, dynamic> credentials = {
        "email": userEmail,
        "password": password,
        "role": role,
        "registrationDate": DateTime.now().toIso8601String(),
        "Details": body,
      };

      // 2. Encode the Map to a JSON string
      final jsonString = jsonEncode(credentials);

      // 3. Create the file name (will be a JSON file, not pure TXT, based on data)
      String fileName = _sanitizeFileName(userEmail) + '_credentials.json';

      // 4. Convert the string to bytes
      final bytes = utf8.encode(jsonString);

      // 5. Create a Blob from the bytes using JS interop
      // We use .toJS on the List<int> (bytes) to convert it to a JS object
      final blob = web.Blob(
        [bytes.toJS].toJS, // Array of byte arrays, converted to JSArray
        web.BlobPropertyBag(type: 'application/json'), // Set the MIME type
      );

      // 6. Create a temporary Object URL
      final url = web.URL.createObjectURL(blob);

      // 7. Create a temporary <a> (Anchor) element
      final anchor = web.document.createElement('a') as web.HTMLAnchorElement;

      // 8. Set the download attributes and trigger the click
      anchor.href = url;
      anchor.download = fileName;
      anchor.click(); // Programmatically click the hidden link to trigger download

      // 9. Clean up the URL object after the download is initiated
      web.URL.revokeObjectURL(url);

      // 10. Display the success snackbar
      Get.snackbar(
        "✅ Download Complete",
        "File saved as: $fileName",
        backgroundColor: Colors.green[600]!,
        colorText: Colors.white,
        duration: Duration(seconds: 5),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(20),
        icon: const Icon(Icons.download_done_rounded, color: Colors.white),
      );
    } catch (e) {
      // 11. Display the error snackbar
      Get.snackbar(
        "❌ Download Failed",
        "Error: ${e.toString()}",
        backgroundColor: Colors.red[600]!,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );
    }
  }

}
