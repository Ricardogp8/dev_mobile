import 'package:flutter/material.dart';
import '../models/model.dart'; 
import '../helpers/db_helper.dart';

class AppProvider with ChangeNotifier {
  List<Item> _items = [];
  final DatabaseHelper _dbHelper = DatabaseHelper();

  List<Item> get itens => [..._items];

  Future<void> carregaDados() async {
    _items = await _dbHelper.getItens(); 
    notifyListeners();
  }

  Future<void> addItem(Item item) async {
    await _dbHelper.insertItem(item);
    await carregaDados();
  }

  Future<void> removeItem(int id) async {
    await _dbHelper.deleteItem(id);
    await carregaDados();
  }

  Future<void> updateItem(Item item) async {
    await _dbHelper.updateItem(item);
    await carregaDados();
  }

  Item? getMaisProximo() {
    if (_items.isEmpty) return null;
    
    List<Item> pendentes = _items.where((t) => !t.isDone).toList();
    if (pendentes.isEmpty) return null;

    pendentes.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return pendentes.first;
  }
}