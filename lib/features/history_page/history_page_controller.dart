import 'package:get/get.dart';
import 'package:superkeyadmin/features/admin_dashboard/admin_dashboard_service.dart';
import 'package:superkeyadmin/models/transaction_entity.dart';
import 'package:superkeyadmin/models/user_entity.dart';

import '../../core/globals_variables.dart' as glbv;
import 'history_page_view.dart';

class HistoryController extends GetxController {
  final RxList<TransactionEntity> transactions = <TransactionEntity>[].obs;
  final RxList<TransactionEntity> filteredTransactions = <TransactionEntity>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isLoading = false.obs;
  final RxInt viewType = 0.obs; // 0 = List, 1 = Grid 2, 2 = Grid 3
  final Rx<TransactionFilter> currentFilter = TransactionFilter.all.obs;

  Rx <UserEntity> user = glbv.userEntity.obs; // Replace with actual user email

  bool get isGridView => viewType.value > 0;
  int get gridCrossAxisCount => viewType.value == 1 ? 3 : 3;

  @override
  void onInit() {
    super.onInit();
    isLoading.value= true;
    loadTransactions();

  }

  Future<void> loadTransactions() async {
    try {
      transactions.value = glbv.cachedTransaction;
      if(transactions.isEmpty) {
        isLoading.value = true;

        errorMessage.value = '';

        // TODO: Replace with actual data fetching logic
        // transactions.value = await yourRepository.getTransactions();
        user.value = await AdminDashboardService.load();
        transactions.value = user.value.transactionTransactionEntity;
      }
      applyFilters();
      isLoading.value= false;
    } catch (e) {
      errorMessage.value = 'Failed to load transactions: $e';
    } finally {
      isLoading.value = false;
    }
  }

  void searchTransactions(String query) {
    searchQuery.value = query;
    applyFilters();
  }

  void clearSearch() {
    searchQuery.value = '';
    applyFilters();
  }

  void setFilter(TransactionFilter filter) {
    currentFilter.value = filter;
    applyFilters();
  }

  void applyFilters() {
    List<TransactionEntity> result = transactions;

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      result = result.where((transaction) {
        return transaction.amount.toString().contains(query) ||
            transaction.sendBy.toLowerCase().contains(query) ||
            (transaction.sendTo?.toLowerCase().contains(query) ?? false) ||
            (transaction.comment?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    // Apply type filter
    if (currentFilter.value != TransactionFilter.all) {
      result = result.where((transaction) {
        final type = _getTransactionType(transaction);
        switch (currentFilter.value) {
          case TransactionFilter.credit:
            return type == TransactionType.credit;
          case TransactionFilter.debit:
            return type == TransactionType.debit;
          case TransactionFilter.generated:
            return type == TransactionType.generated;
          default:
            return true;
        }
      }).toList();
    }

    // Sort by date (newest first)
    result.sort((a, b) => b.dateTime.compareTo(a.dateTime));

    filteredTransactions.value = result;
  }

  TransactionType _getTransactionType(TransactionEntity transaction) {
    if (transaction.sendTo != null && transaction.sendTo!.contains(user.value.userEmail)) {
      return TransactionType.credit;
    } else if (transaction.sendBy.contains(user.value.userEmail) && transaction.sendTo != null) {
      return TransactionType.debit;
    } else {
      return TransactionType.generated;
    }
  }

  void toggleViewType() {
    viewType.value = (viewType.value + 1) % 2;
  }

  Future<void> refreshData() async {
    await loadTransactions();
  }
}