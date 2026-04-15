import 'package:get/get.dart';
import '../../app/routes/app_routes.dart';

class DashboardController extends GetxController {

  void goToClients() {
    Get.toNamed(Routes.CLIENTS);
  }

  void goToInvoices() {
    Get.toNamed(Routes.INVOICE);
  }

  void createInvoice() {
    Get.toNamed(Routes.CREATE_INVOICE);
  }
}