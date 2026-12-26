import 'package:flutter/material.dart';

import '../models/product.dart';

class EnquiryItem {
  const EnquiryItem({required this.product, required this.finish});

  final Product product;
  final String finish;
}

class EnquiryModel extends ChangeNotifier {
  final List<EnquiryItem> items = [];

  int get totalEstimate => items.fold(0, (sum, item) => sum + item.product.price);

  bool contains(String productId, String finish) {
    return items.any(
      (item) => item.product.id == productId && item.finish == finish,
    );
  }

  void add(Product product, String finish) {
    if (contains(product.id, finish)) return;
    items.add(EnquiryItem(product: product, finish: finish));
    notifyListeners();
  }

  void addAll(Iterable<EnquiryItem> entries) {
    var changed = false;
    for (final entry in entries) {
      if (!contains(entry.product.id, entry.finish)) {
        items.add(entry);
        changed = true;
      }
    }
    if (changed) notifyListeners();
  }

  void removeAt(int index) {
    items.removeAt(index);
    notifyListeners();
  }

  void clear() {
    if (items.isEmpty) return;
    items.clear();
    notifyListeners();
  }
}

class EnquiryScope extends InheritedNotifier<EnquiryModel> {
  const EnquiryScope({
    super.key,
    required EnquiryModel model,
    required super.child,
  }) : super(notifier: model);

  static EnquiryModel of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<EnquiryScope>();
    assert(scope != null, 'EnquiryScope not found');
    return scope!.notifier!;
  }
}
