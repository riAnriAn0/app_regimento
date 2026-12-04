class Assunto {
  final String nome;
  final List<String> tags;

  const Assunto({required this.nome, required this.tags});
}

const List<Assunto> assuntos = [
  Assunto(nome: 'Provas', tags: ['prova', 'avaliacao', 'cola']),
  Assunto(nome: 'Celular', tags: ['celular']),
  Assunto(nome: 'Uniforme', tags: ['uniforme']),
  Assunto(nome: 'Brigas', tags: ['briga', 'agressao']),
  Assunto(nome: 'Respeito e bullying', tags: ['respeito', 'bullying', 'assedio']),
  Assunto(nome: 'Patrimônio', tags: ['patrimonio', 'vandalismo', 'furto']),
  Assunto(nome: 'Moradia', tags: ['moradia', 'alojamento']),
  Assunto(nome: 'Álcool e drogas', tags: ['alcool', 'drogas', 'bebida', 'fumar']),
];