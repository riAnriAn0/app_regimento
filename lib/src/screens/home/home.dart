import 'package:app_regimento/src/screens/login/login_google.dart';
import 'package:app_regimento/src/screens/login/tela_login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../data/regimento_dados.dart';
import '../../models/artigo.dart';
import '../../models/assunto.dart';
import '../../models/categoria.dart';
import '../../theme/app_colors.dart';
import '../widgets/card_logo_ifma.dart';
import 'widgets/barra_busca.dart';
import 'widgets/card_pergunta.dart';
import 'widgets/card_sabia_que.dart';
import 'widgets/chip_assunto.dart';
import 'widgets/chip_categoria.dart';
import 'widgets/detalhe_artigo.dart';
import 'widgets/mensagem_vazia.dart';
import 'package:url_launcher/url_launcher.dart';
import 'widgets/rodape_fonte.dart';

/// Tela principal: o resumo do regimento disciplinar.
class Home extends StatefulWidget {
  final User? usuario;

  const Home({super.key, required this.usuario});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Artigo> _artigos = [];
  bool _carregando = true;

  String _busca = '';
  Categoria _categoria = categorias[0]; 
  Assunto? _assunto;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final lista = await carregarArtigos();
    if (!mounted) return;
    setState(() {
      _artigos = lista;
      _carregando = false;
    });
  }

  /// Decide o que aparece na lista.
  /// Prioridade: busca > assunto > categoria.
  List<Artigo> _artigosFiltrados() {
    final termo = _busca.trim().toLowerCase();
    final resultado = <Artigo>[];

    for (final artigo in _artigos) {
      if (termo.isNotEmpty) {
        if (artigo.contem(termo)) resultado.add(artigo);
      } else if (_assunto != null) {
        if (artigo.temAlgumaTag(_assunto!.tags)) resultado.add(artigo);
      } else {
        if (_categoria.pertence(artigo)) resultado.add(artigo);
      }
    }
    return resultado;
  }
  
  Future<void> _sair() async {
    await LoginGoogle.sair();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const TelaLogin()),
      (rota) => false,
    );
  }

  void _escolherCategoria(Categoria categoria) {
    setState(() {
      _categoria = categoria;
      _assunto = null;
    });
  }

  void _escolherAssunto(Assunto assunto) {
    setState(() {
      // Tocar de novo no mesmo assunto desmarca
      if (_assunto == assunto) {
        _assunto = null;
      } else {
        _assunto = assunto;
      }
    });
  }

  void _abrirDetalhe(Artigo artigo) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DetalheArtigo(artigo: artigo, aoVerPdf: _abrirPdf),
    );
  }

// Cole aqui o link oficial do PDF no site do IFMA
  static const String linkRegimento = 'https://srmangabeiras.ifma.edu.br/wp-content/uploads/sites/26/2015/05/Regimento-Disciplinar-Discente-2.pdf';

  Future<void> _abrirPdf() async {
    final uri = Uri.parse(linkRegimento);
    final abriu = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!abriu && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível abrir o documento.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final lista = _artigosFiltrados();

    return Scaffold(  
      backgroundColor: AppColors.fundo,
      body: _carregando
          ? const Center(child: CircularProgressIndicator(color: AppColors.verde))
          : ListView(
              padding: EdgeInsets.zero,
              children: [
                CardLogoIfma(
                  textoPrincipal: 'Olá ${widget.usuario?.displayName ?? 'usuário'}!',
                  textoSecundario: 'As regras do campus, direto ao ponto.',
                  compactado: true,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      BarraBusca(
                        aoDigitar: (texto) => setState(() => _busca = texto),
                      ),
                      const SizedBox(height: 20),

                      // Abas: Direitos, Deveres, Dia a dia...
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final c in categorias)
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChipCategoria(
                                  nome: c.nome,
                                  icone: c.icone,
                                  selecionado: _assunto == null && c == _categoria,
                                  aoTocar: () => _escolherCategoria(c),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final a in assuntos)
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChipAssunto(
                                  nome: a.nome,
                                  selecionado: a == _assunto,
                                  aoTocar: () => _escolherAssunto(a),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      const CardSabiaQue(),
                      const SizedBox(height: 24),

                      Text(
                        _tituloDaLista(),
                        style: GoogleFonts.openSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.texto,
                        ),
                      ),
                      Text(
                        '${lista.length} itens',
                        style: GoogleFonts.openSans(
                          fontSize: 13,
                          color: AppColors.textoSecundario,
                        ),
                      ),
                      const SizedBox(height: 12),

                      if (lista.isEmpty) const MensagemVazia(),
                      for (final artigo in lista)
                        CardPergunta(
                          artigo: artigo,
                          aoTocar: () => _abrirDetalhe(artigo),
                        ),

                    ],
                  ),
                ),
                const SizedBox(height: 24),
                RodapeFonte(aoAbrirDocumento: _abrirPdf, aoSair: _sair),
              ],
            ),
      );
  }

  String _tituloDaLista() {
    if (_busca.trim().isNotEmpty) return 'Resultados da busca';
    if (_assunto != null) return _assunto!.nome;
    return '${_categoria.nome} · ${_categoria.subtitulo}';
  }
}
