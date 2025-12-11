import 'package:flutter/material.dart';
import 'package:learnprovier/lesson2/data/models/product_models.dart';
import 'package:learnprovier/lesson2/view_model/products_viewmodel.dart';
import 'package:provider/provider.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Products Page"),
        backgroundColor: Colors.blue,
      ),
      body: Consumer<ProductsViewModel>(
        builder: (context, viewModel, child) {
          return ListView.builder(
            itemCount: viewModel.products.length,
            itemBuilder: (context, index) {
              ProductModels product = viewModel.products[index];
              return ListTile(
                title: Image.network(product.image, height: 50, width: 50),
                subtitle: Text("\$${product.price} - ${product.title}"),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<ProductsViewModel>().getAllProducts();
        },
      ),
    );
  }
}
