import 'dart:io';

void main() {
  print('=== Conversor de Números para Extenso ===');
  print('Digite um número de 0 até 99:\n');
  
  String? entrada = stdin.readLineSync();
  
  if (entrada == null || entrada.isEmpty) {
    print('Erro: Entrada vazia!');
    return;
  }
  
  int? numero = int.tryParse(entrada);
  
  if (numero == null) {
    print('Erro: Digite um número válido!');
    return;
  }
  
  if (numero < 0 || numero > 99) {
    print('Erro: O número deve estar entre 0 e 99!');
    return;
  }
  
  String extenso = numeroParaExtenso(numero);
  print('\nNúmero digitado: $numero');
  print('Por extenso: $extenso');
}

String numeroParaExtenso(int numero) {
  List<String> unidades = [
    'zero', 'um', 'dois', 'três', 'quatro', 'cinco', 'seis', 'sete', 'oito', 'nove'
  ];
  
  List<String> dez_ate_19 = [
    'dez', 'onze', 'doze', 'treze', 'quatorze', 'quinze',
    'dezesseis', 'dezessete', 'dezoito', 'dezenove'
  ];
  
  List<String> dezenas = [
    '', '', 'vinte', 'trinta', 'quarenta', 'cinquenta',
    'sessenta', 'setenta', 'oitenta', 'noventa'
  ];
  
  if (numero < 10) {
    return unidades[numero];
  }
  
  if (numero >= 10 && numero < 20) {
    return dez_ate_19[numero - 10];
  }
  
  int dezena = numero ~/ 10;
  int unidade = numero % 10;
  
  if (unidade == 0) {
    return dezenas[dezena];
  } else {
    return dezenas[dezena] + ' e ' + unidades[unidade];
  }
}