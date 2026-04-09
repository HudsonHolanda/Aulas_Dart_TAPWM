import 'dart:io';

void main(List<String> arguments) {
  // exemplo1();
  // exemplo2();
  desafio();
  // exemplo3();
  // exemplo4();
}

void exemplo1() {
  int i = 1;
  while(i <= 10){
    print('Dart');
    i ++;
  }
}

void exemplo2() {
  // Imprima uma contagem regressiva
  // 10 9 8 ... 0 LANÇAR
  int a = 10;
  while(a >= 1){
    a--;
    stdout.write('$a ');
  }
  print('Lançar!');
}

void desafio() {
  // Dado um valor, imprima como o EX:
  // V = 4 
  // 1
  // 22
  // 333
  // 4444

  int b = 1;
  while(b <= 5
  ){
    String z = b.toString() * b;
    b++;
    print(z);
  }
}

void exemplo3() {
  // Números pares de 1 a 100
  int c = 2;
  while(c <= 100){
    print(c);
    c += 2;
  }
}

void exemplo4() {
  // Imprima a somatória dos números de 1 a 10, no seguinte formato:
  // 1 3 6 10 ...
  int d = 1;
  int total = 0;
  while(d <= 10){
    total = total + d;
    d++;
  }
  print(total);
}