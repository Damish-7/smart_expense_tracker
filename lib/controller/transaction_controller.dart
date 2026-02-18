import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/transaction_model.dart';

class TransactionController extends GetxController {

  // Observable list
  final RxList<TransactionModel> transactions = <TransactionModel>[].obs;

  late Box<TransactionModel> box;

  @override
  void onInit() {   
    super.onInit();
    _initHive();
  }

  // Initialize Hive box safely
  void _initHive() {
    if (Hive.isBoxOpen('transactions')) {
      box = Hive.box<TransactionModel>('transactions');
    } else {
      throw Exception("Hive box is not opened!");
    }

    transactions.assignAll(box.values.toList());
  }

  // Add Transaction
  void addTransaction(TransactionModel transaction) {
    box.add(transaction);
    transactions.assignAll(box.values.toList());
  }

  // Delete Transaction
  void deleteTransaction(int index) {
    box.deleteAt(index);
    transactions.assignAll(box.values.toList());
  }

  // Total Income
  double get totalIncome =>
      transactions
          .where((t) => t.type.toLowerCase() == "income")
          .fold(0.0, (sum, item) => sum + item.amount);

  // Total Expense
  double get totalExpense =>
      transactions
          .where((t) => t.type.toLowerCase() == "expense")
          .fold(0.0, (sum, item) => sum + item.amount);

  // Final Balance
  double get totalBalance => totalIncome - totalExpense;

}
