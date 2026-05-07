void main(){
  ContaCorrente c1 = ContaCorrente();
  c1.titular = "Hudson";
  c1.depositar(100);

  ContaCorrente c2 = ContaCorrente();
  c2.titular = "Fulano";
  c2.depositar(100);

  c1.transferir(25, c2);
  print("Saldo após transferência: \n${c1.titular}: ${c1.saldo}\n${c2.titular}: ${c2.saldo}");
  c2.transferir(25, c1);
  print("Saldo após transferência: \n${c1.titular}: ${c1.saldo}\n${c2.titular}: ${c2.saldo}");
  c1.sacar(100);
  c2.sacar(100);

  c1.extrato();
  c2.extrato();
}

class ContaCorrente{
    // Atributos: Informações da classe
    double saldo = 0;
    double credito = 0;
    late String titular; // late indica que vai inicializar depois
    List ops = []; // Lista para armazenar as operações

    // Métodos: Ações
    void depositar(double valor){
      if(valor <= 0){
        print("Valor de depósito inválido, digite um número maior que 0!");
      }
      else{
        saldo += valor;
        print("Depósito realizado com sucesso!");
        print("Saldo atual: $saldo");
        ops.add("Depósito: $valor");
      }
    }

    void sacar(double valor){
      if(valor <= 0){
        print("Valor de saque inválido, digite um número maior que 0!");
      }
      else if(valor > saldo){
        print("Saldo insuficiente!");
      }
      else{
        saldo -= valor;
        print("Saque realizado com sucesso!");
        print("Saldo atual: $saldo");
        ops.add("Saque: $valor");
      }
    }

    void acionarCredito(){
      credito = saldo / 10;
      print("Crédito atual disponível: $credito");
    }

    void acionarEmprestimo(double valor){
      if(valor <= 0){
        print("Valor de empréstimo inválido, digite um valor maior que 0!");
      }
      else if(valor > credito){
        print("Crédito insuficiente para solicitar o empréstimo!");
      }
      else{
        credito -= valor;
        saldo += valor;
        print("Empréstimo realizado com sucesso!");
        print("Crédito disponível: $credito | Saldo disponível: $saldo");
        ops.add("Empréstimo: $valor");
      }
    }

    void transferir(double valor, ContaCorrente contaDest){
      
      if(valor <= 0){
        print("Valor de transferência inválido, digite um valor maior que 0!");
      }
      else if(valor > saldo){
        print("Saldo insuficiente!");
      }
      else{
        saldo -= valor;
        contaDest.saldo += valor;
        print("Transferência realizada com sucesso!");
        ops.add("Transferência: $valor - Para: ${contaDest.titular}");
        contaDest.ops.add("Transferência: $valor - De: $titular");
        }
    }

    void extrato(){
      print("********* Extrato de $titular *********");
      for(String op in ops){
        print(op);
      }
    }
}