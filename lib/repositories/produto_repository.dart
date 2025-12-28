import '../models/produto.dart';
import '../services/produto_service.dart';
import '../storage/produto_cache.dart';

class ProdutoRepository {
  final ProdutoService _service = ProdutoService();

  Future<List<Produto>> getProdutos() async {
    try {
      final dadosApi = await _service.buscarProdutos();
      final produtos = dadosApi.map((json) => Produto.fromJson(json)).toList();
      await ProdutoCache.salvar(produtos);
      return produtos;
    } catch (_) {
      throw Exception('API indisponível, usando cache local');
    }
  }
}
