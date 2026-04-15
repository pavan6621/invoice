import 'package:get/get.dart';
import '../../data/models/item_model.dart';
import '../../data/models/invoice_model.dart';
import '../../data/models/client_model.dart';
import '../invoice/invoice_controller.dart';

class CreateInvoiceController extends GetxController {

  var items = <Item>[].obs;
  var selectedClient = Rxn<Client>();

  void addItem(String name, int qty, double price) {
    items.add(Item(name: name, quantity: qty, price: price));
  }

  double get total =>
      items.fold(0, (sum, item) => sum + item.total);

  void saveInvoice() {
    if (selectedClient.value == null) return;

    final invoice = Invoice(
      client: selectedClient.value!,
      items: items,
      tax: 0,
    );

    Get.find<InvoiceController>().addInvoice(invoice);
    Get.back();
  }
}