import 'personagem.dart';

class Mago extends Personagem{
  int mana = 100;

  Mago(String nome):super(nome, 800, 150, 100);

  void ataqueEmArea(List<Personagem> oponentes){
    if(mana < 10) return;
    mana -= 10;
    oponentes.forEach(socoForte);
  }

  @override
  void golpeEspecial() {
    return;
  }
}