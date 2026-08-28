import 'dart:io';
import 'dart:math';

void main() {

print('digite o valor de a: ');
int? a = int.parse(stdin.readLineSync()?? "0");

print('digite o valor de b: ');
int? b = int.parse(stdin.readLineSync()?? "0");

print('digite o valor de c: ');
int? c = int.parse(stdin.readLineSync()?? "0");

if(a == 0 || b == 0 || c == 0){
    print('A equação não é completa')

}else{

int? delta = ((b * b) + (4 * a * c));
print('O delta desta lógica é: '$delta);

if(delta < 0){
   print('A conta não pode prosseguir pois o delta é: '$delta);
}
else if (delta == 0){
    double raizDelta = sqrt(delta);
    double x1 (b + raizDelta) / (2 * a);
    print('O conjunto solução é: '{$x1});
}else{
    double raizDelta = sqrt(delta);
    double x1 (-b + raizDelta) / (2 * a);
    double x2 (-b - raizDelta) / (2 * a);
    print('O conjunto solução é: '{$x1, $x2});

}


}


















}