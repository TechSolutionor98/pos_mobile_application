import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_solutionor_pos/Models/CartItem.dart';

class CartProvider with ChangeNotifier {
   List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get totalItems => _items.length;

  int get totalQty => _items.fold(0, (sum, item) => sum + item.quantity);

  // double get totalPrice => _items.fold(0, (sum, item) => sum + item.total);

  double discount = 0.0;
  bool isPercentageDiscount = false;

  double fee = 0.0;

  double get totalPrice {
    double subtotal = items.fold(0, (sum, item) => sum + item.total);
    double discountAmount = isPercentageDiscount ? subtotal * (discount / 100) : discount;
    return subtotal - discountAmount + fee;
  }

  void applyDiscount(double value, {bool percentage = false}) {
    discount = value;
    isPercentageDiscount = percentage;
    notifyListeners();
  }

  void applyFee(double value) {
    fee = value;
    notifyListeners();
  }


  void addToCart(CartItem item) {
    final index = _items.indexWhere((i) =>
    i.name == item.name &&
        i.price == item.price &&
        i.discount == item.discount &&
        i.isPercentage == item.isPercentage
    );

    if (index != -1) {
      _items[index].quantity += item.quantity;
    } else {
      _items.add(item);
    }

    notifyListeners();
  }
  void updateItem(int index, CartItem updatedItem) {
    if (index >= 0 && index < items.length) {
      items[index] = updatedItem;
      notifyListeners();
    }
  }


  void updateCartItem(CartItem item) {
    final index = _items.indexWhere((i) =>
    i.name == item.name &&
        i.price == item.price &&
        i.discount == item.discount &&
        i.isPercentage == item.isPercentage);

    if (index != -1) {
      _items[index].quantity += item.quantity; // increase qty if match
    } else {
      _items.add(item); // treat as new variant
    }

    notifyListeners();
  }




// inside CartProvider class

  Future<void> saveCartLocally() async {
    final prefs = await SharedPreferences.getInstance();
    final cartData = items.map((item) => {
      'name': item.name,
      'image': item.image,
      'price': item.price,
      'quantity': item.quantity,
      'discount': item.discount,
      'isPercentage': item.isPercentage,
      'total': item.total,
    }).toList();

    prefs.setString('savedCart', jsonEncode(cartData));
  }

  Future<void> loadCartLocally() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString('savedCart');
    if (cartString != null) {
      final List<dynamic> cartData = jsonDecode(cartString);
      _items = cartData.map((data) => CartItem(
        name: data['name'],
        image: data['image'],
        price: data['price'],
        quantity: data['quantity'],
        discount: data['discount'],
        isPercentage: data['isPercentage'],
      )).toList();
      notifyListeners();
    }
  }

  Future<void> clearSavedCart() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('savedCart');
  }

  Future<void> saveCartAsHold() async {
    final prefs = await SharedPreferences.getInstance();
    final cartData = _items.map((item) => {
      'name': item.name,
      'image': item.image,
      'price': item.price,
      'quantity': item.quantity,
      'discount': item.discount,
      'isPercentage': item.isPercentage,
    }).toList();

    // Get the current customer name from SharedPreferences
    final customerName = prefs.getString('selected_customer_name');

    final heldCartsString = prefs.getString('heldCarts');
    List<dynamic> heldCarts = heldCartsString != null ? jsonDecode(heldCartsString) : [];

    heldCarts.add({
      'invoice': _currentInvoiceNumber,
      'items': cartData,
      'customerName': customerName, // Save customer name with held cart
    });

    prefs.setString('heldCarts', jsonEncode(heldCarts));

    // generateNewInvoiceNumber(); // Optional: generate new invoice number for next cart
    notifyListeners();
  }



// Only keep this version with invoice numbers
  List<Map<String, dynamic>> _heldCartsRaw = [];
  List<Map<String, dynamic>> get heldCarts => _heldCartsRaw;

  int get heldCartCount => _heldCartsRaw.length;

  Future<void> loadHeldCarts() async {
    final prefs = await SharedPreferences.getInstance();
    final heldCartsString = prefs.getString('heldCarts');

    _heldCartsRaw = [];

    if (heldCartsString != null) {
      final dynamic decoded = jsonDecode(heldCartsString);

      if (decoded is List) {
        for (var entry in decoded) {
          if (entry is Map && entry['items'] is List) {
            try {
              final items = (entry['items'] as List).map<CartItem>((data) {
                return CartItem(
                  name: data['name'],
                  image: data['image'],
                  price: data['price'],
                  quantity: data['quantity'],
                  discount: data['discount'],
                  isPercentage: data['isPercentage'],
                );
              }).toList();

              _heldCartsRaw.add({
                'invoice': entry['invoice'] ?? 'Unknown',
                'items': items,
              });
            } catch (e) {
              debugPrint('Error parsing cart items: $e');
            }
          } else {
            debugPrint('Invalid cart entry format: $entry');
          }
        }
      } else {
        debugPrint('Decoded heldCarts is not a List');
      }
    }

    notifyListeners();
  }




  Future<void> removeHeldCart(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final heldCartsString = prefs.getString('heldCarts');
    if (heldCartsString != null) {
      List<dynamic> heldCarts = jsonDecode(heldCartsString);
      heldCarts.removeAt(index);
      prefs.setString('heldCarts', jsonEncode(heldCarts));
    }
    await loadHeldCarts();
  }


  Future<void> removeHeldCartByInvoice(String invoice) async {
    final prefs = await SharedPreferences.getInstance();
    final heldCartsString = prefs.getString('heldCarts');

    if (heldCartsString != null) {
      final List<dynamic> heldList = jsonDecode(heldCartsString);

      heldList.removeWhere((entry) =>
      entry is Map && entry['invoice'] != null && entry['invoice'] == invoice);

      prefs.setString('heldCarts', jsonEncode(heldList));

      // Update in-memory list too
      _heldCartsRaw.removeWhere((entry) => entry['invoice'] == invoice);
      notifyListeners();
    }
  }


  void addItemsFromHold(List<CartItem> holdCart, String invoice) {
    _items = List.from(holdCart);           //  Replace instead of addAll
    setInvoiceNumber(invoice);              //  Set invoice number
    notifyListeners();
  }




  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void updateQty(int index, int qty) {
    _items[index].quantity = qty;
    notifyListeners();
  }

  Future<void> clearCart() async {
    items.clear();
    discount = 0;
    fee = 0;
    isPercentageDiscount = false;
    notifyListeners();
  }

  String _currentInvoiceNumber = "#000001";

  String get currentInvoiceNumber => _currentInvoiceNumber;


  String _originalInvoiceNumber = "";
  String get originalInvoiceNumber => _originalInvoiceNumber;



  void generateNewInvoiceNumber() {
    _originalInvoiceNumber = _currentInvoiceNumber = DateTime.now().millisecondsSinceEpoch.toString();
    notifyListeners();
  }

  void setInvoiceNumber(String invoice) {
    _currentInvoiceNumber = invoice;
    notifyListeners();
  }

  void restoreOriginalInvoiceNumber() {
    _currentInvoiceNumber = _originalInvoiceNumber;
    notifyListeners();
  }







}
