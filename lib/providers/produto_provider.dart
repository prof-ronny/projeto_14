import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../repositories/produto_repository.dart';
import '../storage/produto_cache.dart';

class ProdutoProvider extends ChangeNotifier {
  final ProdutoRepository _repository = ProdutoRepository();

  List<Produto> produtos = [];
  bool carregando = false;
  String origem = ''; // API ou Cache

  Future<void> carregarProdutos() async {
    carregando = true;
    notifyListeners();

    try {
      produtos = await _repository.getProdutos();
      origem = 'Dados da API';
    } catch (_) {
      produtos = await ProdutoCache.carregar();
      origem = 'Dados do Cache Local';
      debugPrint('Carregando dados do cache local devido a falha na API');
    }

    carregando = false;
    notifyListeners();
  }
}
