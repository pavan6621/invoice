import 'package:get/get.dart';
import '../../modules/dashboard/dashboard_view.dart';
import '../../modules/clients/client_view.dart';
import '../../modules/invoice/invoice_view.dart';
import '../../modules/create_invoice/create_invoice_view.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: Routes.DASHBOARD, page: () => DashboardView()),
    GetPage(name: Routes.CLIENTS, page: () => ClientView()),
    GetPage(name: Routes.INVOICE, page: () => InvoiceView()),
    GetPage(name: Routes.CREATE_INVOICE, page: () => CreateInvoiceView()),
  ];
}