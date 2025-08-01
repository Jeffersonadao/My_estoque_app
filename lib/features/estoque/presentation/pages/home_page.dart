import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_estoque_app/features/estoque/data/models/produto_model.dart';
import 'package:my_estoque_app/features/estoque/presentation/pages/add_or_edit_produto_page.dart';
import 'package:my_estoque_app/features/estoque/presentation/widgets/bottom_navigation_widget.dart';
import 'package:my_estoque_app/features/estoque/presentation/widgets/card_produto_widget.dart';
import 'package:my_estoque_app/features/estoque/presentation/widgets/drawer_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool mostrarCard = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: AppBar(title: Center(child: const Text('Meu Estoque'))),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          ),
          if (mostrarCard) CardProduto(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => AddOrEditProdutoPage());
        },
        shape: const CircleBorder(),
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomNavigation(),
    );
  }
}
