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
    return Scaffold(
      backgroundColor: AppColors.fundo,
      body: Column(
        children: [
          CardLogoIfma(
            textoPrincipal: "Regimento sem complicação",
            textoSecundario:
                "As regras do campus, direto ao ponto. Entre com sua conta acadêmica para começar.",
          ),
          const SizedBox(height: 100),
          BoxLogin(aoEntrar: aoEntrar, carregando: carregando),
        ],
      ),
    );
  }
}
 