import 'dart:io';


import '../../data/models/produto_model.dart';

abstract class ProdutoRepository {
  Future<void> adicionarProduto(ProdutoModel produto, File imagem, {
    required String nome,
    required String? quantidade,
    required DateTime validade,
    required String categoria,
  });
}
