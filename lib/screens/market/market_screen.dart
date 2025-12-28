import 'package:flutter/material.dart';
import 'chart_screen.dart';
import '../../widgets/glassmorphic_container.dart';

class MarketScreen extends StatelessWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> stocks = [
      {'symbol': 'AAPL', 'name': 'Apple Inc.', 'price': 195.12, 'change': 1.23},
      {
        'symbol': 'GOOGL',
        'name': 'Alphabet Inc.',
        'price': 2785.67,
        'change': -5.12,
      },
      {
        'symbol': 'TSLA',
        'name': 'Tesla Inc.',
        'price': 720.50,
        'change': 10.45,
      },
      {
        'symbol': 'INFY',
        'name': 'Infosys Ltd.',
        'price': 18.23,
        'change': 0.12,
      },
      {
        'symbol': 'RELIANCE',
        'name': 'Reliance Ind.',
        'price': 32.45,
        'change': -0.34,
      },
    ];
    return Center(
      child: GlassmorphicContainer(
        width: 500,
        height: 520,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: ListView.builder(
            itemCount: stocks.length,
            itemBuilder: (context, index) {
              final stock = stocks[index];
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
                    'Price: \u20b9${stock['price']}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  trailing: Text(
                    '${stock['change'] > 0 ? '+' : ''}${stock['change']}',
                    style: TextStyle(
                      color: stock['change'] > 0 ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChartScreen(),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
