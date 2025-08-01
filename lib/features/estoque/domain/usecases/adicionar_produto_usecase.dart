import 'dart:io';

import 'package:my_estoque_app/features/estoque/data/repositories/firebase_produto_repository.dart';

class AdicionarProdutoUseCase {
  final FirebaseProdutoRepository repository;

  AdicionarProdutoUseCase(this.repository);

  Future<void> call({
    required String nome,
    required String quantidade,
    required DateTime validade,
    required String categoria,
    required File imagem,
  }) async {
    await repository.adicionarProduto(
      nome: nome,
      quantidade: quantidade,
      validade: validade,
      categoria: categoria,
      imagem: imagem,
    );
  }
}
