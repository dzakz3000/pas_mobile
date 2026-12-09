import 'package:flutter/material.dart';

import '../components/custom_elevatedbutton.dart';
import '../components/qty_stepper.dart';
import '../controllers/cart_controller.dart';
import '../models/food_item.dart';
import '../utils/rupiah.dart';
import 'cart_page.dart';

class PilihMakananPage extends StatefulWidget {
  const PilihMakananPage({super.key});

  @override
  State<PilihMakananPage> createState() => _PilihMakananPageState();
}

class _PilihMakananPageState extends State<PilihMakananPage> {
  final cart = CartController.instance;
  String _category = 'Semua';

  List<String> get _categories =>
      ['Semua', ...dummyMenu.map((f) => f.category).toSet()];

  void _openCart() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const CartPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final foods = _category == 'Semua'
        ? dummyMenu
        : dummyMenu.where((f) => f.category == _category).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Makanan'),
        actions: [
          ListenableBuilder(
            listenable: cart,
            builder: (context, _) => IconButton(
              onPressed: _openCart,
              icon: Badge(
                label: Text('${cart.totalItems}'),
                isLabelVisible: cart.totalItems > 0,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final c = _categories[i];
                return ChoiceChip(
                  label: Text(c),
                  selected: c == _category,
                  onSelected: (_) => setState(() => _category = c),
                );
              },
            ),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: cart,
              builder: (context, _) => ListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                itemCount: foods.length,
                itemBuilder: (context, i) =>
                    _FoodCard(food: foods[i], cart: cart),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          if (cart.isEmpty) return const SizedBox.shrink();
          return SafeArea(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 8,
                    color: Colors.black12,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('${cart.totalItems} item'),
                        Text(
                          rupiah(cart.subtotal),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 170,
                    child: CustomElevatedbutton(
                      text: 'Lihat Keranjang',
                      fontSize: 14,
                      onPressed: _openCart,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  final FoodItem food;
  final CartController cart;

  const _FoodCard({required this.food, required this.cart});

  @override
  Widget build(BuildContext context) {
    final qty = cart.qtyOf(food.id);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(food.emoji, style: const TextStyle(fontSize: 30)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (food.hasDiscount) ...[
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '-${food.discountPercent}%',
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          rupiah(food.price),
                          style: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                  ],
                  Text(
                    rupiah(food.finalPrice),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (qty == 0)
              SizedBox(
                width: 96,
                child: CustomElevatedbutton(
                  text: 'Tambah',
                  fontSize: 13,
                  onPressed: () => cart.add(food),
                ),
              )
            else
              QtyStepper(
                qty: qty,
                onAdd: () => cart.add(food),
                onRemove: () => cart.decrease(food.id),
              ),
          ],
        ),
      ),
    );
  }
}