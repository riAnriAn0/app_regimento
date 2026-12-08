import '../theme/app_colors.dart';

class Artigo {
  final String id;
  final String artigo; 
  final String categoria; 
  final Gravidade? gravidade;
  final String titulo;
  final String explicacao;
  final String textoOficial;
  final List<String> sancoes;
  final List<String> tags;

  const Artigo({
    required this.id,
    required this.artigo,
    required this.categoria,
    required this.gravidade,
    required this.titulo,
    required this.explicacao,
    required this.textoOficial,
    required this.sancoes,
    required this.tags,
  });

  factory Artigo.fromJson(Map<String, dynamic> json) {
    return Artigo(
      id: json['id'],
      artigo: json['artigo'],
      categoria: json['categoria'],
      gravidade: _gravidadeDoTexto(json['classificacao']),
      titulo: json['titulo'],
      explicacao: json['explicacao_simples'],
      textoOficial: json['texto_oficial'],
      sancoes: List<String>.from(json['sancao_possivel'] ?? []),
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  String get textoSancoes {
    if (sancoes.isEmpty) {
      return 'Não se aplica';
    }
    final nomes = <String>[];
    for (final s in sancoes) {
      nomes.add(_nomeDaSancao(s));
    }
    final texto = nomes.join(' ou ');
    return texto[0].toUpperCase() + texto.substring(1);
  }

  bool contem(String termo) {
    if (titulo.toLowerCase().contains(termo)) return true;
    if (explicacao.toLowerCase().contains(termo)) return true;
    for (final tag in tags) {
      if (tag.contains(termo)) return true;
    }
    return false;
  }

  bool temAlgumaTag(List<String> tagsProcuradas) {
    for (final tag in tagsProcuradas) {
      if (tags.contains(tag)) return true;
    }
    return false;
  }
}

Gravidade? _gravidadeDoTexto(String? texto) {
  if (texto == 'leve') return Gravidade.leve;
  if (texto == 'media') return Gravidade.media;
  if (texto == 'grave') return Gravidade.grave;
  if (texto == 'gravissima') return Gravidade.gravissima;
  return null;
}

String _nomeDaSancao(String codigo) {
  if (codigo == 'advertencia_oral') return 'advertência oral';
  if (codigo == 'advertencia_escrita') return 'advertência escrita';
  if (codigo == 'suspensao_assistida') return 'suspensão assistida';
  if (codigo == 'desligamento') return 'desligamento';
  return codigo;
}
