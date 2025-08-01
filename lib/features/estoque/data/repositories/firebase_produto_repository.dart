import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class FirebaseProdutoRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<void> adicionarProduto({
    required String nome,
    required String quantidade,
    required DateTime validade,
    required String categoria,
    required File imagem,
  }) async {
    try {
      // 1. Gerar nome único da imagem
      final String idImagem = const Uuid().v4();

      // 2. Subir imagem pro Firebase Storage
      final ref = _storage.ref().child('produtos').child('$idImagem.jpg');
      await ref.putFile(imagem);

      // 3. Obter URL da imagem
      final String imageUrl = await ref.getDownloadURL();

      // 4. Salvar dados no Firestore
      await _firestore.collection('produtos').add({
        'nome': nome,
        'quantidade': quantidade,
        'validade': validade.toIso8601String(),
        'categoria': categoria,
        'imagemUrl': imageUrl,
        'criadoEm': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      rethrow;
    }
  }
}
