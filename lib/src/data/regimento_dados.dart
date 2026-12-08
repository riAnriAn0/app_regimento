import 'dart:convert';
import 'package:firebase_database/firebase_database.dart';
import '../models/artigo.dart';

Future<List<Artigo>> carregarRegimento() async {
  final snap = await FirebaseDatabase.instance.ref('/artigos').get();
  if (!snap.exists) return [];

  // Converte os tipos do Firebase para tipos JSON normais
  final dados = jsonDecode(jsonEncode(snap.value));

  // O Realtime pode devolver lista ou mapa ({"0": {...}, "1": {...}})
  final itens = dados is List ? dados : (dados as Map).values.toList();

  return itens
      .where((e) => e != null)
      .map((e) => Artigo.fromJson(Map.from(e)))
      .toList();
}