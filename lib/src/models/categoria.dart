import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'artigo.dart';

class Categoria {
  final String nome;
  final String subtitulo;
  final IconData icone;

  final List<String> categoriasDoJson;

  final Gravidade? somenteGravidade;

  const Categoria({
    required this.nome,
    required this.subtitulo,
    required this.icone,
    required this.categoriasDoJson,
    this.somenteGravidade,
  });

  bool pertence(Artigo artigo) {
    if (!categoriasDoJson.contains(artigo.categoria)) return false;
    if (somenteGravidade != null && artigo.gravidade != somenteGravidade) {
      return false;
    }
    return true;
  }
}

const List<Categoria> categorias = [
  Categoria(
    nome: 'Direitos',
    subtitulo: 'O que o IF te garante',
    icone: Icons.verified_user_outlined,
    categoriasDoJson: ['direito'],
  ),
  Categoria(
    nome: 'Deveres',
    subtitulo: 'Sua parte no combinado',
    icone: Icons.assignment_outlined,
    categoriasDoJson: ['dever'],
  ),
  Categoria(
    nome: 'Dia a dia',
    subtitulo: 'Uniforme, celular, refeitório',
    icone: Icons.backpack_outlined,
    categoriasDoJson: ['ato_indisciplinar'],
    somenteGravidade: Gravidade.leve,
  ),
  Categoria(
    nome: 'Não pode',
    subtitulo: 'As infrações por gravidade',
    icone: Icons.block,
    categoriasDoJson: ['ato_indisciplinar'],
  ),
  Categoria(
    nome: 'E se der ruim?',
    subtitulo: 'Sanções e o que pesa',
    icone: Icons.warning_amber_rounded,
    categoriasDoJson: [
      'sancao', 'classificacao', 'agravante', 'atenuante',
      'excludente', 'reparacao_danos', 'responsabilidade',
    ],
  ),
  Categoria(
    nome: 'Se te chamarem',
    subtitulo: 'Processo, defesa e recurso',
    icone: Icons.balance,
    categoriasDoJson: ['processo', 'julgamento', 'comissao', 'recurso', 'impedimento'],
  ),
];