import 'package:get/get.dart';
import 'package:superkeyadmin/features/admin_dashboard/admin_dashboard_binidngs.dart';
import 'package:superkeyadmin/features/admin_dashboard/admin_dashboard_view.dart';
import 'package:superkeyadmin/features/history_page/history_page_bindings.dart';
import 'package:superkeyadmin/features/history_page/history_page_view.dart';
import 'package:superkeyadmin/features/login_page/login_page_bindings.dart';
import 'package:superkeyadmin/features/pre_page/pre_page_bindings.dart';
import 'package:superkeyadmin/features/pre_page/pre_page_view.dart';
import 'package:superkeyadmin/features/register_user/register_user_binding.dart';
import 'package:superkeyadmin/features/register_user/register_user_view.dart';
import 'package:superkeyadmin/features/user_info_view/user_info_bindings.dart';
import 'package:superkeyadmin/features/user_info_view/user_info_view.dart';
import 'package:superkeyadmin/features/users_list_view/user_list_bindings.dart';
import 'package:superkeyadmin/features/users_list_view/user_list_view.dart';
import 'package:superkeyadmin/navigation/routes_constant.dart';

import '../features/login_page/login_page_view.dart';

List<GetPage> getPages = [
  GetPage(name: RoutesConstant.prePage, page: ()=>PrePageView(),binding: PrePageBindings()),
  GetPage(name: RoutesConstant.loginPage, page: ()=>LoginPageView(),binding: LoginPageBindings()),
  GetPage(name: RoutesConstant.adminDashboard, page: ()=>AdminDashboardView(),binding: AdminDashboardBindings()),
  GetPage(name: RoutesConstant.registerPage, page: ()=>RegisterUserView(),binding: RegisterPageBindings()),
  GetPage(name: RoutesConstant.userList, page: ()=>UserListView(),binding: UserListBindings()),
  GetPage(name: RoutesConstant.history, page: ()=>HistoryView(),binding: HistoryPageBindings()),
  GetPage(name: RoutesConstant.userView, page: ()=>UserInfoView(),binding: UserInfoBindings()),
];