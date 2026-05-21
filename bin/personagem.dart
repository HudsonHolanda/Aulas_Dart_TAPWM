// Abstract: Não pode instanciar
abstract class Personagem {
  late String nome;
  late int vida;
  late int forca;
  late int defesa;

  Personagem(this.nome, this.vida, this.forca, this.defesa){}

  void socoForte(Personagem oponente){
    int dano = forca - oponente.defesa;
    oponente.vida -= dano < 0 ? 0 : dano;
    if(oponente.vida <= 0){
      print('${oponente.nome} foi de arrasta pra cima!');
    }
  }

  // Método abstrato
  void golpeEspecial();
  // Não tem corpo e precisa ser REESCRITO
}