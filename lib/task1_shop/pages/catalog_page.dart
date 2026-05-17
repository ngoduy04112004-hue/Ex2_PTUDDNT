import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../models/cart_model.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  List<Product> getProductList() {
    return [
      Product(id: 1, name: 'Áo thun xanh', price: 120000, image: 'https://picsum.photos/100?1'),
      Product(id: 2, name: 'Quần jean', price: 250000, image: 'https://picsum.photos/100?2'),
      Product(id: 3, name: 'Áo khoác', price: 350000, image: 'https://picsum.photos/100?3'),
      Product(id: 4, name: 'Giày sneaker', price: 500000, image: 'https://picsum.photos/100?4'),
      Product(id: 5, name: 'Đồng hồ', price: 300000, image: 'https://picsum.photos/100?5'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final list = getProductList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách sản phẩm'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          final product = list[index];

          return Consumer<CartModel>(
            builder: (context, cart, child) {
              final added = cart.contains(product);

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Image.network(product.image),
                  title: Text(product.name),
                  subtitle: Text('${product.price} VND'),
                  trailing: ElevatedButton(
                    onPressed: added ? null : () => cart.add(product),
                    child: Text(added ? 'Đã thêm' : 'Add'),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
