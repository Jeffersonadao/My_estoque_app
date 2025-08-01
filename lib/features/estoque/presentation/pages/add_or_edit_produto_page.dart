import 'package:brasil_fields/brasil_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:my_estoque_app/features/estoque/presentation/viewmodels/add_or_edit_produto_viewmodel.dart';

class AddOrEditProdutoPage extends StatefulWidget {
  const AddOrEditProdutoPage({super.key});

  @override
  State<AddOrEditProdutoPage> createState() => _AddOrEditProdutoPageState();
}

class _AddOrEditProdutoPageState extends State<AddOrEditProdutoPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final AddOrEditProdutoViewModel viewModel = Get.put(
      AddOrEditProdutoViewModel(),
    );
    const List<String> categorias = [];
    String? categoriaSelecionada;

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: const Text("Adicionar Produto"),
          centerTitle: true,
        ),
        body: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    Obx(() {
                      return InkWell(
                        onTap: () {
                          Get.bottomSheet(
                            Container(
                              color: Colors.white,
                              child: Wrap(
                                children: [
                                  ListTile(
                                    leading: const Icon(Icons.photo_library),
                                    title: const Text('Galeria'),
                                    onTap: () {
                                      viewModel.pegarImagem(
                                        ImageSource.gallery,
                                      );
                                      Get.back(); // fecha o bottomsheet
                                    },
                                  ),
                                  ListTile(
                                    leading: const Icon(Icons.camera_alt),
                                    title: const Text('Câmera'),
                                    onTap: () {
                                      viewModel.pegarImagem(ImageSource.camera);
                                      Get.back(); // fecha o bottomsheet
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        child: Container(
                          height: 150,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(12),
                            image:
                                viewModel.imagemSelecionada.value != null
                                    ? DecorationImage(
                                      image: FileImage(
                                        viewModel.imagemSelecionada.value!,
                                      ),
                                      fit: BoxFit.cover,
                                    )
                                    : null,
                          ),
                          child:
                              viewModel.imagemSelecionada.value == null
                                  ? const Center(
                                    child: Text("Selecionar imagem"),
                                  )
                                  : null,
                        ),
                      );
                    }),

                    const SizedBox(height: 16),

                    TextFormField(
                      controller: viewModel.nomeController,
                      decoration: InputDecoration(
                        labelText: 'Nome do Produto',
                        hintText: 'Digite o nome do Produto',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, insira o nome do produto';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: viewModel.quantidadeController,
                            decoration: InputDecoration(
                              labelText: 'Quantidade',
                              hintText: 'Digite a quantidade',
                            ),
                            keyboardType:
                                const TextInputType.numberWithOptions(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 100,
                          child: Obx(
                            () => DropdownButtonFormField<String>(
                              decoration: const InputDecoration(
                                labelText: 'Unidade',
                              ),
                              items:
                                  viewModel.unidades.map((unidade) {
                                    return DropdownMenuItem<String>(
                                      value: unidade,
                                      child: Text(unidade),
                                    );
                                  }).toList(),
                              value:
                                  viewModel.unidadeSelecionada.value.isEmpty
                                      ? viewModel.unidades[0]
                                      : viewModel.unidadeSelecionada.value,
                              onChanged: (String? valorSelecionado) {
                                if (valorSelecionado != null) {
                                  viewModel.unidadeSelecionada.value =
                                      valorSelecionado;
                                }
                              },
                              validator: (valor) {
                                if (valor == null || valor.isEmpty) {
                                  return 'Selecione uma unidade';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    TextFormField(
                      controller: viewModel.validadeController,
                      decoration: InputDecoration(
                        labelText: 'Validade',
                        hintText: 'dd/mm/aaaa',
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        DataInputFormatter(),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Insira a data de validade';
                        }

                        try {
                          final date = DateFormat(
                            'dd/MM/yyyy',
                          ).parseStrict(value);
                          final hoje = DateTime.now();

                          if (date.isBefore(hoje)) {
                            return 'A validade deve ser futura';
                          }
                        } catch (e) {
                          return 'Data inválida';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Obx(
                            () => DropdownButtonFormField<String>(
                              decoration: const InputDecoration(
                                labelText: 'Categoria',
                              ),
                              items:
                                  viewModel.categorias.map((categoria) {
                                    return DropdownMenuItem<String>(
                                      value: categoria,
                                      child: Text(categoria),
                                    );
                                  }).toList(),
                              value:
                                  viewModel.categoriaSelecionada.value.isEmpty
                                      ? null
                                      : viewModel.categoriaSelecionada.value,
                              onChanged: (String? valor) {
                                if (valor != null) {
                                  viewModel.categoriaSelecionada.value = valor;
                                }
                              },
                              validator: (valor) {
                                if (valor == null || valor.isEmpty) {
                                  return 'Selecione uma categoria';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () {
                            final TextEditingController categoriaController =
                                TextEditingController();

                            Get.dialog(
                              AlertDialog(
                                title: const Text('Adicionar Categoria'),
                                content: TextField(
                                  controller: categoriaController,
                                  autofocus: true,
                                  decoration: const InputDecoration(
                                    labelText: 'Nome da Categoria',
                                    hintText: 'Digite a nova categoria',
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Get.back(); // fecha o diálogo
                                    },
                                    child: const Text('Cancelar'),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      final novaCategoria =
                                          categoriaController.text.trim();
                                      if (novaCategoria.isEmpty) {
                                        Get.snackbar(
                                          'Erro',
                                          'Digite uma categoria válida',
                                          snackPosition: SnackPosition.BOTTOM,
                                        );
                                        return;
                                      }

                                      // Adiciona a categoria via ViewModel
                                      viewModel.adicionarCategoria(
                                        novaCategoria,
                                      );

                                      Get.back(); // fecha o diálogo
                                    },
                                    child: const Text('Adicionar'),
                                  ),
                                ],
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(12),
                            shape: const CircleBorder(),
                          ),
                          child: const Icon(Icons.add),
                        ),
                      ],
                    ),

                    const SizedBox(height: 50),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {
                            // Limpa os campos do ViewModel
                            viewModel.limparCampos();
                            // Fecha a página com Get
                            Get.back();
                          },
                          child: const Text('Cancelar'),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              await viewModel.salvarProduto();
                            }
                          },
                          child: Obx(
                            () =>
                                viewModel.loading.value
                                    ? CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                    : const Text('Salvar'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
