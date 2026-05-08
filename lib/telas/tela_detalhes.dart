import 'package:flutter/material.dart';
import '../models/model.dart';

class TelaDetalhes extends StatelessWidget {
  const TelaDetalhes({super.key});

  @override
  Widget build(BuildContext context) {
    final Item item = ModalRoute.of(context)!.settings.arguments as Item;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes do Item'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min, 
              children: [
                Text(
                  item.title,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const Divider(height: 30),
                
                _construirLinhaDetalhe(Icons.description, "Descrição", item.description),
                const SizedBox(height: 15),
                _construirLinhaDetalhe(Icons.category, "Categoria", item.category),
                const SizedBox(height: 15),
                _construirLinhaDetalhe(Icons.calendar_today, "Data Prevista", item.dueDate),
                const SizedBox(height: 15),
                
                _construirLinhaDetalhe(
                  Icons.priority_high,
                  "Importante",
                  item.isImportant ? "Sim" : "Não",
                  corIcone: item.isImportant ? Colors.red : Colors.grey,
                ),
                const SizedBox(height: 15),
                
                _construirLinhaDetalhe(
                  Icons.check_circle,
                  "Realizado",
                  item.isDone ? "Sim" : "Não",
                  corIcone: item.isDone ? Colors.green : Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _construirLinhaDetalhe(IconData icone, String rotulo, String valor, {Color? corIcone}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icone, color: corIcone ?? Colors.blue, size: 28),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(rotulo, style: const TextStyle(fontSize: 14, color: Colors.grey)),
              Text(
                valor.isEmpty ? "Não informado" : valor, 
                style: const TextStyle(fontSize: 18)
              ),
            ],
          ),
        ),
      ],
    );
  }
}