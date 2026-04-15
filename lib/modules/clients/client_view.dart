import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'client_controller.dart';
import '../../data/models/client_model.dart';

class ClientView extends StatelessWidget {
  final controller = Get.put(ClientController());

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  void showAddClientDialog() {
    Get.defaultDialog(
      title: "Add Client",
      content: Column(
        children: [
          TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Name")),
          TextField(controller: emailCtrl, decoration: InputDecoration(labelText: "Email")),
          TextField(controller: phoneCtrl, decoration: InputDecoration(labelText: "Phone")),
        ],
      ),
      onConfirm: () {
        controller.addClient(Client(
          name: nameCtrl.text,
          email: emailCtrl.text,
          phone: phoneCtrl.text,
        ));
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Clients"),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: showAddClientDialog,
          )
        ],
      ),
      body: Obx(() => ListView.builder(
            itemCount: controller.clients.length,
            itemBuilder: (context, index) {
              final client = controller.clients[index];
              return ListTile(
                title: Text(client.name),
                subtitle: Text(client.email),
              );
            },
          )),
    );
  }
}