import 'package:get/get.dart';
import '../../modules/invoice/invoice_controller.dart';
import '../../modules/clients/client_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(InvoiceController(), permanent: true);
    Get.put(ClientController(), permanent: true);
  }
}