import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/artigo.dart';


Future<List<Artigo>> carregarArtigos() async {
  final texto = await rootBundle.loadString('assets/regimento_ifma.json');
  final dados = jsonDecode(texto);
  final List lista = dados['artigos'];

  final artigos = <Artigo>[];
  for (final item in lista) {
    artigos.add(Artigo.fromJson(item));
  }
  return artigos;
}