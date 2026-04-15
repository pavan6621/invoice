import 'package:get/get.dart';
import '../../data/models/invoice_model.dart';

class InvoiceController extends GetxController {
  var invoices = <Invoice>[].obs;

  void addInvoice(Invoice invoice) {
    invoices.add(invoice);
  }
}