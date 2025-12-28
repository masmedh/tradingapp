import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock order history data
    final List<Map<String, dynamic>> orders = [
      {
        'symbol': 'AAPL',
        'type': 'Buy',
        'qty': 10,
        'price': 180.00,
        'status': 'Completed',
      },
      {
        'symbol': 'TSLA',
        'type': 'Sell',
        'qty': 2,
        'price': 710.00,
        'status': 'Completed',
      },
      {
        'symbol': 'RELIANCE',
        'type': 'Buy',
        'qty': 20,
        'price': 30.00,
        'status': 'Completed',
      },
    ];

    return Center(
      child: SizedBox(
        width: 500,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const _PlaceOrderDialog(),
                  );
                },
                child: const Text('Place New Order'),
              ),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];
                  return Card(
                    color: Colors.black.withOpacity(0.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(child: Text(order['symbol'][0])),
                      title: Text(
                        '${order['type']} ${order['qty']} ${order['symbol']}',
                        style: const TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        'Price: ₹${order['price']}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: Text(
                        order['status'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.greenAccent,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceOrderDialog extends StatefulWidget {
  const _PlaceOrderDialog({super.key});

  @override
  State<_PlaceOrderDialog> createState() => _PlaceOrderDialogState();
}

class _PlaceOrderDialogState extends State<_PlaceOrderDialog> {
  String _type = 'Buy';
  String _symbol = '';
  int _qty = 1;
  double _price = 0.0;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Place Order'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _type,
              items: const [
                DropdownMenuItem(value: 'Buy', child: Text('Buy')),
                DropdownMenuItem(value: 'Sell', child: Text('Sell')),
              ],
              onChanged: (val) => setState(() => _type = val ?? 'Buy'),
              decoration: const InputDecoration(labelText: 'Order Type'),
            ),
            TextField(
              decoration: const InputDecoration(labelText: 'Symbol'),
              onChanged: (val) => setState(() => _symbol = val),
            ),
            TextField(
              decoration: const InputDecoration(labelText: 'Quantity'),
              keyboardType: TextInputType.number,
              onChanged: (val) => setState(() => _qty = int.tryParse(val) ?? 1),
            ),
            TextField(
              decoration: const InputDecoration(labelText: 'Price'),
              keyboardType: TextInputType.number,
              onChanged: (val) =>
                  setState(() => _price = double.tryParse(val) ?? 0.0),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            // Place order logic (mock)
            Navigator.pop(context);
          },
          child: const Text('Place Order'),
        ),
      ],
    );
  }
}
