import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'invoice_controller.dart';

class InvoiceView extends StatelessWidget {
  final controller = Get.put(InvoiceController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Invoices')),
      body: Obx(() => ListView.builder(
            itemCount: controller.invoices.length,
            itemBuilder: (context, index) {
              final invoice = controller.invoices[index];
              return ListTile(
                title: Text(invoice.client.name),
                subtitle: Text("Total: ₹${invoice.total}"),
              );
            },
          )),
    );
  }
}