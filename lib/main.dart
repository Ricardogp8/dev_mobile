import 'package:flutter/material.dart';
import './providers/provider.dart'; 
import 'package:provider/provider.dart';
import 'util/rotas.dart';
import 'telas/tela_boas_vindas.dart';
import 'telas/tela_lista.dart';
import 'telas/tela_detalhes.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppProvider(), 
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),

        initialRoute: Rotas.telaBoasVindas,
        routes: {
          Rotas.telaBoasVindas: (context) => const TelaBoasVindas(titulo: "Início"),
          Rotas.telaLista: (context) => const TelaLista(titulo: "Minha lista"),
          Rotas.telaDetalhes: (context) => const TelaDetalhes(),
        },
        home: const Scaffold(
          body: Center(
            child: Text(
              "Gerenciador\n(Aguardando telas...)",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}