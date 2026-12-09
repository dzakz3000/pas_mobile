import 'package:flutter/material.dart';

import '../components/custom_elevatedbutton.dart';
import '../components/qty_stepper.dart';
import '../controllers/cart_controller.dart';
import '../utils/rupiah.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final cart = CartController.instance;
  final _promoController = TextEditingController();
  String? _promoError;

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  void _applyPromo() {
    final error = cart.applyPromo(_promoController.text);
    setState(() => _promoError = error);
    if (error == null) _promoController.clear();
  }

  void _applyPromoFromChip(String code) {
    _promoController.text = code;
    _applyPromo();
  }

  Future<void> _checkout() async {
    final total = cart.total;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pesanan berhasil 🎉'),
        content: Text('Total pembayaran ${rupiah(total)}.\nTerima kasih sudah memesan!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    cart.clear();
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang'),
        actions: [
          ListenableBuilder(
            listenable: cart,
            builder: (context, _) => cart.isEmpty
                ? const SizedBox.shrink()
                : TextButton(
              onPressed: cart.clear,
              child: const Text('Kosongkan'),
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          if (cart.isEmpty) return _emptyState(context);

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    for (final line in cart.lines) _lineTile(line),
                    const SizedBox(height: 16),
                    _promoSection(context),
                  ],
                ),
              ),
              _summary(context),
            ],
          );
        },
      ),
    );
  }

  Widget _emptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🛒', style: TextStyle(fontSize: 56)),
          const SizedBox(height: 12),
          const Text(
            'Keranjangmu masih kosong',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 200,
            child: CustomElevatedbutton(
              text: 'Pilih Makanan',
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _lineTile(CartLine line) {
    final food = line.food;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Text(food.emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  if (food.hasDiscount)
                    Text(
                      rupiah(food.price),
                      style: const TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  Text(
                    rupiah(line.subtotal),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            QtyStepper(
              qty: line.qty,
              onAdd: () => cart.add(food),
              onRemove: () => cart.decrease(food.id),
            ),
            IconButton(
              onPressed: () => cart.remove(food.id),
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ),
    );
  }

  Widget _promoSection(BuildContext context) {
    final promo = cart.promo;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Kode Promo',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 8),
        if (promo != null) ...[
          Chip(
            avatar: const Icon(Icons.local_offer, size: 18),
            label: Text('${promo.code} dipakai'),
            onDeleted: () {
              cart.removePromo();
              setState(() => _promoError = null);
            },
          ),
          if (!cart.promoActive)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'Belanja minimal ${rupiah(promo.minPurchase)} supaya promo ini berlaku.',
                style: TextStyle(color: Colors.orange.shade800, fontSize: 12),
              ),
            ),
        ] else ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _promoController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    hintText: 'Masukkan kode promo',
                    errorText: _promoError,
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                  onSubmitted: (_) => _applyPromo(),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 90,
                child: CustomElevatedbutton(
                  text: 'Pakai',
                  fontSize: 14,
                  onPressed: _applyPromo,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final p in CartController.availablePromos)
                Tooltip(
                  message: p.description,
                  child: ActionChip(
                    label: Text(p.code),
                    onPressed: () => _applyPromoFromChip(p.code),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _summaryRow(String label, String value,
      {bool bold = false, Color? color}) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      fontSize: bold ? 17 : 14,
      color: color,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }

  Widget _summary(BuildContext context) {
    final green = Colors.green.shade700;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: const [
          BoxShadow(blurRadius: 8, color: Colors.black12, offset: Offset(0, -2)),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _summaryRow('Harga normal', rupiah(cart.normalTotal)),
              if (cart.menuDiscount > 0)
                _summaryRow(
                  'Diskon menu',
                  '-${rupiah(cart.menuDiscount)}',
                  color: green,
                ),
              if (cart.promoActive)
                _summaryRow(
                  'Promo ${cart.promo!.code}',
                  '-${rupiah(cart.promoDiscount)}',
                  color: green,
                ),
              _summaryRow(
                'PPN ${CartController.ppnPercent}%',
                rupiah(cart.ppn),
              ),
              const Divider(),
              _summaryRow('Total bayar', rupiah(cart.total), bold: true),
              const SizedBox(height: 10),
              SizedBox(s
                width: double.infinity,
                child: CustomElevatedbutton(
                  text: 'Checkout',
                  onPressed: _checkout,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}