import 'package:flutter/material.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock watchlist data
    final List<Map<String, dynamic>> watchlist = [
      {'symbol': 'AAPL', 'name': 'Apple Inc.', 'price': 195.12},
      {'symbol': 'TSLA', 'name': 'Tesla Inc.', 'price': 720.50},
      {'symbol': 'RELIANCE', 'name': 'Reliance Ind.', 'price': 32.45},
    ];

    return Center(
      child: SizedBox(
        width: 500,
        child: ListView.builder(
          itemCount: watchlist.length,
          itemBuilder: (context, index) {
            final stock = watchlist[index];
            return Card(
              color: Colors.black.withOpacity(0.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: CircleAvatar(child: Text(stock['symbol'][0])),
                title: Text(
                  '${stock['symbol']} - ${stock['name']}',
                  style: const TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  'Price: ₹${stock['price']}',
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                  onPressed: () {},
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
