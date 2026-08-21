
import 'dart:io';

void main (){

print('Digite seu sexo: ');
String? sexo = (stdin.readLineSync()?? "0");

if (sexo == "F"){
  print('F-feminino');
}
else if (sexo == "M"){
  print('M-masculino');
}else{
  print('Informação inválida');
}























}