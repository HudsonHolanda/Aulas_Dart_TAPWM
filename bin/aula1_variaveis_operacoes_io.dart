void main() {
  // Tipos principais de variaveis
  int idade = 17;
  String nome = "Hudson";
  double nota = 8.5;
  bool matriculado = true;

  // Concatenacao (nao indicado)
  print(
    "Nome: " +
        nome +
        ", idade: " +
        idade.toString() +
        ", matriculado: " +
        matriculado.toString() +
        ", nota: " +
        nota.toString(),
  );

  // Interpolacao
  print('Nome: $nome, idade: $idade, matriculado: $matriculado, nota: $nota');

  // EX: Imprima o nome do aluno e a nota com um ponto extra
  print("Nome do aluno: $nome. Nota final: ${nota + 1}");

  // Operacoes matematicas
  int a = 6;
  int b = 9;
  a = a + b;
  b = a - b;
  a = a - b;

  print("a: $a");
  print("b: $b");

  // EX: dado um numero de jogadores, imprimir o numero de times
  // o numero de pessoas que ficaram sem time
  // considere um time de 5 pessoas sem reservas
  int njog = 22;
  int jogPtime = 5;
  // toInt: converter em inteiros
  int times = (njog / jogPtime).toInt();
  int sobraJog = njog % jogPtime;

  print("""Quantidade de jogadores: $njog. Jogadores por time: $jogPtime. 
  Quantidade de times: $times. Jogadores sobrando: $sobraJog""");

  // EX: Dado um valor de saque, calcular uma quantidade minimas de notas pra saque
  int saque = 520;
  int n100 = (saque / 100).toInt();
  int n50 = ((saque % 100) / 50).toInt();
  int n20 = ((saque % 50) / 20).toInt();
  int n10 = ((saque % 20) / 10).toInt();
  int n5 = ((saque % 10) / 5).toInt();
  int n2 = ((saque % 5) / 2).toInt();
  int total = n100 + n50 + n20 + n10 + n5 + n2;

  print("""Valor do saque: $saque. 
  Notas de R\$100: $n100.
  Notas de R\$50: $n50.
  Notas de R\$20: $n20.
  Notas de R\$10: $n10.
  Notas de R\$5: $n5.
  Notas de R\$2: $n2.
  Quatidade minimas de cedulas: $total""");
}
