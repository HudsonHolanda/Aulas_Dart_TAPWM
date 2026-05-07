import 'carro.dart';

void main(){
  Carro carro1 = new Carro(100, modelo: "Uno", marca: "Fiat");
  carro1.ligar();
  carro1.acelerar(100);
  carro1.frear(50);
  carro1.desligar();

  //Testes
  carro1.desligar(); //Desligar, mesmo já estando desligado
  carro1.acelerar(10); // Acelerar enquanto o carro está desligado
  carro1.frear(10); // Frear enquanto o carro está desligado
  carro1.ligar();
  carro1.acelerar(-10); // Acelerando num valor negativo
  carro1.acelerar(120); // Acelerando além da velocidade máxima
  carro1.frear(-10); // Freando num valor negativo
  carro1.frear(150); // Freando além da velocidade atual
  carro1.desligar();

  print("Modelo do carro: ${carro1.modelo}\nVelocidade máxima: ${carro1.veloMax}\nVelocidade atual: ${carro1.veloAtual}");
}