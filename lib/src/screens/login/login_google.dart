import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Domínio das contas acadêmicas do IFMA (confirmar com a TI do campus).
const String kDominioAcademico = 'acad.ifma.edu.br';

/// Serviço SÓ PARA TESTE: faz o login Google + Firebase e devolve o usuário.
/// Não guarda nada e não navega para lugar nenhum.
class LoginGoogle {
  LoginGoogle._();

  static bool _iniciado = false;

  static Future<void> _iniciar() async {
    if (_iniciado) return;
    // No Android o serverClientId vem do google-services.json (client_type 3).
    // hostedDomain faz o Google mostrar só contas do domínio acadêmico.
    await GoogleSignIn.instance.initialize();
    _iniciado = true;
  }

  /// Retorna o usuário do Firebase ou lança uma mensagem de erro (String).
  static Future<User> entrar() async {
    await _iniciar();

    final GoogleSignInAccount conta;
    try {
      conta = await GoogleSignIn.instance.authenticate(scopeHint: const ['email']);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw 'Login cancelado.';
      }
      throw 'Erro do Google Sign-In: ${e.code.name} ${e.description ?? ''}';
    }

    // A dica hostedDomain não é garantia: conferimos o e-mail de verdade.
    if (!conta.email.toLowerCase().endsWith('@$kDominioAcademico')) {
      await GoogleSignIn.instance.signOut();
      throw 'Use sua conta acadêmica (@$kDominioAcademico).\nConta usada: ${conta.email}';
    }

    final idToken = conta.authentication.idToken;
    if (idToken == null) {
      throw 'O Google não devolveu o idToken. Confira o client Web no google-services.json.';
    }

    try {
      final credencial = GoogleAuthProvider.credential(idToken: idToken);
      final resultado = await FirebaseAuth.instance.signInWithCredential(credencial);
      return resultado.user!;
    } on FirebaseAuthException catch (e) {
      throw 'Erro do Firebase: ${e.code} ${e.message ?? ''}';
    }
  }

    /// Desfaz o login para o próximo teste começar do zero.
  static Future<void> sair() async {
    await FirebaseAuth.instance.signOut();
    await GoogleSignIn.instance.signOut();
  }
}
