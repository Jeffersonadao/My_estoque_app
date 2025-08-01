import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_estoque_app/core/theme/app_colors.dart';
import 'package:my_estoque_app/features/estoque/data/repositories/firebase_produto_repository.dart';
import 'package:my_estoque_app/features/estoque/domain/usecases/adicionar_produto_usecase.dart';
import 'package:my_estoque_app/features/estoque/presentation/pages/home_page.dart';
//import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  

  Get.put(FirebaseProdutoRepository());
  Get.put(AdicionarProdutoUseCase(Get.find()));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(backgroundColor: AppColors.primary),
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
      ),
      home: Scaffold(body: const Center(child: HomePage())),
    );
  }
}
