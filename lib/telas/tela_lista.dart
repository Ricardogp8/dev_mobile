import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/provider.dart';
import '../models/model.dart';
import '../util/rotas.dart';

class TelaLista extends StatelessWidget {
  final String titulo;
  const TelaLista({super.key, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, 
      child: Scaffold(
        appBar: AppBar(
          title: Text(titulo),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.star), text: "Importantes"),
              Tab(icon: Icon(Icons.check_circle), text: "Realizadas"),
              Tab(icon: Icon(Icons.warning_amber), text: "Atrasadas"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _ListaFiltrada(filtro: 'importantes'),
            _ListaFiltrada(filtro: 'realizadas'),
            _ListaFiltrada(filtro: 'atrasadas'),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, Rotas.telaForm);
          },
          tooltip: 'Novo Item',
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class _ListaFiltrada extends StatelessWidget {
  final String filtro;
  const _ListaFiltrada({required this.filtro});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    List<Item> itens = provider.itens;
    List<Item> filtrados = [];

    if (filtro == 'importantes') {
      filtrados = itens.where((item) => item.isImportant).toList();
    } else if (filtro == 'realizadas') {
      filtrados = itens.where((item) => item.isDone).toList();
    } else if (filtro == 'atrasadas') {
      filtrados = itens.where((item) {
        try {
          DateTime data = DateTime.parse(item.dueDate);
          return data.isBefore(DateTime.now()) && !item.isDone;
        } catch (e) {
          return false;
        }
      }).toList();
    }

    if (filtrados.isEmpty) {
      return const Center(
        child: Text(
          "Nenhum item encontrado nesta aba.",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: filtrados.length,
      itemBuilder: (context, index) {
        final item = filtrados[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          elevation: 2,
          child: ListTile(
            title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("Data: ${item.dueDate}"),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.redAccent),
              onPressed: () => provider.removeItem(item.id!),
            ),
            onTap: () {
              Navigator.pushNamed(context, Rotas.telaDetalhes, arguments: item);
            },
          ),
        );
      },
    );
  }
}