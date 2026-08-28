import 'dart:io';

void main() {
  print('Digite o valor do depósito: ');
  double deposito = double.parse(stdin.readLineSync() ?? "0");

  print('Digite a taxa de juros (%): ');
  double taxaJuros = double.parse(stdin.readLineSync() ?? "0");

  double rendimento = deposito * (taxaJuros / 100);

  double valorTotal = deposito + rendimento;

  print('Valor total após rendimento: R\$ $valorTotal');
}