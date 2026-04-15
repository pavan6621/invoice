import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dashboard_controller.dart';
import '../../utils/app_card.dart';

class DashboardView extends StatelessWidget {
  final controller = Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Invoice Dashboard")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            AppCard(
              title: "Manage Clients",
              icon: Icons.people,
              onTap: controller.goToClients,
            ),

            SizedBox(height: 15),

            AppCard(
              title: "View Invoices",
              icon: Icons.receipt_long,
              onTap: controller.goToInvoices,
            ),

            SizedBox(height: 15),

            AppCard(
              title: "Create Invoice",
              icon: Icons.add_circle,
              onTap: controller.createInvoice,
            ),
          ],
        ),
      ),
    );
  }
}