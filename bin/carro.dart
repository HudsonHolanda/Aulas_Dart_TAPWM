class Carro {
  // Atributos
  int veloAtual = 0;
  late int veloMax;
  bool ligado = false;
  late String modelo;
  late String marca;

  // Construtor
  //Carro(int veloMaxP, String modeloP){
  //  veloMax = veloMaxP;
  //  modelo = modeloP;
  //  print('Passando por aqui....');
  //}

  // Formal initializing: Equivalente ao Construtor
  Carro(this.veloMax, {this.modelo = "", this.marca = ""}){print('Passando por aqui....');}

  void ligar() {
    ligado = true;
    print("O $modelo está ligado!");
    return;
  }

  void desligar() {
    ligado = false;
    print("O $modelo está desligado!");
    veloAtual = 0;
    return;
  }

  void acelerar(int qtd) {
    if (ligado == false) {
      print("Não é possível acelerar, pois o carro está desligado");
      return;
    } else if (qtd <= 0) {
      print("Não é possível acelerar num valor negativo ou nulo!");
      return;
    } else {
      veloAtual += qtd;
      print("Velocidade atual: ${veloAtual > veloMax ? veloMax : veloAtual}km/h");
      veloAtual = veloAtual > veloMax ? veloMax : veloAtual;
      return;
    }
  }

  void frear(int qtd) {
    if (ligado == false) {
      print("Não é possível frear pois o carro está desligado!");
      return;
    } else if (qtd <= 0) {
      print("Não é possível frear num valor negativo ou nulo!");
      return;
    } else {
      veloAtual -= qtd;
      print("Velocidade atual: ${veloAtual < 0 ? 0 : veloAtual}km/h");
      veloAtual = veloAtual < 0 ? 0 : veloAtual;
      return;
    }
  }
}
