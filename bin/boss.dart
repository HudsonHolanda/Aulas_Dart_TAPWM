import 'personagem.dart';

class Boss extends Personagem{
  Boss(String nome):super(nome, 3000, 300, 140);

  @override // Opcional, mas muito recomendado
  // Passa a valer o da filha: reescrita
  void socoForte(Personagem oponente){
    int dano = forca * 2 - oponente.defesa;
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