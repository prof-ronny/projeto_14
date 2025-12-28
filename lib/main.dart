import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'models/produto.dart';
import 'providers/produto_provider.dart';
import 'pages/lista_produtos_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ProdutoAdapter());

  runApp(
    ChangeNotifierProvider(
      create: (_) => ProdutoProvider()..carregarProdutos(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Produtos',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ListaProdutosPage(),
    );
  }
}
