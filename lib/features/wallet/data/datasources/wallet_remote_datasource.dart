import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/txn_model.dart';

abstract class WalletRemoteDataSource {
  Future<double> fetchBalance();

  Future<List<TxnModel>> fetchTransactions();

  Future<bool> sendMoney(double amount);
}

class WalletRemoteDataSourceImpl implements WalletRemoteDataSource {
  final http.Client client;

  WalletRemoteDataSourceImpl(this.client);

  final String baseUrl =
      "https://my-json-server.typicode.com/mgcaguioa/mock-data";

  @override
  Future<double> fetchBalance() async {
    final walletUrl = '$baseUrl/wallet';
    final response = await client.get(Uri.parse(walletUrl));

    if (response.statusCode != 200) {
      throw Exception("Failed to load wallet");
    }
    final jsonData = json.decode(response.body);
    return (jsonData["balance"] as num).toDouble();
  }

  @override
  Future<List<TxnModel>> fetchTransactions() async {
    final txnListUrl = '$baseUrl/wallet_txn';
    final response = await client.get(Uri.parse(txnListUrl));

    if (response.statusCode != 200) {
      throw Exception("Failed to load transactions");
    }
    List jsonData = json.decode(response.body);
    return jsonData.map((e) => TxnModel.fromJson(e)).toList();
  }

  @override
  Future<bool> sendMoney(double amount) async {
    final txnListUrl = '$baseUrl/wallet_txn';
    final response = await client.post(
      Uri.parse(txnListUrl),
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "amount": amount,
        "type": "debit",
        "reference_no":
            "REF-${DateTime.now().millisecondsSinceEpoch.toString()}",
        "created_at": DateTime.now().toIso8601String(),
      }),
    );
    return response.statusCode == 200 || response.statusCode == 201;
  }
}
