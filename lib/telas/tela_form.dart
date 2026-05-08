import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/provider.dart';
import '../models/model.dart';

class TelaForm extends StatefulWidget {
  final String titulo;
  const TelaForm({super.key, required this.titulo});

  @override
  State<TelaForm> createState() => _TelaFormState();
}

class _TelaFormState extends State<TelaForm> {
  final _tituloController = TextEditingController();
  final _descricaoController = TextEditingController();
  final _extraController = TextEditingController();
  
  DateTime? _dataSelecionada;
  bool _isImportant = false;
  bool _isDone = false;

  Future<void> _escolherData(BuildContext context) async {
    final DateTime? escolhida = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000), 
      lastDate: DateTime(2100), 
    );

    if (escolhida != null && escolhida != _dataSelecionada) {
      setState(() {
        _dataSelecionada = escolhida;
      });
    }
  }

  void _salvarDados() {
    if (_tituloController.text.isEmpty || _dataSelecionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, preencha o título e escolha uma data.')),
      );
      return;
    }

    final novoItem = Item(
      title: _tituloController.text,
      description: _descricaoController.text,
      dueDate: _dataSelecionada!.toIso8601String().split('T')[0], 
      isImportant: _isImportant,
      isDone: _isDone,
      category: _extraController.text,
    );

    Provider.of<AppProvider>(context, listen: false).addItem(novoItem);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.titulo),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _tituloController,
              decoration: const InputDecoration(
                labelText: 'Título',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            
            TextField(
              controller: _descricaoController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Descrição',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Text(
                    _dataSelecionada == null
                        ? 'Nenhuma data selecionada'
                        : 'Data: ${_dataSelecionada!.toIso8601String().split('T')[0]}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _escolherData(context),
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Escolher Data'),
                ),
              ],
            ),
            const Divider(),

            SwitchListTile(
              title: const Text('É um compromisso importante?'),
              value: _isImportant,
              onChanged: (bool valor) {
                setState(() { _isImportant = valor; });
              },
            ),

            SwitchListTile(
              title: const Text('Já foi realizado?'),
              value: _isDone,
              onChanged: (bool valor) {
                setState(() { _isDone = valor; });
              },
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _extraController,
              decoration: const InputDecoration(
                labelText: 'Informação Extra',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: _salvarDados,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text('Salvar Item'),
            ),
          ],
        ),
      ),
    );
  }
}