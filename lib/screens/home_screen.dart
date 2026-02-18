import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:smart_expense_tracker/controller/transaction_controller.dart';
import 'package:smart_expense_tracker/widgets/add_transaction_dialog.dart';

class HomeScreen extends StatelessWidget {
  final controller = Get.find<TransactionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
      title: Text("Expense Tracker"),
      centerTitle: true,
     ),
     floatingActionButton: FloatingActionButton(
      onPressed: (){
        Get.dialog(AddTransactionDialog());
      },
      child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          Obx(() => Container(
            padding: EdgeInsets.all(16),
            child: Text(
              "Total Balance: ${controller.totalBalance.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          )),
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount:  controller.transactions.length,
              itemBuilder: (context, index){
                var transaction = controller.transactions[index];
                return ListTile(
                  title: Text(transaction.title),
                  subtitle: Text(transaction.category),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "${transaction.amount}",
                        style: TextStyle(
                          color: transaction.type == "income"
                          ? Colors.green
                          : Colors.red,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete), 
                        onPressed: () {
                          controller.deleteTransaction(index);
                        },
                      ),
                    ],
                  ),
                );
              },
            )),
            ),
        ],
      ),
    );
  }
}