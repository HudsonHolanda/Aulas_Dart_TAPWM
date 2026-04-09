import 'dart:io';

void main(List<String> arguments) {
  ex1();
  ex2();
  ex3();
  ex4();
  ex5();
  ex6();
}

void ex1() {
  for (int i = 1; i <= 10; i++) {
    print('Nº de Exec: $i');
  }
}

void ex2() {
  // Contagem regressiva
  // 10 9 8 ... Lançar
  for (int i = 10; i >= 0; i--) {
    stdout.write('$i ');
  }
  print('Lançar!');
}

void ex3() {
  // Imprimindo a somatória de 1 a 100
  // 1 + 2 + 3 + 4 = ?
  int j = 0;
  for (int i = 1; i <= 100; i++) {
    j = j + i;
    print('$j');
  }
}

void ex4() {
  // Imprimir a tabuada de um certo número até ele vezes 10
  int n = 4;
  for (int i = 1; i <= 10; i++) {
    print('$n x $i = ${n * i}');
  }
}

void ex5() {
  // Imprimir a tabuada do 1 ao 10 usando For
  for (int i = 1; i <= 10; i++) {
    print('Tabuada do $i: ');
    for (int a = 1; a <= 10; a++) {
      print('$i x $a = ${i * a}');
    }
    print('-----------------');
  }
}

void ex6() {
  // Imprimir a sequencia de fibonacci até a 20ª casa
  int anterior = 0;
  int atual = 1;
  for (int i = 1; i <= 20; i++) {
    print('$iª casa: $atual');
    atual = atual + anterior;
    anterior = atual;
  }
}
