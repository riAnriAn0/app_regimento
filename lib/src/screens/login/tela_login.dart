import 'package:app_regimento/src/screens/home/home.dart';
import 'package:app_regimento/src/screens/login/widgets/box_login.dart';
import 'package:app_regimento/src/screens/widgets/card_logo_ifma.dart';
import 'package:app_regimento/src/screens/login/login_google.dart';
import 'package:app_regimento/src/theme/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
 
class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});
 
  @override
  State<TelaLogin> createState() => _TelaLoginState();
}
 
class _TelaLoginState extends State<TelaLogin> {
  bool carregando = false;
 
  Future<void> aoEntrar() async {
    if (carregando) return;
    setState(() => carregando = true);
 
    try {
      final User usuario = await LoginGoogle.entrar();
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
        builder: (context) => Home(usuario: usuario),
        ),
      );
    } catch (erro) {
      if (!mounted) return;
    } finally {
      if (mounted) setState(() => carregando = false);
    } 
  }

  @override
  Widget build(BuildContext context) {
    final paisagem =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final espaco = paisagem ? 24.0 : 100.0;

    return Scaffold(
      backgroundColor: AppColors.fundo,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CardLogoIfma(
                        textoPrincipal: "Regimento sem complicação",
                        textoSecundario:
                        "As regras do campus, direto ao ponto. Entre com sua conta acadêmica para começar.",
                      ),
                      SizedBox(height: espaco),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: BoxLogin(aoEntrar: aoEntrar, carregando: carregando),
                      ),
                      SizedBox(height: espaco),
                      const Padding(
                        padding: EdgeInsets.all(10),
                        child: Text(
                          "Problemas com a conta acadêmica? Procure a CAE ou o setor de TI do campus.",
                          style: TextStyle(fontSize: 12, color: Colors.black45),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
 