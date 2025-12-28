import 'package:hive/hive.dart';
import '../models/produto.dart';

class ProdutoCache {
  static const _boxName = 'produtosBox';

  static Future<void> salvar(List<Produto> produtos) async {
    final box = await Hive.openBox<Produto>(_boxName);
    await box.clear();
    await box.addAll(produtos);
  }

  static Future<List<Produto>> carregar() async {
    final box = await Hive.openBox<Produto>(_boxName);
    return box.values.toList();
  }
}
