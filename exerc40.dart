import 'dart:io'; // 1. Importação necessária

void main() {
  print('Digite uma palavra: ');
  
  String palavra = stdin.readLineSync() ?? ''; 

  int tamanho_palavra = palavra.length;
  int divisao_palavra = 0 ;

  if(tamanho_palavra % 2 == 0){
     divisao_palavra = (tamanho_palavra / 2).toInt();
  }
  else{
    //print((tamanho_palavra / 2).toInt());
    divisao_palavra = (tamanho_palavra / 2).toInt() + 1;
  }

   

  print('A palavra $palavra tem $tamanho_palavra letras e a metade é: $divisao_palavra');

  print(palavra.substring(0,divisao_palavra.toInt()));
  String parte1_palavra = palavra.substring(0,divisao_palavra.toInt());
  
  print(palavra.substring(divisao_palavra.toInt()));
  String parte2_palavra = palavra.substring(divisao_palavra.toInt());

  print("${parte2_palavra}${parte1_palavra}");

  /*Finalmente, dadas duas strings a e b, retorne uma string na forma: a-frente + b-frente + a-trás + b-trás */

  print(palavra.substring(0,divisao_palavra.toInt()));
  
  print(palavra.substring(1,divisao_palavra.toInt()));
  
  print(palavra.substring(2,divisao_palavra.toInt()));













}
