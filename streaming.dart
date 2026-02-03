import 'dart:async';
import 'dart:math';

final Map<String, double> _initialPrices = {
  'Oro': 1950.50,
  'Plata': 23.80,
  'Diamante': 5500.00,
  'Bitcoin': 68000.75,
  'Ethereum': 3500.20,
};

Stream<Map<String, double>> getPriceStream() async* {
  final random = Random();
  var currentPrices = Map<String, double>.from(_initialPrices);

  while (true) {
    await Future.delayed(const Duration(seconds: 1));

    for (var asset in currentPrices.keys) {
      final changePercent = (random.nextDouble() * 20.0) - 10.0;
      final changeAmount = (currentPrices[asset] ?? 1.00) * (changePercent / 100.0);
      currentPrices[asset] = (currentPrices[asset] ?? 0.00) + changeAmount;
    }
    yield currentPrices;
  }
}

void main() async {
  final priceStream = getPriceStream();

  print('Iniciando simulación de precios de mercado...');
  await Future.delayed(const Duration(seconds: 2));
  await for (var prices in priceStream) {
    print('\x1B[2J\x1B[0;0H');
    print('--- Precios de Activos en Tiempo Real (USD) ---');
    print('Actualizado: ${DateTime.now().toIso8601String()}');
    print('---------------------------------------------');
    prices.forEach((asset, price) {
      final formattedPrice = price.toStringAsFixed(2);
      print('${asset.padRight(10)}: \$${formattedPrice}');
    });
    
    print('\n(Presiona Ctrl + C para detener)');
  }
}
