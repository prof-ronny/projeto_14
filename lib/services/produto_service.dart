import 'package:dio/dio.dart';

class ProdutoService {
  final Dio _dio = Dio();

  Future<List<dynamic>> buscarProdutos() async {
    final resposta = await _dio.get('https://fakestoreapi.com/products');
    return resposta.data; // JSON puro
  }
}
