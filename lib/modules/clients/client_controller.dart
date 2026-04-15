import 'package:get/get.dart';
import '../../data/models/client_model.dart';
import '../../data/services/storage_service.dart';

class ClientController extends GetxController {
  var clients = <Client>[].obs;

  final StorageService storage = StorageService();

  @override
  void onInit() {
    loadClients();
    super.onInit();
  }

  void loadClients() async {
    clients.value = await storage.getClients();
  }

  void addClient(Client client) async {
    clients.add(client);
    await storage.saveClients(clients);
  }
}