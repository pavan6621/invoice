import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/client_model.dart';

class StorageService {
  static const CLIENT_KEY = 'clients';

  Future<void> saveClients(List<Client> clients) async {
    final prefs = await SharedPreferences.getInstance();
    final data = clients.map((c) => jsonEncode(c.toJson())).toList();
    prefs.setStringList(CLIENT_KEY, data);
  }

  Future<List<Client>> getClients() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(CLIENT_KEY) ?? [];
    return data.map((e) => Client.fromJson(jsonDecode(e))).toList();
  }
}