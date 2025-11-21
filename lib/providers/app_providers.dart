import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/sampah_transaction.dart';

/// PROVIDER SALDO
final saldoProvider = StateNotifierProvider<SaldoNotifier, int>(
  (ref) => SaldoNotifier(10500),
);

class SaldoNotifier extends StateNotifier<int> {
  SaldoNotifier(super.state);

  void addSaldo(int coin) {
    state += coin;
  }
}

/// PROVIDER TRANSAKSI
class TransactionNotifier extends StateNotifier<List<SampahTransaction>> {
  TransactionNotifier() : super([]);

  void add(SampahTransaction t) => state = [t, ...state];
  void clearAll() => state = [];
}

final transactionProvider =
    StateNotifierProvider<TransactionNotifier, List<SampahTransaction>>(
      (ref) => TransactionNotifier(),
    );
