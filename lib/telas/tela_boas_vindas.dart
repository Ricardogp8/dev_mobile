import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/provider.dart';
import '../util/rotas.dart';

class TelaBoasVindas extends StatelessWidget {
  final String titulo;
  const TelaBoasVindas({super.key, required this.titulo});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    
    provider.carregaDados(); 
    
    final proximoItem = provider.getMaisProximo();

    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Bem-vindo ao Gerenciador!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            const Text(
              "Seu próximo compromisso pendente é:",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            
            if (proximoItem != null)
              Card(
                elevation: 4,
                color: Colors.blue[100],
                margin: const EdgeInsets.symmetric(horizontal: 30),
                child: ListTile(
                  title: Text(
                    proximoItem.title, 
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)
                  ),
                  subtitle: Text("Data prevista: ${proximoItem.dueDate}"),
                  leading: const Icon(Icons.event_note, size: 40, color: Colors.blue),
                ),
              )
            else
              const Text(
                "Nenhum item pendente!",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              
            const SizedBox(height: 40),
            
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, Rotas.telaLista);
              },
              icon: const Icon(Icons.list_alt),
              label: const Text("Acessar Lista Completa", style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}