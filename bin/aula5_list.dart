void main(List<String> arguments) {
  exemplo5();
}

void exemplo1() {
  List alunos = []; // Cria lista vazia
  alunos.add('Zé');
  alunos.add('João');
  alunos.add('Ana');
  alunos.add('João');

  print(alunos[2]); // Acessando uma posição com o index 2
  print(alunos); // Imprime a lista inteira
}

void exemplo2() {
  List alunos = ['Aline', 'Carlos']; // Cria lista com valores
  alunos.add('Zé');
  alunos.add('João');
  alunos.add('Ana');
  alunos.add('Fábio');
  alunos.add('Fabiana');

  print(alunos); // Imprime a lista inteira
  alunos.remove('Aline'); // Remove um objeto especifico da lista (Caso tenha objetos repetidos, remove o primeiro parametro)
  alunos.removeAt(0); // Remove o objeto que está no index 0
  alunos.removeLast(); // Remove o último objeto da lista
  alunos.removeRange(0, 1); // Remove uma sequência (range) de objetos na lista pelo index
  alunos.removeWhere((test) => test == 'Fábio'); // Utiliza um parametro (Função) para remover objetos da lista

  print(alunos); // Imprime a lista depois das remoções

  alunos[0] = 'Laura'; // Altera o valor do index 0
  print(alunos);

  alunos[9] = 'Karla'; // Erro ao tentar acessar um index que não existe na lista
}

void exemplo3() {
  List alunos = ['Aline', 'Carlos']; // Cria lista com valores
  alunos.add('Zé');
  alunos.add('João');
  alunos.add('Ana');
  alunos.add('Fábio');
  alunos.add('Fabiana');

  // Percorrendo uma lista
  for (var i = 0; i < alunos.length; i++) {
    print(alunos[i]);
  }
}

void exemplo4() {
  List alunos = ['Aline', 'Carlos']; // Cria lista com valores
  alunos.add('Zé');
  alunos.add('João');
  alunos.add('Ana');
  alunos.add('Fábio');
  alunos.add('Fabiana');

  // Percorrendo uma lista
  for (var i = alunos.length-1; i >= 0; i--) {
    print(alunos[i]);
  }
}

void exemplo5(){
  List notas = [6.2, 7.3, 8.4, 9.5, 5.1, 4.0, 2.9];
  // Imprima quantos alunos tiveram nota >= 6
  int qtdAprovados = 0;
  for (var i = 0; i < notas.length; i++) {
    double j = notas[i];
    if (j >= 6) {
      qtdAprovados++;
    }
  }
  print(qtdAprovados);
}