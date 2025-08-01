import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:my_estoque_app/features/estoque/domain/usecases/adicionar_produto_usecase.dart';

class AddOrEditProdutoViewModel extends GetxController {
  var loading = false.obs;

  Rx<File?> imagemSelecionada = Rx<File?>(null);

  final ImagePicker _picker = ImagePicker();

  final AdicionarProdutoUseCase adicionarProdutoUseCase = Get.find();

  // Função para pegar imagem da câmera ou galeria
  Future<void> pegarImagem(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      File? croppedFile = await _cropImage(pickedFile.path);

      if (croppedFile != null) {
        imagemSelecionada.value = croppedFile;
      } else {
        // Se o usuário não recortar, usamos a imagem original
        imagemSelecionada.value = File(pickedFile.path);
      }
    }
  }

  // Função para recortar imagem
  Future<File?> _cropImage(String path) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Recortar imagem',
          toolbarColor: Colors.deepPurple,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: false,
        ),
        IOSUiSettings(title: 'Recortar imagem'),
      ],
    );

    if (croppedFile != null) {
      return File(croppedFile.path);
    }
    return null;
  }

  final nomeController = TextEditingController();
  final quantidadeController = TextEditingController();
  final validadeController = TextEditingController();

  final unidades = ['unidades', 'kg', 'gramas', 'litros'];

  final unidadeSelecionada = ''.obs;

  final categorias = <String>[].obs;

  final categoriaSelecionada = ''.obs;

  void adicionarCategoria(String novaCategoria) {
    if (novaCategoria.isNotEmpty && !categorias.contains(novaCategoria)) {
      categorias.add(novaCategoria);
      categoriaSelecionada.value = novaCategoria; // seleciona automaticamente
    }
  }

  void limparCampos() {
    nomeController.clear();
    quantidadeController.clear();
    validadeController.clear();
    unidadeSelecionada.value = '';
    categoriaSelecionada.value = '';
  }

  @override
  void onClose() {
    nomeController.dispose();
    quantidadeController.dispose();
    validadeController.dispose();
    super.onClose();
  }

  Future<void> salvarProduto() async {
    if (imagemSelecionada.value == null) {
      Get.snackbar('Erro', 'Selecione uma imagem');
      return;
    }

    loading.value = true;

    try {
      await adicionarProdutoUseCase.call(
        nome: nomeController.text,
        quantidade: quantidadeController.text,
        validade: DateTime.parse(
          validadeController.text.split('/').reversed.join('-'),
        ), // exemplo para dd/MM/yyyy -> yyyy-MM-dd
        categoria: categoriaSelecionada.value,
        imagem: imagemSelecionada.value!,
      );

      Get.snackbar('Sucesso', 'Produto salvo com sucesso!');
      limparCampos();
      Get.back();
    } catch (e) {
      Get.snackbar('Erro', 'Falha ao salvar produto: $e');
    } finally {
      loading.value = false;
    }
  }
}
