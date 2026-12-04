import 'package:flutter/material.dart';

/// Paleta "Pátio" do app Regimento sem complicação (IFMA Campus Caxias).
///
/// Uso:
///   Container(color: AppColors.verde)
///   MaterialApp(theme: AppColors.temaClaro, darkTheme: AppColors.temaEscuro)
///   AppColors.corGravidade(Gravidade.grave)
class AppColors {
  AppColors._();

  // ── Marca ─────────────────────────────────────────────
  static const verde = Color(0xFF0B7A43); // principal (verde IFMA)
  static const verdeEscuro = Color(0xFF075A31); // fim do gradiente do cabeçalho
  static const verdeClaro = Color(0xFFE8F3EC); // chips e botão secundário
  static const limao = Color(0xFFE1F7A8); // card "Sabia que?"
  static const limaoTexto = Color(0xFF1D3A07); // texto sobre o limão
  static const cabecalhoTexto = Color(0xFFE4F3EA); // texto secundário no cabeçalho

  static const gradienteCabecalho = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [verde, verdeEscuro],
  );

  // ── Modo claro ────────────────────────────────────────
  static const fundo = Color(0xFFF4F7F5);
  static const card = Color(0xFFFFFFFF);
  static const borda = Color(0xFFE1E8E3);
  static const divisoria = Color(0xFFE6ECE8);
  static const texto = Color(0xFF102017);
  static const textoSecundario = Color(0xFF56655C);
  static const caixaTextoOficial = Color(0xFFF1F5F2); // citação do regimento
  static const textoOficial = Color(0xFF4A5850);
  static const alca = Color(0xFFCCD5CF); // alça do bottom sheet
  static const rodape = Color(0xFF102017); // rodapé escuro
  static const overlay = Color(0x73000000); // preto 45% atrás do bottom sheet

  // ── Modo escuro ───────────────────────────────────────
  static const fundoEscuro = Color(0xFF0E1411);
  static const cardEscuro = Color(0xFF18211C);
  static const bordaEscuro = Color(0xFF24302A);
  static const textoEscuro = Color(0xFFEAF3EE);
  static const textoSecundarioEscuro = Color(0xFF9FB2A7);
  static const menta = Color(0xFF3DDC97); // destaque no modo escuro
  static const mentaTexto = Color(0xFF06281A); // texto sobre a menta

  // ── Escala de gravidade (únicas cores quentes do app) ─
  static const leve = Color(0xFF8FD17D);
  static const media = Color(0xFFFFD23F);
  static const grave = Color(0xFFFF9A3C);
  static const gravissima = Color(0xFFFF5A52);

  // ── Erro (ex.: conta não acadêmica no login) ──────────
  static const erroFundo = Color(0xFFFFF0EF);
  static const erroBorda = Color(0x66FF5A52); // #FF5A52 a 40%
  static const erroIcone = Color(0xFFC7362F);
  static const erroTexto = Color(0xFF7A1F1A);

  /// Cor de fundo do selo de gravidade.
  static Color corGravidade(Gravidade g) => switch (g) {
        Gravidade.leve => leve,
        Gravidade.media => media,
        Gravidade.grave => grave,
        Gravidade.gravissima => gravissima,
      };

  /// Cor do texto sobre o selo (branco só na gravíssima).
  static Color textoGravidade(Gravidade g) =>
      g == Gravidade.gravissima ? Colors.white : const Color(0xFF111111);

  // ── Temas prontos ─────────────────────────────────────
  static final ColorScheme esquemaClaro = ColorScheme.fromSeed(
    seedColor: verde,
    brightness: Brightness.light,
  ).copyWith(
    primary: verde,
    onPrimary: Colors.white,
    primaryContainer: verdeClaro,
    onPrimaryContainer: verde,
    secondary: verdeEscuro,
    tertiaryContainer: limao,
    onTertiaryContainer: limaoTexto,
    surface: card,
    onSurface: texto,
    onSurfaceVariant: textoSecundario,
    outline: borda,
    outlineVariant: divisoria,
    error: erroIcone,
    errorContainer: erroFundo,
    onErrorContainer: erroTexto,
  );

  static final ColorScheme esquemaEscuro = ColorScheme.fromSeed(
    seedColor: verde,
    brightness: Brightness.dark,
  ).copyWith(
    primary: menta,
    onPrimary: mentaTexto,
    primaryContainer: const Color(0xFF1D3B2D),
    onPrimaryContainer: menta,
    secondary: menta,
    tertiaryContainer: const Color(0xFF173026),
    onTertiaryContainer: const Color(0xFFD9F7E8),
    surface: cardEscuro,
    onSurface: textoEscuro,
    onSurfaceVariant: textoSecundarioEscuro,
    outline: bordaEscuro,
    outlineVariant: bordaEscuro,
    error: gravissima,
  );

  static final ThemeData temaClaro = ThemeData(
    useMaterial3: true,
    colorScheme: esquemaClaro,
    scaffoldBackgroundColor: fundo,
    dividerColor: divisoria,
  );

  static final ThemeData temaEscuro = ThemeData(
    useMaterial3: true,
    colorScheme: esquemaEscuro,
    scaffoldBackgroundColor: fundoEscuro,
    dividerColor: bordaEscuro,
  );
}

/// Níveis de gravidade das infrações do regimento.
enum Gravidade {
  leve('Leve'),
  media('Média'),
  grave('Grave'),
  gravissima('Gravíssima');
  
  final String rotulo;
  const Gravidade(this.rotulo);
}
