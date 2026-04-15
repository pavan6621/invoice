import 'client_model.dart';
import 'item_model.dart';

class Invoice {
  Client client;
  List<Item> items;
  double tax;

  Invoice({
    required this.client,
    required this.items,
    required this.tax,
  });

  double get subtotal =>
      items.fold(0, (sum, item) => sum + item.total);

  double get total => subtotal + tax;
}