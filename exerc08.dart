import 'dart:io';

void main(){


  print('Digite sua letra:');
  String? letra = stdin.readLineSync();

  if (letra == "a" || letra == "e" || letra == "i" || letra ==  "o" || letra == "u"){
  print('$letra é uma vogal');

  }else{
    print('$letra é uma consoante');
  }
















}