// lib/screens/shopping_cart_screen.dart
import 'package:flutter/material.dart';
import '../models/shopping_cart.dart';

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({super.key});

  @override
  State<ShoppingCartScreen> createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  final ShoppingCart _cart = ShoppingCart();
  double _discount = 0.0;
  final List<Product> _availableProducts = [
    Product('Laptop', 1200.00),
    Product('Mouse', 25.50),
    Product('Teclado', 75.99),
    Product('Monitor', 350.00),
  ];

  void _addProduct(Product product) {
    setState(() {
      _cart.addProduct(product);
    });
  }
  
  void _removeProduct(Product product) {
    setState(() {
      _cart.removeProduct(product);
    });
  }

  void _applyDiscount(String value) {
    final double? newDiscount = double.tryParse(value);
    setState(() {
      _discount = newDiscount != null && newDiscount >= 0 && newDiscount <= 100 ? newDiscount : 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    double subtotal = _cart.calculateSubtotal();
    double total = _cart.calculateTotal(_discount);
    double totalTax = total - _cart.calculateTotal(0.0) / (1 + ShoppingCart.taxRate);

    return Scaffold(
      appBar: AppBar(title: const Text('6. Carrito de Compras')),
      body: Column(
        children: <Widget>[
          Expanded(child: _buildProductList()),
          const Divider(),
          _buildCartSummary(subtotal, total, totalTax),
        ],
      ),
    );
  }

  Widget _buildProductList() {
    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Productos Disponibles', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        ..._availableProducts.map((p) => ListTile(
          title: Text(p.name),
          subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
          trailing: IconButton(
            icon: const Icon(Icons.add_shopping_cart, color: Colors.green),
            onPressed: () => _addProduct(p),
          ),
        )).toList(),
        const Divider(height: 30),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Tu Carrito', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        ..._cart.items.map((p) => ListTile(
          title: Text(p.name),
          subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
          trailing: IconButton(
            icon: const Icon(Icons.remove_circle, color: Colors.red),
            onPressed: () => _removeProduct(p),
          ),
        )).toList(),
      ],
    );
  }

  Widget _buildCartSummary(double subtotal, double total, double totalTax) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Descuento (%)',
              suffixText: '%',
              border: const OutlineInputBorder(),
            ),
            onChanged: _applyDiscount,
          ),
          const SizedBox(height: 10),
          _buildSummaryRow('Subtotal', subtotal),
          _buildSummaryRow('Impuestos (15%)', totalTax),
          _buildSummaryRow('Descuento (${_discount.toStringAsFixed(1)}%)', -(subtotal - _cart.calculateTotal(0.0) / (1 + ShoppingCart.taxRate)).abs(), isDiscount: true),
          const Divider(),
          _buildSummaryRow('TOTAL', total, isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false, bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: isTotal ? 18 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text('\$${amount.toStringAsFixed(2)}', style: TextStyle(
            fontSize: isTotal ? 18 : 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isDiscount ? Colors.red : (isTotal ? Colors.blue : Colors.black),
          )),
        ],
      ),
    );
  }
}