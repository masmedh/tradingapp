import 'package:flutter/material.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock portfolio data
    final List<Map<String, dynamic>> portfolio = [
      {
        'symbol': 'AAPL',
        'name': 'Apple Inc.',
        'quantity': 10,
        'avgPrice': 180.00,
        'currentPrice': 195.12,
      },
      {
        'symbol': 'TSLA',
        'name': 'Tesla Inc.',
        'quantity': 5,
        'avgPrice': 700.00,
        'currentPrice': 720.50,
      },
      {
        'symbol': 'RELIANCE',
        'name': 'Reliance Ind.',
        'quantity': 20,
        'avgPrice': 30.00,
        'currentPrice': 32.45,
      },
    ];

    return Center(
      child: SizedBox(
        width: 500,
        child: ListView.builder(
          itemCount: portfolio.length,
          itemBuilder: (context, index) {
            final stock = portfolio[index];
            final profitLoss =
                (stock['currentPrice'] - stock['avgPrice']) * stock['quantity'];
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
                  'Qty: ${stock['quantity']} | Avg: ₹${stock['avgPrice']} | Now: ₹${stock['currentPrice']}',
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: Text(
                  '₹${profitLoss.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: profitLoss >= 0 ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
