import 'personagem.dart';

class Barbaro extends Personagem{
  int furia = 1;

  Barbaro(String nome):super(nome, 1000, 200, 100);

  void furiaLoka(Personagem oponente){
    int dano = forca * furia - oponente.defesa;
    oponente.vida -= dano < 0 ? 0 : dano;
    if(oponente.vida <= 0){
      print('${oponente.nome} foi de arrasta pra cima!');
    }
  }

  @override
  void golpeEspecial() {
    return;
  }
}