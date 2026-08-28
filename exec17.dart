import 'dart:io';

void main() {
  print('Digite o salário: ');
  double salario = double.parse(stdin.readLineSync() ?? "0");

  double gratificacao = salario * 0.05;
  double imposto = salario* 0.07;

  double salarioFinal = salario + gratificacao - imposto;

  print('Gratificação (5%): R\$ $gratificacao');
  print('Imposto (7%): R\$ $imposto');
  print('Salário a receber: R\$ $salarioFinal');
}