import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:smart_expense_tracker/controller/transaction_controller.dart';
import 'package:smart_expense_tracker/models/transaction_model.dart';

class AddTransactionDialog extends StatelessWidget {
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final controller = Get.find<TransactionController>();

  final RxString selectedType = "expense".obs;
  final RxString selectedCategory = "General".obs;

  


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Add Transaction"),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Amount"),
            ),

            Obx(
              () => DropdownButton<String>(
                value: selectedType.value,
                isExpanded: true,
                items: ["income", "expense"]
                    .map(
                      (e) => DropdownMenuItem<String>(
                        value: e,
                        child: Text(e.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  selectedType.value = value!;
                },
              ),
            ),
          ],
        ),
      ),

      actions: [
        TextButton(onPressed: () => Get.back(), child: Text("Cancel")),
        ElevatedButton(
          onPressed: () {
            controller.addTransaction(
              TransactionModel(
                title: titleController.text,
                amount: double.parse(amountController.text),
                type: selectedType.value,
                category: selectedCategory.value,
                date: DateTime.now(),
              ),
            );
            Get.back();
          },
          child: Text("Add"),
        ),
      ],
    );
  }
}
