import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/produto_provider.dart';

class ListaProdutosPage extends StatelessWidget {
  const ListaProdutosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProdutoProvider>();

    if (provider.carregando) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Produtos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => provider.carregarProdutos(),
          ),
        ],
      ),
      body: Column(
        children: [
          Text(provider.origem, style: const TextStyle(fontSize: 14)),
          Expanded(
            child: ListView.builder(
              itemCount: provider.produtos.length,
              itemBuilder: (_, index) {
                final produto = provider.produtos[index];
                return ListTile(
                  title: Text(produto.nome),
                  subtitle: Text('R\$ ${produto.preco.toStringAsFixed(2)}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
