
class ProdutoModel {
  String nome;
  String? quantidade;
  DateTime validade;
  String categoria;
  String? urlImagem;


  ProdutoModel({
    required this.nome,
    this.quantidade,
    required this.validade,
    required this.categoria,
    this.urlImagem,
    
  });


  
}
