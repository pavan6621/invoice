import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'create_invoice_controller.dart';
import '../clients/client_controller.dart';

class CreateInvoiceView extends StatelessWidget {
  final controller = Get.put(CreateInvoiceController());
  final clientController = Get.put(ClientController());

  final itemNameCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();
  final priceCtrl = TextEditingController();

  void addItem() {
    controller.addItem(
      itemNameCtrl.text,
      int.parse(qtyCtrl.text),
      double.parse(priceCtrl.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Invoice')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // Select Client
            Obx(() => DropdownButton(
                  hint: Text("Select Client"),
                  value: controller.selectedClient.value,
                  items: clientController.clients
                      .map((c) => DropdownMenuItem(
                            value: c,
                            child: Text(c.name),
                          ))
                      .toList(),
                  onChanged: (value) {
                    controller.selectedClient.value = value;
                  },
                )),

            TextField(controller: itemNameCtrl, decoration: InputDecoration(labelText: "Item Name")),
            TextField(controller: qtyCtrl, decoration: InputDecoration(labelText: "Qty")),
            TextField(controller: priceCtrl, decoration: InputDecoration(labelText: "Price")),

            ElevatedButton(onPressed: addItem, child: Text("Add Item")),

            SizedBox(height: 10),

            Obx(() => Text("Total: ₹${controller.total}")),

            ElevatedButton(
              onPressed: controller.saveInvoice,
              child: Text("Save Invoice"),
            )
          ],
        ),
      ),
    );
  }
}