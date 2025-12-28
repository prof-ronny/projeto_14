import 'package:hive/hive.dart';

part 'produto.g.dart';

@HiveType(typeId: 1)
class Produto {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String nome;

  @HiveField(2)
  final double preco;

  Produto({required this.id, required this.nome, required this.preco});

  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      id: json['id'],
      nome: json['title'],
      preco: double.tryParse(json['price'].toString()) ?? 0.0,
    );
  }
}
